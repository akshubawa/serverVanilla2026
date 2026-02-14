import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/routes.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/dynamic_main_route.dart';

final List<GoRoute> vastuRoutes = [
  GoRoute(
    path: '/vastu',
    name: '/vastu',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "vastu",
          subRoutesDocumentId: "",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "vastu",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/vastu/products',
    name: '/vastu/products',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "vastu",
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
    path: '/vastu/books',
    name: '/vastu/books',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "vastu",
          subRoutesDocumentId: "books",
          fetchDirectionColonies: false,
          searchText: "books",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/vastu/courses',
    name: '/vastu/courses',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "vastu",
          subRoutesDocumentId: "courses",
          fetchDirectionColonies: false,
          searchText: "courses",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/vastu/products/idols',
    name: '/vastu/products/idols',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "vastu",
          subRoutesDocumentId: "products",
          subSubRouteId: "idols",
          fetchDirectionColonies: false,
          searchText: "idols",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/vastu/products/mandir',
    name: '/vastu/products/mandir',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "vastu",
          subRoutesDocumentId: "products",
          subSubRouteId: "mandir",
          fetchDirectionColonies: false,
          searchText: "mandir",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/vastu/products/puja',
    name: '/vastu/products/puja',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "vastu",
          subRoutesDocumentId: "products",
          subSubRouteId: "puja",
          fetchDirectionColonies: false,
          searchText: "puja",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/vastu/products/shivling',
    name: '/vastu/products/shivling',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "vastu",
          subRoutesDocumentId: "products",
          subSubRouteId: "shivling",
          fetchDirectionColonies: false,
          searchText: "shivling",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/vastu/products/yantra',
    name: '/vastu/products/yantra',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "vastu",
          subRoutesDocumentId: "products",
          subSubRouteId: "yantra",
          fetchDirectionColonies: false,
          searchText: "yantra",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/vastu/products/rudraksha',
    name: '/vastu/products/rudraksha',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "vastu",
          subRoutesDocumentId: "products",
          subSubRouteId: "rudraksha",
          fetchDirectionColonies: false,
          searchText: "rudraksha",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/vastu/products/plants',
    name: '/vastu/products/plants',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "vastu",
          subRoutesDocumentId: "products",
          subSubRouteId: "plants",
          fetchDirectionColonies: false,
          searchText: "plants",
          showBlocks: true,
        ),
      );
    },
  ),
];
