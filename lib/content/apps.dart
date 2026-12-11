/// One entry per SongNotes app: copy, screenshots and the file names of its v[releaseVersion] release.
library;

import '../site.dart';

class Shot {
  const Shot(this.file, this.alt, this.width, this.height, {this.since = ''});

  final String file;
  final String alt;
  final int width;
  final int height;

  /// The release that added what the shot shows (`1.2.0`); empty for the main shots.
  final String since;
}

class App {
  const App({
    required this.id,
    required this.name,
    required this.repo,
    required this.package,
    required this.role,
    required this.summary,
    required this.features,
    required this.desktop,
    required this.phone,
    required this.android,
    required this.whatsNew,
    this.ios = false,
    this.iosUrl,
    this.newShots = const [],
    this.version = releaseVersion,
  });

  /// The release this app's download links point at (`1.4.0`).
  final String version;

  /// Anchor and file prefix: `drummachine`.
  final String id;
  final String name;

  /// The GitHub repository under SongNotesApp.
  final String repo;

  /// The Linux package name (`songnotes-controller`).
  final String package;
  final String role;
  final String summary;
  final List<String> features;
  final List<Shot> desktop;
  final List<Shot> phone;
  final bool android;

  /// The phone app also has an iPhone build (shipped through Apple, not GitHub).
  final bool ios;

  /// A real App Store or public TestFlight link, once Apple publishes one. Null: the card shows [iosStatus].
  final String? iosUrl;

  /// What changed in v[version], from the app's CHANGELOG.
  final List<String> whatsNew;

  /// Shots of recent additions, captioned with the alt text and the release that added them.
  final List<Shot> newShots;

  String get repoUrl => '$orgUrl/$repo';
  String get releaseUrl => '$repoUrl/releases/tag/v$version';
  String get iconUrl => '/images/$id-icon.svg';

  String _asset(String file) => '$repoUrl/releases/download/v$version/$file';

  String get deb => _asset('${package}_$version-1_amd64.deb');
  String get rpm => _asset('$package-$version-1.x86_64.rpm');
  String get arch => _asset('$package-$version-1-x86_64.pkg.tar.zst');
  String get archive => _asset('$repo-$version-x86_64-unknown-linux-gnu.tar.gz');
  String get windowsZip => _asset('$repo-$version-x86_64-pc-windows-msvc.zip');
  String get windowsExe => _asset('$repo-$version-x86_64-pc-windows-msvc.exe');
  String get macDmg => _asset('$repo-$version-aarch64-apple-darwin.dmg');
  String get macZip => _asset('$repo-$version-aarch64-apple-darwin.zip');
  String get apkArm64 => _asset('$repo-$version-android-arm64-v8a.apk');
  String get apkX64 => _asset('$repo-$version-android-x86_64.apk');
  String get sums => _asset('SHA256SUMS');
  String get sumsSig => _asset('SHA256SUMS.sig');
  String get tarPackage => '$package-bin';
  String get nixCommand => 'nix run github:SongNotesApp/$repo';
}

