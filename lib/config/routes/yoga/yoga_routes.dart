import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/routes.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/dynamic_main_route.dart';

final List<GoRoute> yogaRoutes = [
  GoRoute(
    path: '/yoga',
    name: '/yoga',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "yoga",
          subRoutesDocumentId: "",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "yoga",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/yoga/products',
    name: '/yoga/products',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "yoga",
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
    path: '/yoga/books',
    name: '/yoga/books',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "yoga",
          subRoutesDocumentId: "books",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "books",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/yoga/courses',
    name: '/yoga/courses',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "yoga",
          subRoutesDocumentId: "courses",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "courses",
          showBlocks: true,
        ),
      );
    },
  ),
];
