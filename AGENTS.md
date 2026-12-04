# AGENTS.md

The [Weird Brains](https://weirdbrains.com) collective `AGENTS.md` applies to this repository. On top of it:

- This is the SongNotes website (Jaspr, static mode), deployed to [songnotes.weirdbrains.com](https://songnotes.weirdbrains.com) by the Pages workflow on every push to `main`.
- Before every commit: `dart analyze` clean, `jaspr build --sitemap-domain https://songnotes.weirdbrains.com` succeeds and `dart run tool/check_links.dart build/jaspr` passes (CI runs it; add `--external` to fetch external links too). No Python: tools are Dart.
- Content comes from the apps' own READMEs and release notes. Do not publish known-gaps, roadmap or "coming soon" lists. No host names, home paths or personal names; refer to the owner as m3talsmith if at all. Every prose mention of Weird Brains links to https://weirdbrains.com, and every page keeps the footer link.
- Colours are the `songnotes-theme` tokens (see `web/styles.css` for the contrast rules). Screenshots are taken only in a virtual display or the headless emulator with demo data, with the apps chromeless; never on a live desktop.
- When an app releases, bump `releaseVersion` in `lib/site.dart`, check the file names in `lib/content/apps.dart` against the release, and retake screenshots that changed.
- Changes go straight to `main`.
