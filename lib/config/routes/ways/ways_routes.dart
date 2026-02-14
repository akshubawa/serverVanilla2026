import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/routes.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/dynamic_main_route.dart';

final List<GoRoute> waysRoutes = [
  GoRoute(
    path: '/ways',
    name: 'ways',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "ways",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/entertainment',
    name: 'ways/entertainment',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "entertainment",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "entertainment",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/entertainment/movies',
    name: 'ways/entertainment/movies',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "entertainment",
          subSubRouteId: "movies",
          fetchDirectionColonies: false,
          searchText: "movies",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/entertainment/social',
    name: 'ways/entertainment/social',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "entertainment",
          subSubRouteId: "social",
          fetchDirectionColonies: false,
          searchText: "social",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/ways/entertainment/sports',
    name: 'ways/entertainment/sports',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "entertainment",
          subSubRouteId: "sports",
          fetchDirectionColonies: false,
          searchText: "sports",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/ways/entertainment/tv',
    name: 'ways/entertainment/tv',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "entertainment",
          subSubRouteId: "tv",
          fetchDirectionColonies: false,
          searchText: "tv",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/ways/psychology',
    name: 'ways/psychology',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "psychology",
          // subSubRouteId: "tv",
          fetchDirectionColonies: false,
          searchText: "psychology",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/ways/psychology/coaching',
    name: 'ways/psychology/coaching',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "psychology",
          subSubRouteId: "coaching",
          fetchDirectionColonies: false,
          searchText: "coaching",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/ways/psychology/counselling',
    name: 'ways/psychology/counselling',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "psychology",
          subSubRouteId: "counselling",
          fetchDirectionColonies: false,
          searchText: "counselling",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/ways/psychology/therapy',
    name: 'ways/psychology/therapy',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "psychology",
          subSubRouteId: "therapy",
          fetchDirectionColonies: false,
          searchText: "therapy",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/ways/psychology/therapy/ayurved',
    name: 'ways/psychology/therapy/ayurved',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "psychology",
          subSubRouteId: "therapy",
          subRoute3: "ayurved",
          fetchDirectionColonies: false,
          searchText: "ayurved",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/ways/ayurveda',
    name: 'ways/ayurveda',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "ayurveda",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "ayurveda",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/vastu',
    name: 'ways/vastu',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "vastu",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "vastu",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/therapy',
    name: 'ways/therapy',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "therapy",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "therapy",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/counselling',
    name: 'ways/counselling',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "counselling",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "counselling",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/coaching',
    name: 'ways/coaching',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "coaching",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "coaching",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/yoga',
    name: 'ways/yoga',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "yoga",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "yoga",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/yoga/bhaktiyoga',
    name: 'ways/yoga/bhaktiyoga',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "yoga",
          subSubRouteId: "bhaktiyoga",
          fetchDirectionColonies: false,
          searchText: "bhaktiyoga",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/yoga/hathayoga',
    name: 'ways/yoga/hathayoga',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "yoga",
          subSubRouteId: "hathayoga",
          fetchDirectionColonies: false,
          searchText: "hathayoga",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/yoga/ashtangayoga',
    name: 'ways/yoga/ashtangayoga',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "yoga",
          subSubRouteId: "ashtangayoga",
          fetchDirectionColonies: false,
          searchText: "ashtangayoga",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/yoga/jnanayoga',
    name: 'ways/yoga/jnanayoga',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "yoga",
          subSubRouteId: "jnanayoga",
          fetchDirectionColonies: false,
          searchText: "jnanayoga",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/yoga/karmayoga',
    name: 'ways/yoga/karmayoga',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "yoga",
          subSubRouteId: "karmayoga",
          fetchDirectionColonies: false,
          searchText: "karmayoga",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/yoga/kundaliniyoga',
    name: 'ways/yoga/kundaliniyoga',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "yoga",
          subSubRouteId: "kundaliniyoga",
          fetchDirectionColonies: false,
          searchText: "kundaliniyoga",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/yoga/mahayoga',
    name: 'ways/yoga/mahayoga',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "yoga",
          subSubRouteId: "mahayoga",
          fetchDirectionColonies: false,
          searchText: "mahayoga",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/yoga/rajayoga',
    name: 'ways/yoga/rajayoga',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "yoga",
          subSubRouteId: "rajayoga",
          fetchDirectionColonies: false,
          searchText: "rajayoga",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/yoga/siddhayoga',
    name: 'ways/yoga/siddhayoga',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "yoga",
          subSubRouteId: "siddhayoga",
          fetchDirectionColonies: false,
          searchText: "siddhayoga",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/yoga/srividya',
    name: 'ways/yoga/srividya',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "yoga",
          subSubRouteId: "srividya",
          fetchDirectionColonies: false,
          searchText: "srividya",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/jyotish',
    name: '/ways/jyotish',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "jyotish",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "jyotish",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/tarot',
    name: '/ways/tarot',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "tarot",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "tarot",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/lawofattraction',
    name: '/ways/lawofattraction',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "lawofattraction",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "lawofattraction",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/pastliferegression',
    name: '/ways/pastliferegression',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "pastliferegression",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "pastliferegression",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/reiki',
    name: '/ways/reiki',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "reiki",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "reiki",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/pranichealing',
    name: '/ways/pranichealing',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "pranichealing",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "pranichealing",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/ways/acupressure',
    name: '/ways/acupressure',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "ways",
          subRoutesDocumentId: "acupressure",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "acupressure",
          showBlocks: true,
        ),
      );
    },
  ),
];
