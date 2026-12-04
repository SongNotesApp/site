// Checks the built site's links (WeirdBrains public-content rules 6 and 7). Run after `jaspr build`:
//
//   dart run tool/check_links.dart [BUILD_DIR] [--external]
//
// For every HTML page under BUILD_DIR (default build/jaspr):
// - every internal href/src resolves to a file in the build (path, path/index.html or path.html), and every #fragment
//   on a page names an id on that page;
// - the page links to https://weirdbrains.com (the shared footer);
// - no URL appears as bare text outside a link, <code> or <pre>, so every URL is clickable.
// With --external it also fetches each external URL once and fails on a status other than 2xx/3xx
// (403 and 429 are warnings: some hosts refuse scripts).
import 'dart:async';
import 'dart:io';

const mainSite = 'https://weirdbrains.com';
const userAgent =
    'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/130.0 Safari/537.36';

class Page {
  Page(this.file, String html) {
    final skip = RegExp(r'<(script|style|a|code|pre|textarea)\b[^>]*>[\s\S]*?</\1>', caseSensitive: false);
    for (final m in RegExp(r'''\bid="([^"]*)"''').allMatches(html)) {
      ids.add(m[1]!);
    }
    for (final m in RegExp(r'<[a-zA-Z][^>]*>').allMatches(html)) {
      final tag = m[0]!;
      for (final k in RegExp(r'''\b(?:href|src)="([^"]*)"''').allMatches(tag)) {
        links.add(_unescape(k[1]!));
      }
    }
    final text = html.replaceAll(skip, ' ').replaceAll(RegExp(r'<[^>]*>'), ' ');
    for (final m in RegExp(r'''https?://[^\s<>"']+''').allMatches(text)) {
      bare.add(m[0]!);
    }
  }

  final File file;
  final ids = <String>{};
  final links = <String>[];
  final bare = <String>[];
}

String _unescape(String s) => s.replaceAll('&amp;', '&').replaceAll('&#38;', '&');

File? resolve(Directory root, File page, String href) {
  final path = Uri.decodeComponent(href.split('#').first.split('?').first);
  final base = path.startsWith('/') ? root.path : page.parent.path;
  final target = path.isEmpty ? page.path : File('$base/${path.startsWith('/') ? path.substring(1) : path}').absolute.path;
  for (final cand in [target, '$target/index.html', '$target.html']) {
    if (FileSystemEntity.isFileSync(cand)) return File(cand).absolute;
  }
  return null;
}

Future<String> fetch(String url) async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 20);
  String status = 'no answer';
  for (final method in ['HEAD', 'GET']) {
    try {
      final req = await client.openUrl(method, Uri.parse(url));
      req.headers.set('User-Agent', userAgent);
      req.headers.set('Accept', 'text/html,application/xhtml+xml,*/*;q=0.8');
      final res = await req.close().timeout(const Duration(seconds: 25));
      await res.drain<void>();
      status = '${res.statusCode}';
      if (res.statusCode < 400) break;
    } catch (e) {
      status = 'error: $e'.substring(0, 'error: $e'.length.clamp(0, 80));
    }
  }
  client.close(force: true);
  return status;
}

Future<void> main(List<String> args) async {
  final external = args.contains('--external');
  final dirs = args.where((a) => !a.startsWith('--')).toList();
  final root = Directory(dirs.isNotEmpty ? dirs.first : 'build/jaspr').absolute;
  final files = root.existsSync()
      ? (root.listSync(recursive: true).whereType<File>().where((f) => f.path.endsWith('.html')).toList()
        ..sort((a, b) => a.path.compareTo(b.path)))
      : <File>[];
  if (files.isEmpty) {
    stderr.writeln('no HTML pages under ${root.path}; run `jaspr build` first');
    exit(2);
  }
  final pages = {for (final f in files) f.path: Page(f, f.readAsStringSync())};
  final errors = <String>[];
  final warnings = <String>[];
  final ext = <String>{};
  String rel(File f) => f.path.substring(root.path.length + 1);
  for (final p in pages.values) {
    if (!p.links.any((l) => l.endsWith('/') ? l.substring(0, l.length - 1) == mainSite : l == mainSite)) {
      errors.add('${rel(p.file)}: no link to $mainSite');
    }
    for (final u in p.bare) {
      errors.add('${rel(p.file)}: bare URL not in a link: $u');
    }
    for (final href in p.links) {
      if (RegExp(r'^(mailto:|tel:|data:|javascript:)').hasMatch(href)) continue;
      if (RegExp(r'^(https?:)?//').hasMatch(href)) {
        ext.add(href);
        continue;
      }
      final target = resolve(root, p.file, href);
      if (target == null) {
        errors.add('${rel(p.file)}: broken link $href');
        continue;
      }
      final frag = href.contains('#') ? href.split('#').skip(1).join('#') : '';
      final tp = pages[target.path];
      if (frag.isNotEmpty && tp != null && !tp.ids.contains(frag)) {
        errors.add('${rel(p.file)}: $href: no id "$frag" on ${rel(target)}');
      }
    }
  }
  if (external) {
    final urls = ext.toList()..sort();
    for (var i = 0; i < urls.length; i += 12) {
      final batch = urls.skip(i).take(12).toList();
      final statuses = await Future.wait(batch.map(fetch));
      for (var j = 0; j < batch.length; j++) {
        final s = statuses[j];
        final code = int.tryParse(s);
        if (code != null && code < 400) continue;
        (s == '403' || s == '429' ? warnings : errors).add('${batch[j]}: $s');
      }
    }
  }
  for (final w in warnings) {
    stdout.writeln('::warning::$w');
  }
  for (final e in errors) {
    stdout.writeln('::error::$e');
  }
  stdout.writeln(
    '${files.length} pages, ${ext.length} external ${external ? 'fetched' : '(not fetched)'}; '
    '${errors.length} errors, ${warnings.length} warnings',
  );
  exit(errors.isEmpty ? 0 : 1);
}
