import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/routes.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/dynamic_main_route.dart';

final List<GoRoute> coachingRoutes = [
  GoRoute(
    path: '/coaching',
    name: '/coaching',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "coaching",
          subRoutesDocumentId: "",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "coaching",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/coaching/products',
    name: '/coaching/products',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "coaching",
          subRoutesDocumentId: "products",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "products",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/coaching/books',
    name: '/coaching/books',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "coaching",
          subRoutesDocumentId: "books",

          fetchDirectionColonies: false,
          searchText: "books",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/coaching/courses',
    name: '/coaching/courses',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "coaching",
          subRoutesDocumentId: "courses",

          fetchDirectionColonies: false,
          searchText: "courses",
          showBlocks: true,
        ),
      );
    },
  ),
];
