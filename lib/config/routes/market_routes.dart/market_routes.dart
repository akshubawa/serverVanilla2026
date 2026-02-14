import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/routes.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/dynamic_main_route.dart';

final List<GoRoute> marketRoutes = [
  GoRoute(
    path: '/market',
    name: 'market',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "market",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/occult',
    name: 'market/occult',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "occult",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "occult",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/occult/astro',
    name: 'market/occult/astro',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "occult",
          subSubRouteId: "astro",
          fetchDirectionColonies: false,
          searchText: "astro",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/occult/tarot',
    name: 'market/occult/tarot',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "occult",
          subSubRouteId: "tarot",
          fetchDirectionColonies: false,
          searchText: "tarot",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/jyotish/fashion',
    name: 'market/jyotish/fashion',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "jyotish",
          subSubRouteId: "fashion",
          fetchDirectionColonies: false,
          searchText: "fashion",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/fashion',
    name: 'market/fashion',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "fashion",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "fashion",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/yoga',
    name: 'market/yoga',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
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
    path: '/market/yoga/books',
    name: 'market/yoga/books',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "yoga",
          subSubRouteId: "books",
          fetchDirectionColonies: false,
          searchText: "books",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/yoga/courses',
    name: 'market/yoga/courses',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "yoga",
          subSubRouteId: "courses",
          fetchDirectionColonies: false,
          searchText: "courses",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/ayurved/books',
    name: 'market/ayurved/books',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "ayurved",
          subSubRouteId: "books",
          fetchDirectionColonies: false,
          searchText: "books",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/ayurved/courses',
    name: 'market/ayurved/courses',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "ayurved",
          subSubRouteId: "courses",
          fetchDirectionColonies: false,
          searchText: "courses",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/jyotish/books',
    name: 'market/jyotish/books',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "jyotish",
          subSubRouteId: "books",
          fetchDirectionColonies: false,
          searchText: "books",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/jyotish/courses',
    name: 'market/jyotish/courses',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "jyotish",
          subSubRouteId: "courses",
          fetchDirectionColonies: false,
          searchText: "courses",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/vastu/books',
    name: 'market/vastu/books',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "vastu",
          subSubRouteId: "books",
          fetchDirectionColonies: false,
          searchText: "books",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/vastu/courses',
    name: 'market/vastu/courses',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "vastu",
          subSubRouteId: "courses",
          fetchDirectionColonies: false,
          searchText: "courses",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/coaching/books',
    name: 'market/coaching/books',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "coaching",
          subSubRouteId: "books",
          fetchDirectionColonies: false,
          searchText: "books",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/coaching/courses',
    name: 'market/coaching/courses',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "coaching",
          subSubRouteId: "courses",
          fetchDirectionColonies: false,
          searchText: "courses",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/market/coaching',
    name: 'market/coaching',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "coaching",
          fetchDirectionColonies: false,
          searchText: "coaching",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/counselling',
    name: 'market/counselling',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "counselling",
          fetchDirectionColonies: false,
          searchText: "counselling",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/therapy',
    name: 'market/therapy',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "therapy",
          fetchDirectionColonies: false,
          searchText: "therapy",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/counselling/books',
    name: 'market/counselling/books',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "counselling",
          subSubRouteId: "books",
          fetchDirectionColonies: false,
          searchText: "books",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/counselling/courses',
    name: 'market/counselling/courses',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "counselling",
          subSubRouteId: "courses",
          fetchDirectionColonies: false,
          searchText: "courses",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/therapy/books',
    name: 'market/therapy/books',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "therapy",
          subSubRouteId: "books",
          fetchDirectionColonies: false,
          searchText: "books",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/therapy/courses',
    name: 'market/therapy/courses',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "therapy",
          subSubRouteId: "courses",
          fetchDirectionColonies: false,
          searchText: "courses",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/market/therapy/ayurved',
    name: 'market/therapy/ayurved',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "therapy",
          subSubRouteId: "ayurved",
          fetchDirectionColonies: false,
          searchText: "ayurved",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/occult/books',
    name: 'market/occult/books',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "occult",
          subSubRouteId: "books",
          fetchDirectionColonies: false,
          searchText: "books",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/occult/courses',
    name: 'market/occult/courses',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "occult",
          subSubRouteId: "courses",
          fetchDirectionColonies: false,
          searchText: "courses",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/vastu/puja',
    name: 'market/vastu/puja',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "vastu",
          subSubRouteId: "puja",
          fetchDirectionColonies: false,
          searchText: "puja",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/vastu/rudraksha',
    name: 'market/vastu/rudraksha',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "vastu",
          subSubRouteId: "rudraksha",
          fetchDirectionColonies: false,
          searchText: "rudraksha",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/vastu/yantra',
    name: 'market/vastu/yantra',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "vastu",
          subSubRouteId: "yantra",
          fetchDirectionColonies: false,
          searchText: "yantra",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/vastu/shivling',
    name: 'market/vastu/shivling',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "vastu",
          subSubRouteId: "shivling",
          fetchDirectionColonies: false,
          searchText: "shivling",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/ayurved',
    name: 'market/ayurved',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "ayurved",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "ayurved",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/jyotish',
    name: 'market/jyotish',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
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
    path: '/market/vastu',
    name: 'market/vastu',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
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
    path: '/market/vastu/mandir',
    name: 'market/vastu/mandir',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "vastu",
          subSubRouteId: "mandir",
          fetchDirectionColonies: false,
          searchText: "mandir",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/vastu/idols',
    name: 'market/vastu/idols',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "vastu",
          subSubRouteId: "idols",
          fetchDirectionColonies: false,
          searchText: "idols",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/grocery',
    name: 'market/grocery',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "grocery",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "grocery",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/furniture',
    name: 'market/furniture',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "furniture",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "furniture",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/home',
    name: 'market/home',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "home",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "home",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/beauty',
    name: 'market/beauty',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "beauty",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "beauty",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/health',
    name: 'market/health',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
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
    path: '/market/gifts',
    name: 'market/gifts',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "gifts",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "gifts",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/electronics',
    name: 'market/electronics',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "electronics",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "electronics",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/computers',
    name: 'market/computers',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "computers",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/books',
    name: 'market/books',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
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
    path: '/market/vastu/plants',
    name: 'market/vastu/plants',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "vastu",
          subSubRouteId: "plants",
          fetchDirectionColonies: false,
          searchText: "plants",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/vastu/plants/brands',
    name: 'market/vastu/plants/brands',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "vastu",
          subSubRouteId: "plants",
          subRoute3: "brands",
          fetchDirectionColonies: false,
          searchText: "brands",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/market/vastu/plants/brands/plantori',
    name: 'market/vastu/plants/brands/plantori',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "market",
          subRoutesDocumentId: "vastu",
          subSubRouteId: "plants",
          subRoute3: "brands",
          subRoute4: "plantori",
          fetchDirectionColonies: false,
          searchText: "plantori",
          showBlocks: true,
        ),
      );
    },
  ),
];
