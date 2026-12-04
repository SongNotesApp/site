import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'package:jaspr_router/jaspr_router.dart';

import 'components/layout.dart';
import 'pages/home.dart';
import 'site.dart';

/// Every page of the site. Static mode renders each route to its own HTML file; `/404` becomes
/// `404.html`, which GitHub Pages serves for unknown paths.
class App extends StatelessComponent {
  const App({super.key});

  @override
  Component build(BuildContext context) {
    return Router(
      routes: [
        Route(
          path: '/',
          title: '$siteTitle: $siteTagline',
          builder: (_, _) => const Layout(child: Home()),
        ),
        Route(
          path: '/404',
          title: 'Not found · $siteTitle',
          builder: (_, _) => const Layout(child: _NotFound()),
        ),
      ],
      errorBuilder: (_, _) => const Layout(child: _NotFound()),
    );
  }
}

class _NotFound extends StatelessComponent {
  const _NotFound();

  @override
  Component build(BuildContext context) {
    return section(classes: 'page-hero wrap', [
      h1([Component.text('Not found')]),
      p(classes: 'lede', [
        Component.text('That page is not here. '),
        a(href: '/', [Component.text('Back home')]),
      ]),
    ]);
  }
}
