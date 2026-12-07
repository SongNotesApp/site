import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../components/diagram.dart';
import '../content/apps.dart';
import '../site.dart';

Component _text(String s) => Component.text(s);

Component _ext(String href, String label, {String? classes}) => a(
  href: href,
  classes: classes,
  target: Target.blank,
  attributes: {'rel': 'noopener noreferrer'},
  [_text(label)],
);

class Home extends StatelessComponent {
  const Home({super.key});

  @override
  Component build(BuildContext context) {
    return Component.fragment([
      _hero(),
      _how(),
      _apps(),
      _downloads(),
      _weirdnet(),
    ]);
  }

  Component _hero() => section(classes: 'hero wrap', [
    img(src: '/images/logo.svg', alt: 'The SongNotes logo: a loop ring around a note', classes: 'hero-mark', width: 160, height: 160),
    span(classes: 'eyebrow', [_text('Linux · Windows · macOS · Android')]),
    h1([
      span(classes: 'gradient-text', [_text(siteTagline)]),
    ]),
    p(classes: 'lede', [
      _text(
        'Stage apps like the drum machine stream to a controller. A monitor records. '
        'Collab ties it together, so a whole session fits on your laptop and your phone.',
      ),
    ]),
    div(classes: 'actions', [
      a(href: '#downloads', classes: 'button solid', [_text('Download $releaseVersion')]),
      a(href: '#apps', classes: 'button b2', [_text('See the apps')]),
      _ext(orgUrl, 'GitHub', classes: 'button b3'),
    ]),
  ]);

  Component _head(String title, String lede) => div(classes: 'section-head', [
    h2([_text(title)]),
    p([_text(lede)]),
  ]);

  Component _how() => section(id: 'how', classes: 'section band', [
    div(classes: 'wrap', [
      _head(
        'How it fits together',
        'Each app does one job and they work as one session. Use one, or all four.',
      ),
      div(classes: 'diagram', [RawText(fitDiagram)]),
    ]),
  ]);

  Component _apps() => section(id: 'apps', classes: 'section', [
    div(classes: 'wrap', [
      _head('The apps', 'Four apps, one look. Every screenshot is the real app with demo data.'),
      for (var i = 0; i < apps.length; i++) _appSection(apps[i], flip: i.isOdd),
    ]),
  ]);

  Component _shot(Shot s, {String kind = 'desktop'}) => figure(classes: 'shot $kind', [
    img(src: '/images/shots/${s.file}', alt: s.alt, width: s.width, height: s.height, attributes: {'loading': 'lazy'}),
  ]);

  Component _appSection(App app, {required bool flip}) => article(id: app.id, classes: 'app${flip ? ' flip' : ''}', [
    div(classes: 'app-copy', [
      div(classes: 'app-title', [
        img(src: app.iconUrl, alt: '', classes: 'app-icon', width: 64, height: 64),
        div([
          h3([_text(app.name)]),
          p(classes: 'role', [_text(app.role)]),
        ]),
      ]),
      p([_text(app.summary)]),
      ul(classes: 'features', [
        for (final f in app.features) li([_text(f)]),
      ]),
      div(classes: 'whats-new', [
        h4([_text('New in $releaseVersion')]),
        ul(classes: 'features', [
          for (final w in app.whatsNew) li([_text(w)]),
        ]),
      ]),
      p(classes: 'platforms', [
        _text(
          '${app.android ? 'Linux, Windows, macOS (Apple Silicon) and Android' : 'Linux, Windows and macOS (Apple Silicon)'}'
          '${app.ios ? (app.iosUrl != null ? ', and iPhone' : '; the iPhone build is with Apple') : ''}. ',
        ),
        a(href: '#dl-${app.id}', [_text('Download')]),
        _text(' · '),
        _ext(app.repoUrl, 'Source on GitHub'),
      ]),
    ]),
    div(classes: 'app-shots', [
      for (final s in app.desktop) _shot(s),
      if (app.phone.isNotEmpty)
        div(classes: 'phones', [
          for (final s in app.phone) _shot(s, kind: 'phone'),
        ]),
    ]),
    if (app.newShots.isNotEmpty)
      div(classes: 'new-shots', [
        h4([_text('Recently added')]),
        div(classes: 'new-grid', [
          for (final s in app.newShots)
            figure(classes: 'shot new${s.height < 100 ? ' strip' : ''}', [
              img(src: '/images/shots/${s.file}', alt: s.alt, width: s.width, height: s.height, attributes: {'loading': 'lazy'}),
              figcaption([_text(s.since.isEmpty ? s.alt : '${s.since}: ${s.alt}')]),
            ]),
        ]),
      ]),
  ]);

  Component _dl(String href, String label) => a(href: href, classes: 'dl', [_text(label)]);

