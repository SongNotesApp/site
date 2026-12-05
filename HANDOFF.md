# Handoff

Running log for [site](https://github.com/SongNotesApp/site) ([songnotes.weirdbrains.com](https://songnotes.weirdbrains.com)), newest first. Shared rules: the collective `AGENTS.md` and this repo's [AGENTS.md](AGENTS.md).

## 2026-12-05: v1.1.0

What changed: download cards and links point at v1.1.0; the drum machine lists the backing track, tempo detection and scrolling, and has five new screenshots (backing track, tempo notice, loop with backing, a small window scrolled, the version label), taken from the clean v1.1.0 release build in a private virtual display with demo data.

Checks: `dart analyze` clean, `jaspr build`, `dart run tool/check_links.dart build/jaspr --external`.

## 2026-12-04: first version of the site

What changed: the Jaspr static site (hero, how the apps fit, a section per app with desktop and phone screenshots, download cards for the v1.0.1 releases with the SmartScreen and Gatekeeper note, the Weirdnet crates), the theme, the Pages workflow, and `tool/check_links.dart`.

Screenshots: the desktop shots of the drum machine, controller and monitor are the README shots (virtual display, demo data, chromeless); collab's were retaken full size in a private virtual display; phone shots come from the headless emulator with demo data.

Checks: `dart analyze` clean, `jaspr build`, `dart run tool/check_links.dart build/jaspr --external` (2 pages, 63 external links answer).

What's next: retake the drum machine phone screenshot at 1.0.1.
