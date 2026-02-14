import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/routes.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/dynamic_main_route.dart';

final List<GoRoute> counsellingRoutes = [
  GoRoute(
    path: '/counselling',
    name: '/counselling',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "counselling",
          subRoutesDocumentId: "",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "counselling",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/counselling/books',
    name: '/counselling/books',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "counselling",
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
    path: '/counselling/courses',
    name: '/counselling/courses',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "counselling",
          subRoutesDocumentId: "courses",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "courses",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/counselling/products/books',
    name: '/counselling/products/books',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "counselling",
          subRoutesDocumentId: "products",
          subSubRouteId: "books",
          fetchDirectionColonies: false,
          searchText: "books",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/counselling/products/courses',
    name: '/counselling/products/courses',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "counselling",
          subRoutesDocumentId: "products",
          subSubRouteId: "courses",
          fetchDirectionColonies: false,
          searchText: "courses",
          showBlocks: true,
        ),
      );
    },
  ),
];