  Component _downloadCard(App app) => div(id: 'dl-${app.id}', classes: 'card', [
    div(classes: 'card-head', [
      img(src: app.iconUrl, alt: '', width: 40, height: 40),
      h3([_text('${app.name} $releaseVersion')]),
    ]),
    p(classes: 'group-label', [_text('Linux (x86_64)')]),
    div(classes: 'dls', [
      _dl(app.deb, 'Debian, Ubuntu .deb'),
      _dl(app.rpm, 'Fedora, Red Hat .rpm'),
      _dl(app.arch, 'Arch .pkg.tar.zst'),
      _dl(app.archive, 'Any Linux .tar.gz'),
    ]),
    p(classes: 'cmds', [
      _text('Arch: '),
      a(href: taurUrl, [_text('TAUR')]),
      _text(' package '),
      code([_text(app.tarPackage)]),
      _text('. Nix: '),
      code([_text(app.nixCommand)]),
    ]),
    p(classes: 'group-label', [_text('Windows (x86_64)')]),
    div(classes: 'dls', [
      _dl(app.windowsZip, 'Windows .zip'),
      _dl(app.windowsExe, 'Standalone .exe'),
    ]),
    p(classes: 'group-label', [_text('macOS (Apple Silicon)')]),
    div(classes: 'dls', [
      _dl(app.macDmg, 'macOS .dmg'),
      _dl(app.macZip, 'macOS .zip'),
    ]),
    if (app.android) ...[
      p(classes: 'group-label', [_text('Android')]),
      div(classes: 'dls', [
        _dl(app.apkArm64, 'Phones .apk (arm64)'),
        _dl(app.apkX64, 'Emulators .apk (x86_64)'),
      ]),
    ],
    if (app.ios) ...[
      p(classes: 'group-label', [_text('iPhone (iOS)')]),
      if (app.iosUrl case final url?)
        div(classes: 'dls', [_dl(url, 'iPhone')])
      else
        p(classes: 'cmds', [_text(iosStatus)]),
    ],
    p(classes: 'card-foot', [
      _ext(app.releaseUrl, 'Release notes and all files'),
      _text(' · '),
      _ext(app.sums, 'SHA256SUMS'),
      _text(' · '),
      _ext(app.sumsSig, 'SHA256SUMS.sig'),
    ]),
  ]);

  Component _downloads() => section(id: 'downloads', classes: 'section band', [
    div(classes: 'wrap', [
      _head(
        'Download $releaseVersion',
        'Free to use. Every file is listed in SHA256SUMS and has a detached gpg signature (.sig), and SHA256SUMS is signed too.',
      ),
      div(classes: 'notice', [
        h3([_text('Windows: the first launch asks for a click')]),
        p([
          _text(
            'The Windows programs are not code-signed yet: SmartScreen asks the first time, so choose More info, then Run anyway. '
            'macOS apps are signed with a Developer ID and notarized by Apple, so they open like any other app.',
          ),
        ]),
      ]),
      div(classes: 'cards', [for (final app in apps) _downloadCard(app)]),
      p(classes: 'fine', [
        _text('Android: allow installs from your browser or file manager. The apks are signed with the SongNotes release key. '),
        _text('Linux packages come in two forms: the full package with the desktop entry and icons, and a '),
        code([_text('-standalone')]),
        _text(' package with only the binary; the release page lists both.'),
        _text(' The gpg signatures are made with the key '),
        code([_text(signingKey)]),
        _text('. iPhone builds come through Apple, not GitHub.'),
      ]),
    ]),
  ]);

  Component _weirdnet() => section(id: 'weirdnet', classes: 'section', [
    div(classes: 'wrap', [
      _head(
        'Built on Weirdnet',
        'SongNotes runs on the open-source Weirdnet crates from Weird Brains, so the pieces are reusable in your own Rust projects.',
      ),
      div(classes: 'crates', [
        for (final (slug, blurb) in _crates)
          a(href: '$weirdnetSiteUrl/crates/$slug', classes: 'crate', target: Target.blank, attributes: {'rel': 'noopener noreferrer'}, [
            strong([_text('weirdnet-$slug')]),
            span([_text(blurb)]),
          ]),
      ]),
      p(classes: 'actions left', [
        _ext('$weirdnetSiteUrl/crates', 'All Weirdnet crates', classes: 'button b2'),
        _ext(orgUrl, 'SongNotes on GitHub', classes: 'button b3'),
        _ext(mainSiteUrl, 'Weird Brains', classes: 'button b3'),
      ]),
    ]),
  ]);
}

const _crates = [
  ('streaming', 'Live and recorded audio streams, clocks and the follow-transport protocol'),
  ('audio-engine', 'The live engine and scene renderer behind the pads'),
  ('audio-plugin', 'Plugin chains with gain, pitch and duration built in'),
  ('audio-record', 'Recording stems and mixes, with latency records and take manifests'),
  ('audio-route', 'The audio routing graph: ports, connections and latency along paths'),
  ('dsp', 'Levels, fades, biquad filters and a streaming resampler'),
  ('collab', 'Project members, roles, consent and a signed audit log'),
  ('songnotes', 'Roles, links, consent and the session transport for SongNotes'),
  ('contacts', 'A contact book with presence, direct messages and contact links'),
  ('presence', 'A presence directory of short-lived, signed records'),
];
