import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/routes.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/dynamic_supply_route.dart';

final List<GoRoute> supplyRoutes = [
  GoRoute(
    path: '/supply/yoga',
    name: '/supply/yoga',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicSupplyRoute(
          mainDocumentId: "yoga",
          subRoutesDocumentId: "",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "yoga",
          showBlocks: true,
        ),
      );
    },
  ),

  GoRoute(
    path: '/supply/yoga/serviceprovider',
    name: '/supply/yoga/serviceprovider',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const DynamicSupplyRoute(
          mainDocumentId: "yoga",
          subRoutesDocumentId: "serviceprovider",
          // subSubRouteId: "",
          fetchDirectionColonies: false,
          searchText: "serviceprovider",
          showBlocks: true,
        ),
      );
    },
  ),
];
