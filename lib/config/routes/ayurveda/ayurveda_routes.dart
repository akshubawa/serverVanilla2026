import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/routes.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/dynamic_main_route.dart';

final List<GoRoute> ayurvedaRoutes = [
  GoRoute(
    path: '/ayurveda',
    name: '/ayurveda',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ayurveda",
          subRoutesDocumentId: "",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "ayurveda",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ayurveda/products',
    name: '/ayurveda/products',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ayurveda",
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
    path: '/ayurveda/books',
    name: '/ayurveda/books',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ayurveda",
          subRoutesDocumentId: "books",
          fetchDirectionColonies: false,
          searchText: "books",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ayurveda/courses',
    name: '/ayurveda/courses',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ayurveda",
          subRoutesDocumentId: "courses",
          fetchDirectionColonies: false,
          searchText: "courses",
          showBlocks: true,
        ),
      );
    },
  ),
];
