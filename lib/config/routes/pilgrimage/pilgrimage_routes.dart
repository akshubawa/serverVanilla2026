import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/routes.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/dynamic_main_route.dart';

final List<GoRoute> pilgrimageRoutes = [
  GoRoute(
    path: '/pilgrimage',
    name: '/pilgrimage',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "pilgrimage",
          subRoutesDocumentId: "",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "pilgrimage",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/pilgrimage/church',
    name: '/pilgrimage/church',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "pilgrimage",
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
    path: '/pilgrimage/gurudwara',
    name: '/pilgrimage/gurudwara',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "pilgrimage",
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
    path: '/pilgrimage/monastery',
    name: '/pilgrimage/monastery',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "pilgrimage",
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
    path: '/pilgrimage/mosque',
    name: '/pilgrimage/mosque',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "pilgrimage",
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
    path: '/pilgrimage/synagogue',
    name: '/pilgrimage/synagogue',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "pilgrimage",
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
    path: '/pilgrimage/temples',
    name: '/pilgrimage/temples',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "pilgrimage",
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
    path: '/pilgrimage/products/books',
    name: '/pilgrimage/products/books',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "pilgrimage",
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
    path: '/pilgrimage/products/courses',
    name: '/pilgrimage/products/courses',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicRoute(
          mainDocumentId: "pilgrimage",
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
