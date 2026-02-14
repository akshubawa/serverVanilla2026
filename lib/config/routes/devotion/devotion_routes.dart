import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/routes.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/dynamic_main_route.dart';

final List<GoRoute> devotionRoutes = [
  GoRoute(
    path: '/devotion',
    name: '/devotion',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "devotion",
          subRoutesDocumentId: "",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "devotion",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/devotion/buddhism',
    name: '/devotion/buddhism',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "devotion",
          subRoutesDocumentId: "buddhism",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "buddhism",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/devotion/christianity',
    name: '/devotion/christianity',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "devotion",
          subRoutesDocumentId: "christianity",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "christianity",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/devotion/hinduism',
    name: '/devotion/hinduism',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "devotion",
          subRoutesDocumentId: "hinduism",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "hinduism",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/devotion/islam',
    name: '/devotion/islam',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "devotion",
          subRoutesDocumentId: "islam",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "islam",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/devotion/jainism',
    name: '/devotion/jainism',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "devotion",
          subRoutesDocumentId: "jainism",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "jainism",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/devotion/judaism',
    name: '/devotion/judaism',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "devotion",
          subRoutesDocumentId: "judaism",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "judaism",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/devotion/parsi',
    name: '/devotion/parsi',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "devotion",
          subRoutesDocumentId: "parsi",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "parsi",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/devotion/sikhism',
    name: '/devotion/sikhism',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "devotion",
          subRoutesDocumentId: "sikhism",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "sikhism",
          showBlocks: true,
        ),
      );
    },
  ),
];
