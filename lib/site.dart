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

/// The release most apps' download links point at; an app with its own newer release sets [App.version].
const releaseVersion = '1.3.0';

/// Fingerprint of the gpg key that signs every release file and SHA256SUMS.
const signingKey = 'E05FF9A93D096A3B2EC58E59EBB13A175E6D2B42';

/// Where the iPhone builds stand with Apple, shown on the cards of apps with [App.ios] and no [App.iosUrl]. Only a real
/// App Store or public TestFlight link goes in [App.iosUrl]; until one exists the card shows this line instead.
String iosStatus(String version) => 'Version $version is uploaded to Apple and not yet on the App Store or a public TestFlight.';
