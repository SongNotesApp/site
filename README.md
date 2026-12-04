# SongNotes site

The [SongNotes](https://songnotes.weirdbrains.com) website, by [Weird Brains](https://weirdbrains.com): what the four apps (drum machine, controller, monitor and collab) do, screenshots, and downloads for Linux, Windows, macOS and Android. Built with [Jaspr](https://jaspr.site) in static mode and deployed to GitHub Pages by `.github/workflows/pages.yml` on every push to `main`.

## Develop

Dart 3.14 and the Jaspr CLI:

```sh
dart pub global activate jaspr_cli 0.24.0-beta.1
dart pub get
jaspr serve            # http://localhost:8080
```

## Build and check

```sh
jaspr build --sitemap-domain https://songnotes.weirdbrains.com
dart run tool/check_links.dart build/jaspr --external    # links, clickable URLs, the weirdbrains.com footer link
dart run tool/serve.dart build/jaspr 8080                # a local look at the build
```

## Content

- `lib/content/apps.dart`: one entry per app (copy, features, screenshots, release file names).
- `lib/pages/home.dart`: the page; `lib/components/` the layout and the diagram.
- `lib/site.dart`: URLs and `releaseVersion`, the release every download link points at.
- `web/styles.css`: the theme (the `songnotes-theme` palette and contrast rules). Inter is self-hosted under the SIL Open Font License.
- `web/images/shots`: screenshots from a virtual display or the headless emulator, with demo data.

The site is licensed BSD-3-Clause (Weird Brains LLC).
