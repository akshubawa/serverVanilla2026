import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/routes/ayurveda/ayurveda_routes.dart';
import 'package:servervanilla2026/config/routes/coaching/coaching_routes.dart';
import 'package:servervanilla2026/config/routes/counselling/counselling_routes.dart';
import 'package:servervanilla2026/config/routes/jyotish/jyotish_routes.dart';
import 'package:servervanilla2026/config/routes/occult/occult_routes.dart';
import 'package:servervanilla2026/config/routes/pilgrimage/pilgrimage_routes.dart';
import 'package:servervanilla2026/config/routes/quests_routes/quests_routes.dart';
import 'package:servervanilla2026/config/routes/devotion/devotion_routes.dart';
import 'package:servervanilla2026/config/routes/retreat/retreat_routes.dart';
import 'package:servervanilla2026/config/routes/supply_routes/supply_routes.dart';
import 'package:servervanilla2026/config/routes/therapy/therapy_routes.dart';
import 'package:servervanilla2026/config/routes/vastu/vastu_routes.dart';
import 'package:servervanilla2026/config/routes/ways/ways_routes.dart';
import 'package:servervanilla2026/config/routes/places_routes/places_routes.dart';
import 'package:servervanilla2026/config/routes/market_routes.dart/market_routes.dart';
import 'package:servervanilla2026/config/routes/people_routes/people_routes.dart';
import 'package:servervanilla2026/config/routes/yoga/yoga_routes.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_home_supply.dart';
import 'package:servervanilla2026/domain/models/chats/chat_models/session.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_add_route/admin_add_routes.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_add_supply_route/admin_add_supply_routes.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_products/admin_products.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_services/admin_services.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_supply_routes/admin_supply_routes.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_supply_routes/edit_supply_routes/edit_supply_routes.dart';
import 'package:servervanilla2026/presentation/pages/admin/dataconsistency/data_consistency_chats.dart';
import 'package:servervanilla2026/presentation/pages/admin/dataconsistency/data_consistency_searches.dart';
import 'package:servervanilla2026/presentation/pages/admin/dataconsistency/data_consistency_users.dart';
import 'package:servervanilla2026/presentation/pages/admin/edit_site_content/edit_site_content.dart';
import 'package:servervanilla2026/presentation/pages/admin/edit_site_page/edit_site_page.dart';
import 'package:servervanilla2026/presentation/pages/admin/usersettings/admin_main.dart';
import 'package:servervanilla2026/presentation/globalwidgets/search/search_page.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_dashboard/admin_dashboard.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_routes/admin_routes.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_routes/edit_routes/edit_routes.dart';
import 'package:servervanilla2026/presentation/pages/chat/convo_chat.dart';
import 'package:servervanilla2026/presentation/pages/admin/dataedit/data_edit_chats.dart';
import 'package:servervanilla2026/presentation/pages/admin/dataedit/data_edit_searches.dart';
import 'package:servervanilla2026/presentation/pages/admin/dataedit/data_edit_users.dart';
import 'package:servervanilla2026/presentation/pages/admin/dataedit/data_edit_usersname.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/appHome/home_page.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/appHome/supply_home_page.dart';
import 'package:servervanilla2026/presentation/pages/user/profile/profile_admin.dart';
import 'package:servervanilla2026/presentation/pages/user/profile/profile_dashboard/profile_dashboard.dart';
import 'package:servervanilla2026/presentation/pages/user/profile/profile_screen.dart';
import 'package:servervanilla2026/presentation/pages/user/profile/profile_user.dart';
import 'package:servervanilla2026/presentation/pages/main/auth_pages/check_auth.dart';
import 'package:servervanilla2026/presentation/pages/admin/app_settings/admin_profile.dart';
import 'package:servervanilla2026/presentation/pages/main/auth_pages/auth_login.dart';
import 'package:servervanilla2026/presentation/pages/main/auth_pages/auth_signup.dart';

