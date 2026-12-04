// Serves build/jaspr on http://127.0.0.1:PORT for a local look: dart run tool/serve.dart [DIR] [PORT]
import 'dart:io';

Future<void> main(List<String> args) async {
  final root = Directory(args.isNotEmpty ? args[0] : 'build/jaspr').absolute.path;
  final port = args.length > 1 ? int.parse(args[1]) : 8080;
  final server = await HttpServer.bind(InternetAddress.loopbackIPv4, port);
  stdout.writeln('serving $root on http://127.0.0.1:$port');
  const types = {
    'html': 'text/html; charset=utf-8',
    'css': 'text/css',
    'js': 'text/javascript',
    'svg': 'image/svg+xml',
    'png': 'image/png',
    'woff2': 'font/woff2',
    'xml': 'application/xml',
  };
  await for (final req in server) {
    var path = Uri.decodeComponent(req.uri.path);
    if (path.endsWith('/')) path += 'index.html';
    var file = File('$root$path');
    if (!file.existsSync() && File('$root$path/index.html').existsSync()) file = File('$root$path/index.html');
    if (!file.existsSync() || !file.resolveSymbolicLinksSync().startsWith(root)) {
      req.response.statusCode = 404;
      await req.response.close();
      continue;
    }
    final ext = file.path.split('.').last;
    req.response.headers.contentType = ContentType.parse(types[ext] ?? 'application/octet-stream');
    await req.response.addStream(file.openRead());
    await req.response.close();
  }
}
