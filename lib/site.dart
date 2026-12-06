/// Public URLs and copy used across the SongNotes site.
library;

const siteUrl = 'https://songnotes.weirdbrains.com';
const siteTitle = 'SongNotes';
const siteTagline = 'A portable music editor and mixer';
const siteDescription =
    'SongNotes is a portable music editor and mixer: stage apps like the drum machine stream to a controller, '
    'a monitor records, and collab ties it together. Free apps for Linux, Windows, macOS and Android.';
const orgUrl = 'https://github.com/SongNotesApp';
const mainSiteUrl = 'https://weirdbrains.com';
const weirdnetSiteUrl = 'https://net.weirdbrains.com';
const taurUrl = 'https://pkg.taur.weirdbrains.com';

/// The release every download link points at.
const releaseVersion = '1.3.0';

/// Apps whose macOS .dmg and .zip on the release are Developer ID signed and notarized. Only these get macOS download links;
/// the others show a short note until Apple finishes notarizing. Add an id here once its files are on the release.
const macosNotarized = <String>{'controller', 'drummachine', 'monitor', 'collab'};