final List<GoRoute> staticRoutes = [
  GoRoute(
    path: '/',
    name: '/',
    pageBuilder: (context, state) => buildPageWithDefaultTransition(
      context: context,
      state: state,
      child: const CheckAuthentication(),
    ),
  ),
  GoRoute(
    path: '/demand',
    name: '/demand',
    pageBuilder: (context, state) => buildPageWithDefaultTransition(
      context: context,
      state: state,
      child: const CheckAuthentication(),
    ),
  ),
  GoRoute(
    path: '/network',
    name: '/network',
    pageBuilder: (context, state) => buildPageWithDefaultTransition(
      context: context,
      state: state,
      child: const HomePage(),
    ),
  ),
  GoRoute(
    path: '/supply',
    name: '/supply',
    pageBuilder: (context, state) => buildPageWithDefaultTransition(
      context: context,
      state: state,
      child: const SupplyHomePage(),
    ),
  ),
  GoRoute(
    path: '/adminroutes',
    name: '/adminroutes',
    pageBuilder: (context, state) => buildPageWithDefaultTransition(
      context: context,
      state: state,
      child: const AdminRoutes(),
    ),
  ),
  GoRoute(
    path: '/adminsupplyroutes',
    name: '/adminsupplyroutes',
    pageBuilder: (context, state) => buildPageWithDefaultTransition(
      context: context,
      state: state,
      child: const AdminSupplyRoutes(),
    ),
  ),
  GoRoute(
    path: '/editroutes',
    name: '/editroutes',
    pageBuilder: (context, state) => buildPageWithDefaultTransition(
      context: context,
      state: state,
      child: const EditRoutes(),
    ),
  ),
  GoRoute(
    path: '/editsupplyroutes',
    name: '/editsupplyroutes',
    pageBuilder: (context, state) => buildPageWithDefaultTransition(
      context: context,
      state: state,
      child: const EditSupplyRoutes(),
    ),
  ),
  GoRoute(
    path: '/admineditsitepage',
    name: '/admineditsitepage',
    pageBuilder: (context, state) => buildPageWithDefaultTransition(
      context: context,
      state: state,
      child: const EditSitePage(),
    ),
  ),
  GoRoute(
    path: '/adminaddroutes',
    name: '/adminaddroutes',
    pageBuilder: (context, state) => buildPageWithDefaultTransition(
      context: context,
      state: state,
      child: const AddAdmninRoutes(),
    ),
  ),
  GoRoute(
    path: '/adminaddsupplyroutes',
    name: '/adminaddsupplyroutes',
    pageBuilder: (context, state) => buildPageWithDefaultTransition(
      context: context,
      state: state,
      child: const AddAdmninSupplyRoutes(),
    ),
  ),
  GoRoute(
    path: '/profileadmin',
    name: 'profileadmin',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const ProfileAdmin(),
      );
    },
  ),
  GoRoute(
    path: '/search',
    name: 'search',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        // child:  ViewWebsites()
        child: const SearchPage(),
      );
    },
  ),
  GoRoute(
    path: '/admindashboard',
    name: 'admindashboard',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        child: AdminDashboard(),
      );
    },
  ),
  GoRoute(
    path: '/chat',
    name: 'chat',
    pageBuilder: (context, state) {
      final userMap = (state.extra != null && state.extra is Session)
          ? state.extra as Session
          : Session();
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        child: ConvoChat(userMap: userMap),
      );
    },
  ),
  GoRoute(
    path: '/adminusers',
    name: 'adminusers',
    pageBuilder: (context, state) => buildPageWithDefaultTransition(
      context: context,
      state: state,
      child: const AdminProfile(),
    ),
  ),
  GoRoute(
    path: '/login',
    name: 'login',
    pageBuilder: (context, state) => buildPageWithDefaultTransition(
      context: context,
      state: state,
      child: const AuthLogin(),
    ),
  ),
  GoRoute(
    path: '/signUp',
    name: 'signUp',
    pageBuilder: (context, state) => buildPageWithDefaultTransition(
      context: context,
      state: state,
      child: const AuthSignUp(),
    ),
  ),
  GoRoute(
    path: '/@:username',
    name: 'username',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        child: ProfileScreen(
          profileUserName: state.pathParameters["username"]!,
        ),
      );
    },
  ),
  GoRoute(
    path: '/profile',
    name: 'profile',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        child: const ProfileUser(),
      );
    },
  ),
  GoRoute(
    path: '/admin',
    name: 'admin',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        child: const AdminMain(),
      );
    },
  ),
  GoRoute(
    path: '/profiledashboard',
    name: 'profiledashboard',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        child: ProfileDashboard(),
      );
    },
  ),
  GoRoute(
    path: '/admineditsitepagecontent',
    name: 'admineditsitepagecontent',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        child: const EditSiteContent(),
      );
    },
  ),
  GoRoute(
    path: '/admindataconsistencyusers',
    name: 'admindataconsistencyusers',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        child: const DataConsistencyUsersPage(),
      );
    },
  ),
  GoRoute(
    path: '/admindataconsistencysearches',
    name: 'admindataconsistencysearches',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        child: const DataConsistencySearches(),
      );
    },
  ),
  GoRoute(
    path: '/admindataconsistencychats',
    name: 'admindataconsistencychats',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        child: const DataChatsConsistency(),
      );
    },
  ),
  GoRoute(
    path: '/admindataeditusers',
    name: 'admindataeditusers',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        child: const DataEditUsersPage(),
      );
    },
  ),
  GoRoute(
    path: '/adminmasterproducts',
    name: 'adminmasterproducts',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        child: const AdminMasterProducts(),
      );
    },
  ),
  GoRoute(
    path: '/adminmasterservices',
    name: 'adminmasterservices',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        child: const AdminMasterServices(),
      );
    },
  ),
  GoRoute(
    path: '/admindataeditsearches',
    name: 'admindataeditsearches',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        child: const DataEditSearches(),
      );
    },
  ),
  GoRoute(
    path: '/admindataeditusernames',
    name: 'admindataeditusernames',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        child: const DataEditUsersNamePage(),
      );
    },
  ),
  GoRoute(
    path: '/admindataeditchats',
    name: 'admindataeditchats',
    pageBuilder: (context, state) {
      return buildPageWithDefaultTransition(
        context: context,
        state: state,
        child: const DataEditChats(),
      );
    },
  ),
  ...ayurvedaRoutes,
  ...coachingRoutes,
  ...counsellingRoutes,
  ...jyotishRoutes,
  ...occultRoutes,
  ...pilgrimageRoutes,
  ...therapyRoutes,
  ...vastuRoutes,
  ...yogaRoutes,
  ...peopleRoutes,
  ...devotionRoutes,
  ...retreatRoutes,
  ...placesRoutes,
  ...waysRoutes,
  ...marketRoutes,
  ...questsRoutes,
  ...supplyRoutes,
];

Future<GoRouter> buildRouterConfig() async {
  return GoRouter(
    initialLocation: '/',
    routes: staticRoutes,
    errorBuilder: (context, state) =>
        Scaffold(body: Center(child: Text('Page not found: ${state.error}'))),
  );
}

CustomTransitionPage buildPageWithDefaultTransition<T>({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
}) {
  return CustomTransitionPage<T>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      return FadeTransition(opacity: animation, child: child);
    },
  );
}
