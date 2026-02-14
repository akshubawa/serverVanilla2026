import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/routes.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/dynamic_main_route.dart';

final List<GoRoute> jyotishRoutes = [
  GoRoute(
    path: '/jyotish',
    name: '/jyotish',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "jyotish",
          subRoutesDocumentId: "",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "jyotish",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/jyotish/products',
    name: '/jyotish/products',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "jyotish",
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
    path: '/jyotish/books',
    name: '/jyotish/books',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "jyotish",
          subRoutesDocumentId: "books",
          fetchDirectionColonies: false,
          searchText: "books",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/jyotish/courses',
    name: '/jyotish/courses',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "jyotish",
          subRoutesDocumentId: "courses",
          fetchDirectionColonies: false,
          searchText: "courses",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/jyotish/products/fashion',
    name: '/jyotish/products/fashion',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "jyotish",
          subRoutesDocumentId: "products",
          subSubRouteId: "fashion",
          fetchDirectionColonies: false,
          searchText: "fashion",
          showBlocks: true,
        ),
      );
    },
  ),
];
