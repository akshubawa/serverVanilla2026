import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/routes.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/dynamic_main_route.dart';

final List<GoRoute> occultRoutes = [
  GoRoute(
    path: '/occult',
    name: '/occult',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "occult",
          subRoutesDocumentId: "",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "occult",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/occult/astro',
    name: '/occult/astro',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "occult",
          subRoutesDocumentId: "astro",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "astro",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/occult/tarot',
    name: '/occult/tarot',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "occult",
          subRoutesDocumentId: "tarot",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "tarot",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/occult/courses',
    name: '/occult/courses',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "occult",
          subRoutesDocumentId: "courses",
          fetchDirectionColonies: false,
          searchText: "courses",
          showBlocks: true,
        ),
      );
    },
  ),
];