const apps = <App>[
  App(
    id: 'drummachine',
    name: 'Drum machine',
    repo: 'drummachine',
    package: 'drummachine',
    role: 'A stage app: play, record and arrange',
    summary:
        'Play pads with the keyboard, record loops, layer passes, edit steps and export the song. '
        'The same session runs on the desktop and on your phone.',
    features: [
      'Pads with hot keys and the mouse, and a starter kit; build your own from WAV files',
      'Loop recording with layered passes, a step grid, triplets and a typed tempo',
      'A loop bank and an arrangement timeline you can scroll and drag clips on',
      'Plugin chains on every pad, and follow tempo to stretch sounds to the song',
      'A WAV backing track under the arrangement and the loop strip, in step with play and the playhead',
      'Imported WAVs find their tempo: an editable notice sets the song to it, and Detect BPM finds it again',
      'Pads and loop strip rows scroll both ways, with the pad names kept in view',
      'Loop any range of the arrangement or the song, seamlessly and with the backing track, down to a fraction of a bar',
      'An arrangement grid finer than a bar (Steps per bar), lane zoom, and clip edges you drag to repeat a clip',
      'Compare another saved loop over the loop strip, as a ghost or its own strip',
      'Move, save and delete sections of bars, and save part of a loop as a shorter loop down to one 1/64 step',
      'A 1/64 grid, arrangement zoom up to 64×, and an arrangement that ends exactly at its last clip',
      'Open and save projects as one .songnotes file, on the phone through the system file picker and on the desktop with Open, Save as and More, so a beat made on one device opens on the other',
      'Export to WAV, FLAC, MP3 and Opus',
      'Share or join a live session by link; follow a collab session and duck the music for talkback',
    ],
    desktop: [
      Shot('drummachine-desktop-1.png', 'The drum machine desktop app with a pad pressed and a loop playing', 1100, 830),
      Shot('drummachine-desktop-2.png', 'The drum machine desktop app after recording a pass', 1100, 830),
    ],
    phone: [
      Shot('drummachine-phone-1.png', 'The drum machine on a phone: transport, pads and the loop grid', 540, 1200),
    ],
    android: true,
    ios: true,
    version: '1.4.0',
    whatsNew: [
      'Pick a section of bars over the loop strip and move it, save it to the loop bank or delete it; a duplicated bar goes on the end',
      'Save part of a loop as a shorter loop, down to a single 1/64 step, and a 1/64 grid in Snap, Steps per bar and the arrangement',
      'The arrangement plays, loops and exports to the exact end of its last clip, and new clips go right after the last one',
      'Zoom the arrangement up to 64× (buttons or Ctrl/Cmd+wheel on the desktop, spread and pinch on the phone)',
      'Phone: a loop range on the arrangement, a Grid menu, and clip moves that snap down to 1/64',
    ],
    newShots: [
      Shot('drummachine-files.png', 'Open, Save, Save as and Export WAV in the header, and More with Open folder and Save .songnotes', 880, 712, since: '1.3.0'),
      Shot('drummachine-loop-range.png', 'A loop range on the arrangement from bar 1 + 3/16 to bar 5, on a 1/16 grid', 1100, 890, since: '1.2.0'),
      Shot('drummachine-compare.png', 'Loop strip Compare: Loop 1 shown as a ghost under the strip being edited', 1100, 890, since: '1.2.0'),
    ],
  ),
  App(
    id: 'controller',
    name: 'Controller',
    repo: 'controller',
    package: 'songnotes-controller',
    role: 'The patch bay, mixer and recorder',
    summary:
        'Stage apps stream into the controller. Connect them on a patch bay, mix them on channel strips with meters, '
        'record the master and every stem, and export.',
    features: [
      'A patch bay that connects sources to inputs, with the measured latency of each connection',
      'Channel strips with live meters, gain, mute and solo',
      'Records the master mix and each stem together, on the bar',
      'Exports to WAV, FLAC, MP3 and Opus, with undo',
    ],
    desktop: [
      Shot('controller-desktop-1.png', 'The controller with two sources connected and metering', 1100, 700),
      Shot('controller-desktop-2.png', 'The controller recording the master and each stem', 1100, 700),
    ],
    phone: [],
    android: false,
    whatsNew: _inStep,
  ),
  App(
    id: 'monitor',
    name: 'Monitor',
    repo: 'monitor',
    package: 'songnotes-monitor',
    role: 'The listening post that records',
    summary:
        'The monitor listens to the inputs of a session and records what it hears: stems and the mix, cut on the bar, '
        'with meters and latency readouts for every input.',
    features: [
      'Inputs with meters and latency readouts',
      'Stem and mix recording that starts and stops on the bar',
      'Transport you can start and stop, or ask the host to',
      'Exports takes as audio files',
    ],
    desktop: [
      Shot('monitor-desktop-1.png', 'The monitor listening to two drum machine inputs', 980, 560),
      Shot('monitor-desktop-2.png', 'The monitor recording a take', 980, 560),
    ],
    phone: [],
    android: false,
    whatsNew: _inStep,
  ),
  App(
    id: 'collab',
    name: 'Collab',
    repo: 'collab',
    package: 'songnotes-collab',
    role: 'Ties the session together',
    summary:
        'Projects, sessions and share links, with people, roles and permissions. Chat, talk back and keep contacts, '
        'on the desktop and on your phone.',
    features: [
      'Projects and sessions you share by link or QR code',
      'People with roles, permissions, consent and revocation',
      'Chat with mentions and reactions, contacts and direct messages',
      'Talkback with push to talk and a volume for each person',
      'Serves the session transport, so stage apps use collab for their collaboration controls',
    ],
    desktop: [
      Shot('collab-desktop-1.png', 'Collab hosting a project called Jam, with a chat message', 1000, 700),
      Shot('collab-desktop-2.png', 'Collab with an answer from a guest in the chat', 1000, 700),
    ],
    phone: [
      Shot('collab-phone-1.png', 'Collab on a phone: talkback, people and the share links', 540, 1200),
      Shot('collab-phone-2.png', 'Collab on a phone: a direct message', 540, 1200),
    ],
    android: true,
    ios: true,
    whatsNew: _inStep,
  ),
];

/// The [App.whatsNew] of an app with no changes of its own in v[releaseVersion].
const _inStep = ['No changes in this app: released in step with the other SongNotes apps'];
