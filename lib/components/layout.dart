import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';

import '../site.dart';

const _nav = [
  ('/#apps', 'Apps'),
  ('/#how', 'How it fits'),
  ('/#downloads', 'Downloads'),
  ('/#weirdnet', 'Weirdnet'),
];

/// Header, main and footer around a page.
class Layout extends StatelessComponent {
  const Layout({required this.child, super.key});

  final Component child;

  @override
  Component build(BuildContext context) {
    return Component.fragment([
      a(href: '#content', classes: 'skip-link', [Component.text('Skip to content')]),
      header(classes: 'site-header', [
        div(classes: 'header-inner wrap', [
          a(href: '/', classes: 'logo', [
            img(src: '/images/logo.svg', alt: '', width: 36, height: 36),
            span([Component.text(siteTitle)]),
          ]),
          nav(classes: 'site-nav', [
            for (final (href, label) in _nav) a(href: href, [Component.text(label)]),
            a(href: orgUrl, target: Target.blank, attributes: {'rel': 'noopener noreferrer'}, [
              Component.text('GitHub'),
            ]),
          ]),
        ]),
      ]),
      Component.element(tag: 'main', id: 'content', children: [child]),
      footer(classes: 'site-footer', [
        div(classes: 'footer-inner wrap', [
          p([
            Component.text('SongNotes is a '),
            a(href: mainSiteUrl, [Component.text('Weird Brains')]),
            Component.text(' project. The apps are BSD-3-Clause.'),
          ]),
          div(classes: 'footer-links', [
            a(href: orgUrl, [Component.text('GitHub')]),
            a(href: weirdnetSiteUrl, [Component.text('Weirdnet')]),
            a(href: taurUrl, [Component.text('TAUR')]),
            a(href: mainSiteUrl, [Component.text('weirdbrains.com')]),
          ]),
        ]),
      ]),
    ]);
  }
}
