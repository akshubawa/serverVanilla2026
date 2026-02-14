import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/routes.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/dynamic_main_route.dart';

final List<GoRoute> peopleRoutes = [
  GoRoute(
    path: '/people',
    name: 'people',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "people",
          subRoutesDocumentId: "",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "people",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/people/guru',
    name: 'people/guru',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "people",
          subRoutesDocumentId: "guru",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "guru",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/people/sage',
    name: 'people/sage',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "people",
          subRoutesDocumentId: "sage",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "sage",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/people/author',
    name: 'people/author',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "people",
          subRoutesDocumentId: "author",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "author",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/people/therapist',
    name: 'people/therapist',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "people",
          subRoutesDocumentId: "therapist",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "therapist",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/people/counsellor',
    name: 'people/counsellor',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "people",
          subRoutesDocumentId: "counsellor",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "counsellor",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/people/coach',
    name: 'people/coach',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "people",
          subRoutesDocumentId: "coach",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "coach",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/people/influencer',
    name: 'people/influencer',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "people",
          subRoutesDocumentId: "influencer",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "influencer",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/people/actor',
    name: 'people/actor',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "people",
          subRoutesDocumentId: "actor",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "actor",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/people/healer',
    name: 'people/healer',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "people",
          subRoutesDocumentId: "healer",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "healer",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/people/healer/vartikashukla',
    name: 'people/healer/vartikashukla',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "people",
          subRoutesDocumentId: "healer",
          subSubRouteId: "vartikashukla",
          fetchDirectionColonies: false,
          searchText: "vartikashukla",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/people/user',
    name: 'people/user',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "people",
          subRoutesDocumentId: "user",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "user",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/people/seeker',
    name: 'people/seeker',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "people",
          subRoutesDocumentId: "seeker",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "seeker",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/people/actor/priyanka',
    name: 'people/actor/priyanka',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "people",
          subRoutesDocumentId: "actor",
          subSubRouteId: "priyanka",
          fetchDirectionColonies: false,
          searchText: "about priyanka",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/people/influencer/dhruv',
    name: 'people/influencer/dhruv',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "people",
          subRoutesDocumentId: "influencer",
          subSubRouteId: "dhruv",
          fetchDirectionColonies: false,
          searchText: "about dhruv",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/people/user/akshat',
    name: 'people/user/akshat',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "people",
          subRoutesDocumentId: "user",
          subSubRouteId: "akshat",
          fetchDirectionColonies: false,
          searchText: "akshat",
          showBlocks: true,
        ),
      );
    },
  ),
];
