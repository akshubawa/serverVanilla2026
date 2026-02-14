import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/routes.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/dynamic_main_route.dart';

final List<GoRoute> retreatRoutes = [
  GoRoute(
    path: '/retreat',
    name: '/retreat',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "retreat",
          subRoutesDocumentId: "",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "retreat",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/retreat/ashram',
    name: '/retreat/ashram',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "retreat",
          subRoutesDocumentId: "ashram",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "ashram",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/retreat/resort',
    name: '/retreat/resort',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "retreat",
          subRoutesDocumentId: "resort",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "resort",
          showBlocks: true,
        ),
      );
    },
  ),
];
