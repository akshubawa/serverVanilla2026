import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/routes.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/dynamic_main_route.dart';

final List<GoRoute> placesRoutes = [
  GoRoute(
    path: '/places',
    name: 'places',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "places",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/places/localities',
    name: 'places/localities',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "localities",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "localities",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/places/ashram',
    name: 'places/ashram',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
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
    path: '/places/monastery',
    name: 'places/monastery',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "monastery",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "monastery",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/places/retreat',
    name: 'places/retreat',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "retreat",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "retreat",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/places/temples',
    name: 'places/temples',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "temples",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "temples",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/places/church',
    name: 'places/church',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "church",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "church",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/places/gurudwara',
    name: 'places/gurudwara',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "gurudwara",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "gurudwara",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/places/mosque',
    name: 'places/mosque',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "mosque",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "mosque",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/places/synagogue',
    name: 'places/synagogue',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "synagogue",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "synagogue",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/places/localities/vikaspuri',
    name: 'places/localities/vikaspuri',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "localities",
          subSubRouteId: "vikaspuri",
          fetchDirectionColonies: false,
          searchText: "vikaspuri",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/places/localities/vikaspuri/jaingrocerystore',
    name: 'places/localities/vikaspuri/jaingrocerystore',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "localities",
          subSubRouteId: "vikaspuri",
          subRoute3: "jaingrocerystore",
          fetchDirectionColonies: false,
          searchText: "jaingrocerystore",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/places/localities/vikaspuri/rwafblocksouth',
    name: 'places/localities/vikaspuri/rwafblocksouth',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "localities",
          subSubRouteId: "vikaspuri",
          subRoute3: "rwafblocksouth",
          fetchDirectionColonies: false,
          searchText: "rwafblocksouth",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/places/cities',
    name: 'places/cities',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "cities",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "cities",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/places/cities/delhi',
    name: 'places/cities/delhi',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "cities",
          subSubRouteId: "delhi",
          fetchDirectionColonies: false,
          searchText: "delhi",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/places/cities/mumbai',
    name: 'places/cities/mumbai',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "cities",
          subSubRouteId: "mumbai",
          fetchDirectionColonies: false,
          searchText: "mumbai",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/places/cities/mumbai/airports',
    name: 'places/cities/mumbai/airports',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "cities",
          subSubRouteId: "mumbai",
          subRoute3: "airports",
          fetchDirectionColonies: false,
          searchText: "airports",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/places/faith',
    name: 'places/faith',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "faith",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "faith",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/places/faith/temples',
    name: 'places/faith/temples',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "faith",
          subSubRouteId: "temples",
          fetchDirectionColonies: false,
          searchText: "temples",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/places/faith/church',
    name: 'places/faith/church',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "church",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "church",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/places/faith/mosque',
    name: 'places/faith/mosque',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "faith",
          subSubRouteId: "mosque",
          fetchDirectionColonies: false,
          searchText: "mosque",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/places/faith/synagogue',
    name: 'places/faith/synagogue',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "faith",
          subSubRouteId: "synagogue",
          fetchDirectionColonies: false,
          searchText: "synagogue",
          showBlocks: true,
        ),
      );
    },
  ),
  GoRoute(
    path: '/places/faith/monastery',
    name: 'places/faith/monastery',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "faith",
          subSubRouteId: "monastery",
          fetchDirectionColonies: false,
          searchText: "monastery",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/places/faith/gurudwara',
    name: 'places/faith/gurudwara',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "places",
          subRoutesDocumentId: "faith",
          subSubRouteId: "gurudwara",
          fetchDirectionColonies: false,
          searchText: "gurudwara",
          showBlocks: true,
        ),
      );
    },
  ),
];
