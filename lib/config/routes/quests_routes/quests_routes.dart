import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/routes.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/dynamic_main_route.dart';

final List<GoRoute> questsRoutes = [
  GoRoute(
    path: '/quests',
    name: 'quests',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "quests",
          subRoutesDocumentId: "",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "quests",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/quests/health',
    name: '/quests/health',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "quests",
          subRoutesDocumentId: "health",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "health",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/quests/career',
    name: '/quests/career',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "quests",
          subRoutesDocumentId: "career",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "career",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/quests/money',
    name: '/quests/money',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "quests",
          subRoutesDocumentId: "money",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "money",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/quests/relationship',
    name: '/quests/relationship',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "quests",
          subRoutesDocumentId: "relationship",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "relationship",
          showBlocks: true,
        ),
      );
    },
  ),
];
