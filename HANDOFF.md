# Handoff

Running log for [site](https://github.com/SongNotesApp/site) ([songnotes.weirdbrains.com](https://songnotes.weirdbrains.com)), newest first. Shared rules: the collective `AGENTS.md` and this repo's [AGENTS.md](AGENTS.md).

## 2026-12-11: drum machine v1.4.0

What changed: apps carry their own release (`App.version`, default `releaseVersion` 1.3.0); the drum machine points at v1.4.0 (bar sections, shorter loops down to 1/64, 1/64 grid, exact-length arrangement, arrangement zoom, phone loop range) while controller, monitor and collab stay on 1.3.0. The iPhone line takes the app's version (`iosStatus(version)`): drum machine 1.4.0 build 9 is uploaded to Apple, still no public link. The hero button reads "Download" and the section "Downloads", since versions differ per app.

Checks: `dart analyze --fatal-infos` clean, `jaspr build`, `dart run tool/check_links.dart build/jaspr --external` (2 pages, 67 external links answer, 0 errors).

What's next: set `iosUrl` when Apple publishes a public link; if the other apps get a release, set their `version` (or raise `releaseVersion`).

## 2026-12-07: v1.3.0 on every platform, iPhone status

What changed: every download points at v1.3.0 (checked against the four [releases](https://github.com/SongNotesApp)); macOS links for all four apps (the notarization switch is gone); an iPhone (iOS) row for the drum machine and collab with their status (1.3.0 uploaded to Apple, not yet on the App Store or a public TestFlight, so no link); a "New in 1.3.0" list per app from its CHANGELOG; "Recently added" shots captioned with the release that added them (1.3.0 files, 1.2.0 loop range and Compare); SHA256SUMS.sig on every card and the signing key in the fine print. Earlier, unlogged: 1.2.0 and 1.3.0 downloads and shots (d34f24a), macOS links per app as the notarized files landed (86e11b4, a5553e1, 5aba608, 1948e38).

Checks: `dart analyze --fatal-infos` clean, `jaspr build`, `dart run tool/check_links.dart build/jaspr --external` (2 pages, 67 external links answer, 0 errors). Preview and live page checked in a headless browser.

What's next: when Apple publishes an App Store or public TestFlight link, set `iosUrl` for that app in `lib/content/apps.dart`.

## 2026-12-05: v1.1.0

What changed: download cards and links point at v1.1.0; the drum machine lists the backing track, tempo detection and scrolling, and has five new screenshots (backing track, tempo notice, loop with backing, a small window scrolled, the version label), taken from the clean v1.1.0 release build in a private virtual display with demo data.

Checks: `dart analyze` clean, `jaspr build`, `dart run tool/check_links.dart build/jaspr --external`.

## 2026-12-04: first version of the site

What changed: the Jaspr static site (hero, how the apps fit, a section per app with desktop and phone screenshots, download cards for the v1.0.1 releases with the SmartScreen and Gatekeeper note, the Weirdnet crates), the theme, the Pages workflow, and `tool/check_links.dart`.

Screenshots: the desktop shots of the drum machine, controller and monitor are the README shots (virtual display, demo data, chromeless); collab's were retaken full size in a private virtual display; phone shots come from the headless emulator with demo data.

Checks: `dart analyze` clean, `jaspr build`, `dart run tool/check_links.dart build/jaspr --external` (2 pages, 63 external links answer).

What's next: retake the drum machine phone screenshot at 1.0.1.
