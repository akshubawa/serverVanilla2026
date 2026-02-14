// ignore_for_file: use_build_context_synchronously, avoid_print

import 'package:dropdown_search/dropdown_search.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/admin/routes/firebase_adminroutes.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_categories_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_goods_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_home_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_markets_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_personal_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_places_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_products_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_professional_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_search_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_servicesL4_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_services_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_sourcing_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_stores_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_support_page.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_routes/widgets/add_admin_route.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_routes/widgets/add_route_users.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_routes/widgets/change_apphome.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_routes/widgets/edit_admin_subPage.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_routes/widgets/edit_route_users.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_routes/widgets/restore_admin_dialog.dart';
import 'package:servervanilla2026/presentation/pages/user/widgets/delete_dialog.dart';

class AdminRoutes extends ConsumerStatefulWidget {
  const AdminRoutes({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AdminRoutesState();
}

class _AdminRoutesState extends ConsumerState<AdminRoutes> {
  String selectedRoute = "Not Selected";
  String selectedRouteWithPosition = "Not Selected";
  String selectedSubPage = "Not Selected";
  String selectedSubRoute = "Not Selected";
  String selectedSubRoute1SubPage = "Not Selected";
  String selectedSubRoute2SubRoute = "Not Selected";
  String selectedSubRoute2SubPage = "Not Selected";
  String selectedSubRoute3SubRoute = "Not Selected";
  String selectedSubRoute3SubPage = "Not Selected";
  String selectedSubRoute4SubRoute = "Not Selected";
  String selectedSubRoute4SubPage = "Not Selected";
  String selectedSubRoute5SubRoute = "Not Selected";
  String selectedSubRoute5SubPage = "Not Selected";
  String selectedUser = "Not Selected";
  List<String> users = [];
  List<String> routes = [];
  List<String> subPages = [];
  List<String> subRoutes1 = [];
  List<String> subRoutes1SubPages = [];
  List<String> subRoutes2SubRoute = [];
  List<String> subSubRoutes2SubPages = [];
  List<String> subRoutes3SubRoute = [];
  List<String> subSubRoutes3SubPages = [];
  List<String> subRoutes4SubRoute = [];
  List<String> subSubRoutes4SubPages = [];
  List<String> subRoutes5SubRoute = [];
  List<String> subSubRoutes5SubPages = [];
  bool isRestoreRoute = false;
  bool isRestoreSubPage = false;
  bool isRestoreSubRoute1 = false;
  bool isRestoreSubRoute1SubPage = false;
  bool isRestoreSubRoute2SubRoute = false;
  bool isRestoreSubRoute2SubPage = false;
  bool isRestoreSubRoute3 = false;
  bool isRestoreSubRouteSubPage3 = false;
  bool isRestoreSubRoute4 = false;
  bool isRestoreSubRouteSubPage4 = false;
  bool isRestoreSubRoute5 = false;
  bool isRestoreSubRouteSubPage5 = false;
  bool isAdmin = false;

  void getAllRoutesInstances() async {
    routes = await FirebaseAdminRoutes.getRouteIds();
    users = await FirebaseAdminRoutes.fetchRouteUsersWithPosition("appHome");
    print(routes);
    setState(() {});
  }

  @override
  void initState() {
    checkAdmin();
    getAllRoutesInstances();
    super.initState();
  }

  Future<void> checkAdmin() async {
    bool isAdminNew = await ref.read(
      checkAdminUserProvider(
        userId: FirebaseAuth.instance.currentUser!.uid,
      ).future,
    );

    await ref.read(setIsAdminProvider(isAdmin: isAdminNew).future);
    isAdmin = await ref.read(getIsAdminProvider);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    if (!isAdmin) {
      return const Scaffold(
        body: Center(child: Text("You don't have access to this page")),
      );
    } else {
      return Scaffold(
        appBar: AppBar(
          title: const Text("Admin Routes Management"),
          backgroundColor: ColorManager.primaryColor,
        ),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SizedBox(
            width: screenWidth,
            height: screenHeight,
            child: SingleChildScrollView(
              primary: true,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildDropdown(
                    label: "Select Route",
                    items: routes,
                    selectedItem: selectedRouteWithPosition,
                    onChanged: (String? newValue) async {
                      selectedSubPage = "Not Selected";
                      selectedSubRoute = "Not Selected";
                      selectedSubRoute1SubPage = "Not Selected";
                      selectedSubRoute2SubRoute = "Not Selected";
                      selectedSubRoute2SubPage = "Not Selected";
                      selectedUser = "Not Selected";
                      // users.clear();
                      subPages.clear();
                      subRoutes1.clear();
                      subRoutes1SubPages.clear();
                      subRoutes2SubRoute.clear();
                      subSubRoutes2SubPages.clear();

                      if (newValue != null) {
                        subPages = await FirebaseAdminRoutes.getRouteSubPage(
                          selectedRoute: newValue.split(':')[0],
                        );
                        subRoutes1 =
                            await FirebaseAdminRoutes.getRouteSubRoutes(
                              selectedRoute: newValue.split(':')[0],
                            );
                        isRestoreRoute =
                            await FirebaseAdminRoutes.checkForRestoreRoute(
                              pageName: newValue.split(':')[0],
                            );

                        print(users);
                        setState(() {
                          selectedRoute = newValue.split(':')[0];
                          selectedRouteWithPosition = newValue;
                        });

                        print("Selected Route $selectedRoute");
                      }
                    },
                  ),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildActionButton(
                        text: "Change appHome",
                        onPressed: () async {
                          String homePageId =
                              await FirebaseAdminRoutes.fetchHomePageID();
                          if (selectedRoute == "Not Selected") {
                            CustomToast.failureToast(
                              context,
                              "Not route is selected",
                              "Select a route",
                            );
                          } else {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return ChangeHomeDialog(
                                  currentAppHome: homePageId,
                                  newAppHome: selectedRoute,
                                  fetch: () async {
                                    routes =
                                        await FirebaseAdminRoutes.getRouteIds();
                                    subPages =
                                        await FirebaseAdminRoutes.getRouteSubPage(
                                          selectedRoute: selectedRoute,
                                        );
                                    subRoutes1 =
                                        await FirebaseAdminRoutes.getRouteSubRoutes(
                                          selectedRoute: selectedRoute,
                                        );
                                  },
                                );
                              },
                            );
                          }
                        },
                      ),
                      const SizedBox(width: 10),
                      _buildActionButton(
                        text: "Add Route",
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AddAdminRouteDialog(
                                isUrl: true,
                                fetch:
                                    (
                                      pageName,
                                      pageId,
                                      buttoText,
                                      appPageId,
                                      asd,
                                    ) async {
                                      await FirebaseAdminRoutes.addRoutePage(
                                        pageName: pageName,
                                        buttonText: buttoText,
                                        url: "/$pageName",
                                      );
                                      routes =
                                          await FirebaseAdminRoutes.getRouteIds();
                                      subPages =
                                          await FirebaseAdminRoutes.getRouteSubPage(
                                            selectedRoute: selectedRoute,
                                          );
                                      subRoutes1 =
                                          await FirebaseAdminRoutes.getRouteSubRoutes(
                                            selectedRoute: selectedRoute,
                                          );
                                      setState(() {});
                                    },
                              );
                            },
                          );
                        },
                      ),
                      const SizedBox(width: 10),
                      if (selectedRoute != "Not Selected")
                        isRestoreRoute
                            ? _buildActionButton(
                                text: "Restore Route",
                                isDelete: true,
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return RestoreAdminRouteDialog(
                                        fetch: ({required position}) async {
                                          if (selectedRoute != "Not Selected") {
                                            await FirebaseAdminRoutes.restoreRoutePosition(
                                              pageName: selectedRoute,
                                              newPosition: position,
                                            );

                                            routes =
                                                await FirebaseAdminRoutes.getRouteIds();
                                            subPages =
                                                await FirebaseAdminRoutes.getRouteSubPage(
                                                  selectedRoute: selectedRoute,
                                                );
                                            subRoutes1 =
                                                await FirebaseAdminRoutes.getRouteSubRoutes(
                                                  selectedRoute: selectedRoute,
                                                );
                                            selectedRoute = "Not Selected";
                                            selectedRouteWithPosition =
                                                "Not Selected";
                                          } else {
                                            CustomToast.failureToast(
                                              context,
                                              "Select a route to delete",
                                              "",
                                            );
                                          }

                                          setState(() {});
                                        },
                                      );
                                    },
                                  );
                                },
                              )
                            : _buildActionButton(
                                text: "Delete Route",
                                isDelete: true,
                                onPressed: () {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return DeleteDialog(
                                        onPressDontShow: () async {
                                          if (selectedRoute != "Not Selected") {
                                            await FirebaseAdminRoutes.deleteDrawerRoutePage(
                                              pageName: selectedRoute,
                                            );
                                            routes =
                                                await FirebaseAdminRoutes.getRouteIds();
                                            subPages =
                                                await FirebaseAdminRoutes.getRouteSubPage(
                                                  selectedRoute: selectedRoute,
                                                );
                                            subRoutes1 =
                                                await FirebaseAdminRoutes.getRouteSubRoutes(
                                                  selectedRoute: selectedRoute,
                                                );
                                            selectedRoute = "Not Selected";
                                            selectedRouteWithPosition =
                                                "Not Selected";
                                            Navigator.of(context).pop();
                                          } else {
                                            CustomToast.failureToast(
                                              context,
                                              "Select a route to delete",
                                              "",
                                            );
                                          }
                                        },
                                        onPressDelete: () async {
                                          if (selectedRoute != "Not Selected") {
                                            await FirebaseAdminRoutes.deleteRoutePage(
                                              pageName: selectedRoute,
                                            );
                                            routes =
                                                await FirebaseAdminRoutes.getRouteIds();
                                            subPages =
                                                await FirebaseAdminRoutes.getRouteSubPage(
                                                  selectedRoute: selectedRoute,
                                                );
                                            subRoutes1 =
                                                await FirebaseAdminRoutes.getRouteSubRoutes(
                                                  selectedRoute: selectedRoute,
                                                );
                                            selectedRoute = "Not Selected";
                                            selectedRouteWithPosition =
                                                "Not Selected";
                                            Navigator.of(context).pop();
                                          } else {
                                            CustomToast.failureToast(
                                              context,
                                              "Select a route to delete",
                                              "",
                                            );
                                          }
                                          // Navigator.of(context).pop();
                                          setState(() {});
                                        },
                                      );
                                    },
                                  );
                                },
                              ),
                    ],
                  ),

                  const SizedBox(height: 20), // Vertical spacing
                  // if (selectedRoute != "Not Selected")
                  _buildDropdown(
                    label: "Users",
                    items: users,
                    selectedItem: selectedUser,
                    onChanged: (String? newValue) async {
                      if (newValue != null) {
                        setState(() {
                          selectedUser = newValue;
                        });
                      }
                    },
                  ),

                  SizedBox(height: 10),
                  // if (selectedRoute != "Not Selected")
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(width: 10),
                      _buildActionButton(
                        text: "Add User",
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AddRouteUsersDialog(
                                selectedRoute: "appHome",
                                fetch: () async {
                                  users =
                                      await FirebaseAdminRoutes.fetchRouteUsersWithPosition(
                                        "appHome",
                                      );
                                  setState(() {});
                                },
                              );
                            },
                          );
                        },
                      ),
                      const SizedBox(width: 10),
                      if (selectedUser != "Not Selected")
                        _buildActionButton(
                          text: "Edit Users",
                          onPressed: () async {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return EditRouteUsersDialog(
                                  onEdit:
                                      (
                                        selectedUserDataUserName,
                                        selectedUserDataId,
                                        position,
                                      ) async {
                                        String userDataId =
                                            await FirebaseAdminRoutes.getUserDataIdByUserName(
                                              "appHome",
                                              selectedUser.split(':')[0],
                                            );
                                        await FirebaseAdminRoutes.editUserWithPosition(
                                          routeId: "appHome",
                                          previousUserDataId: userDataId,
                                          newPosition: position,
                                          userDataId: selectedUserDataId,
                                          userName: selectedUserDataUserName,
                                        );
                                        users =
                                            await FirebaseAdminRoutes.fetchRouteUsersWithPosition(
                                              "appHome",
                                            );
                                        selectedUser = "Not Selected";
                                        setState(() {});
                                      },
                                  previousPosition: int.parse(
                                    selectedUser.split(':')[1],
                                  ),
                                  previousUser: selectedUser.split(':')[0],
                                );
                              },
                            );
                          },
                        ),
                      SizedBox(width: 10),
                      _buildActionButton(
                        text: "Delete User",
                        isDelete: true,
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return DeleteDialog(
                                onPressDelete: () async {
                                  String userDataId =
                                      await FirebaseAdminRoutes.getUserDataIdByUserName(
                                        "appHome",
                                        selectedUser.split(':')[0],
                                      );

                                  print(
                                    "This is delete userdataId $userDataId",
                                  );
                                  await FirebaseAdminRoutes.deleteUserAndReorder(
                                    routeId: "appHome",
                                    userDataId: userDataId,
                                  );

                                  selectedUser = "Not Selected";

                                  users =
                                      await FirebaseAdminRoutes.fetchRouteUsersWithPosition(
                                        selectedRoute,
                                      );

                                  Navigator.of(context).pop();
                                  // Navigator.of(context).pop();
                                  setState(() {});
                                },
                              );
                            },
                          );
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 20), // Vertical spacing

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      if (selectedRoute != "Not Selected" &&
                          selectedSubRoute == "Not Selected")
                        Column(
                          children: [
                            _buildDropdown(
                              label: "Select SubPage",
                              items: subPages,
                              selectedItem: selectedSubPage,
                              onChanged: (String? newValue) async {
                                if (newValue != null) {
                                  isRestoreSubPage =
                                      await FirebaseAdminRoutes.checkForRestoreSubPages(
                                        pageName: selectedRoute,
                                        subPageName: newValue,
                                      );
                                  setState(() {
                                    selectedSubPage = newValue;
                                  });
                                }
                              },
                            ),
                            const SizedBox(height: 10),
                            Row(
                              children: [
                                _buildActionButton(
                                  text: "Add SubPage",
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return AddAdminRouteDialog(
                                          isSubPage: true,
                                          fetch:
                                              (
                                                pageName,
                                                pageId,
                                                buttoText,
                                                isEnglish,
                                                isHindi,
                                              ) async {
                                                await FirebaseAdminRoutes.addSubPage(
                                                  isUpdate: true,
                                                  pageName: selectedRoute,
                                                  subPageName: pageName,
                                                  pageId: pageId,
                                                );

                                                await createDefaultPage(
                                                  pageId: pageId,
                                                  pageName: pageName,
                                                  isEnglish: isEnglish,
                                                  isHindi: isHindi,
                                                );

                                                subPages =
                                                    await FirebaseAdminRoutes.getRouteSubPage(
                                                      selectedRoute:
                                                          selectedRoute,
                                                    );

                                                setState(() {});
                                              },
                                        );
                                      },
                                    );
                                  },
                                ),
                                const SizedBox(width: 10),
                                if (selectedSubPage != "Not Selected")
                                  _buildActionButton(
                                    text: "Edit SubPage",
                                    onPressed: () async {
                                      String fetchedPageId =
                                          await FirebaseAdminRoutes.getSubPageId(
                                            selectedRoute: selectedRoute,
                                            selectedSubPage: selectedSubPage,
                                          );

                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return EditAdminSubPageDialog(
                                            pageId: fetchedPageId,
                                            pageName: selectedSubPage,
                                            fetch:
                                                (
                                                  pageName,
                                                  pageId,
                                                  isEnglish,
                                                  isHindi,
                                                ) async {
                                                  await FirebaseAdminRoutes.addSubPage(
                                                    isUpdate: false,
                                                    pageName: selectedRoute,
                                                    subPageName: pageName,
                                                    pageId: pageId,
                                                  );

                                                  subPages =
                                                      await FirebaseAdminRoutes.getRouteSubPage(
                                                        selectedRoute:
                                                            selectedRoute,
                                                      );
                                                  setState(() {});
                                                },
                                            isSubPage: true,
                                          );
                                        },
                                      );
                                    },
                                  ),
                                const SizedBox(width: 10),
                                if (selectedSubPage != "Not Selected")
                                  isRestoreSubPage
                                      ? _buildActionButton(
                                          text: "Restore SubPage",
                                          isDelete: true,
                                          onPressed: () {
                                            showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return RestoreAdminRouteDialog(
                                                  fetch: ({required position}) async {
                                                    if (selectedSubPage !=
                                                        "Not Selected") {
                                                      await FirebaseAdminRoutes.restoreSubPagePosition(
                                                        pageName: selectedRoute,
                                                        instanceName:
                                                            selectedSubPage,
                                                        newPosition: position,
                                                      );

                                                      subPages =
                                                          await FirebaseAdminRoutes.getRouteSubPage(
                                                            selectedRoute:
                                                                selectedRoute,
                                                          );
                                                      selectedSubPage =
                                                          "Not Selected";
                                                    } else {
                                                      CustomToast.failureToast(
                                                        context,
                                                        "Select a subpage to delete",
                                                        "",
                                                      );
                                                    }
                                                    setState(() {});
                                                  },
                                                );
                                              },
                                            );
                                          },
                                        )
                                      : _buildActionButton(
                                          text: "Delete SubPage",
                                          isDelete: true,
                                          onPressed: () {
                                            showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return DeleteDialog(
                                                  onPressDelete: () async {
                                                    if (selectedSubPage !=
                                                        "Not Selected") {
                                                      await FirebaseAdminRoutes.deleteSubPage(
                                                        pageName: selectedRoute,
                                                        instanceName:
                                                            selectedSubPage,
                                                      );

                                                      subPages =
                                                          await FirebaseAdminRoutes.getRouteSubPage(
                                                            selectedRoute:
                                                                selectedRoute,
                                                          );
                                                      selectedSubPage =
                                                          "Not Selected";
                                                      Navigator.of(
                                                        context,
                                                      ).pop();
                                                    } else {
                                                      CustomToast.failureToast(
                                                        context,
                                                        "Select a subpage to delete",
                                                        "",
                                                      );
                                                    }
                                                    setState(() {});
                                                  },
                                                );
                                              },
                                            );
                                          },
                                        ),
                              ],
                            ),
                          ],
                        ),
                      Column(
                        children: [
                          if (selectedRoute != "Not Selected")
                            Row(
                              children: [
                                Column(
                                  children: [
                                    _buildDropdown(
                                      label: "Select SubRoute",
                                      items: subRoutes1,
                                      selectedItem: selectedSubRoute,
                                      onChanged: (String? newValue) async {
                                        selectedSubRoute1SubPage =
                                            "Not Selected";
                                        selectedSubRoute2SubRoute =
                                            "Not Selected";
                                        selectedSubRoute2SubPage =
                                            "Not Selected";
                                        subRoutes1SubPages.clear();
                                        selectedSubRoute2SubPage =
                                            "Not Selected";

                                        if (newValue != null) {
                                          setState(() {
                                            selectedSubRoute = newValue;
                                          });
                                          subRoutes1SubPages =
                                              await FirebaseAdminRoutes.getSubRoutePagesDocumentIds(
                                                routeName: selectedRoute,
                                                subRouteName: selectedSubRoute,
                                              );
                                          subRoutes2SubRoute =
                                              await FirebaseAdminRoutes.getSubSubRouteDocumentIds(
                                                routeName: selectedRoute,
                                                subRouteName: selectedSubRoute,
                                              );
                                          isRestoreSubRoute1 =
                                              await FirebaseAdminRoutes.checkForRestoreSubRoute(
                                                pageName: selectedRoute,
                                                subRoute: selectedSubRoute,
                                              );
                                          setState(() {});
                                        }
                                      },
                                    ),
                                    const SizedBox(height: 10),
                                    _buildActionButton(
                                      text: "Add SubRoute",
                                      onPressed: () {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AddAdminRouteDialog(
                                              isUrl: true,
                                              fetch:
                                                  (
                                                    pageName,
                                                    pageId,
                                                    buttoText,
                                                    appPageId,
                                                    asd,
                                                  ) async {
                                                    await FirebaseAdminRoutes.addSubRoute(
                                                      pageName: selectedRoute,
                                                      subRouteName: pageName,
                                                      url:
                                                          selectedRoute ==
                                                              "appHome"
                                                          ? "/india/${pageName.toLowerCase()}"
                                                          : "/$selectedRoute/${pageName.toLowerCase()}",
                                                      buttonText: buttoText,
                                                    );

                                                    if (selectedRoute ==
                                                        "appHome") {
                                                      await FirebaseAdminRoutes.addSubRoutePage(
                                                        isUpdate: true,
                                                        routeName:
                                                            selectedRoute,
                                                        subRouteName: pageName,
                                                        subPageId: "Services",
                                                        pageData: {
                                                          'pageID':
                                                              "Services_${pageName.replaceFirst(pageName[0], pageName[0].toUpperCase())}",
                                                        },
                                                      );

                                                      await FirebaseServicesPage.createDefaultPage(
                                                        newPageName:
                                                            "Services_${pageName.replaceFirst(pageName[0], pageName[0].toUpperCase())}",
                                                      );
                                                      await FirebaseServicesPage.createHindiDefaultPage(
                                                        newPageName:
                                                            "Services_${pageName.replaceFirst(pageName[0], pageName[0].toUpperCase())}",
                                                      );

                                                      // Markets
                                                      await FirebaseAdminRoutes.addSubRoutePage(
                                                        isUpdate: true,
                                                        routeName:
                                                            selectedRoute,
                                                        subRouteName: pageName,
                                                        subPageId: "Markets",
                                                        pageData: {
                                                          'pageID':
                                                              "Markets_${pageName.replaceFirst(pageName[0], pageName[0].toUpperCase())}",
                                                        },
                                                      );

                                                      await FirebaseMarketsPage.createDefaultPage(
                                                        newPageName:
                                                            "Markets_${pageName.replaceFirst(pageName[0], pageName[0].toUpperCase())}",
                                                      );
                                                      await FirebaseMarketsPage.createHindiDefaultPage(
                                                        newPageName:
                                                            "Markets_${pageName.replaceFirst(pageName[0], pageName[0].toUpperCase())}",
                                                      );
                                                    }

                                                    // Services

                                                    subRoutes1 =
                                                        await FirebaseAdminRoutes.getRouteSubRoutes(
                                                          selectedRoute:
                                                              selectedRoute,
                                                        );
                                                    print(
                                                      "This is subRoutes1 $subRoutes1",
                                                    );
                                                    setState(() {});
                                                  },
                                            );
                                          },
                                        );
                                      },
                                    ),
                                    const SizedBox(height: 10),
                                    if (selectedSubRoute != "Not Selected")
                                      isRestoreSubRoute1
                                          ? _buildActionButton(
                                              text: "Restore SubRoute",
                                              isDelete: true,
                                              onPressed: () {
                                                showDialog(
                                                  context: context,
                                                  builder: (BuildContext context) {
                                                    return RestoreAdminRouteDialog(
                                                      fetch: ({required position}) async {
                                                        if (selectedSubRoute !=
                                                            "Not Selected") {
                                                          await FirebaseAdminRoutes.restoreSubRoutePosition(
                                                            pageName:
                                                                selectedRoute,
                                                            subRouteName:
                                                                selectedSubRoute,
                                                            newPosition:
                                                                position,
                                                          );

                                                          subRoutes1 =
                                                              await FirebaseAdminRoutes.getRouteSubRoutes(
                                                                selectedRoute:
                                                                    selectedRoute,
                                                              );
                                                          selectedSubRoute =
                                                              "Not Selected";
                                                        } else {
                                                          CustomToast.failureToast(
                                                            context,
                                                            "Select a subpage to delete",
                                                            "",
                                                          );
                                                        }
                                                        setState(() {});
                                                      },
                                                    );
                                                  },
                                                );
                                              },
                                            )
                                          : _buildActionButton(
                                              text: "Delete SubRoute",
                                              isDelete: true,
                                              onPressed: () {
                                                showDialog(
                                                  context: context,
                                                  builder: (BuildContext context) {
                                                    return DeleteDialog(
                                                      onPressDontShow: () async {
                                                        if (selectedSubRoute !=
                                                            "Not Selected") {
                                                          await FirebaseAdminRoutes.deleteDrawerSubRoute(
                                                            pageName:
                                                                selectedRoute,
                                                            subRouteName:
                                                                selectedSubRoute,
                                                          );

                                                          subRoutes1 =
                                                              await FirebaseAdminRoutes.getRouteSubRoutes(
                                                                selectedRoute:
                                                                    selectedRoute,
                                                              );
                                                          selectedSubRoute =
                                                              "Not Selected";
                                                          Navigator.of(
                                                            context,
                                                          ).pop();
                                                        } else {
                                                          CustomToast.failureToast(
                                                            context,
                                                            "Select a subpage to delete",
                                                            "",
                                                          );
                                                        }
                                                      },
                                                      onPressDelete: () async {
                                                        if (selectedSubRoute !=
                                                            "Not Selected") {
                                                          await FirebaseAdminRoutes.deleteSubRoute(
                                                            pageName:
                                                                selectedRoute,
                                                            subRouteName:
                                                                selectedSubRoute,
                                                          );

                                                          subRoutes1 =
                                                              await FirebaseAdminRoutes.getRouteSubRoutes(
                                                                selectedRoute:
                                                                    selectedRoute,
                                                              );
                                                          selectedSubRoute =
                                                              "Not Selected";
                                                          Navigator.of(
                                                            context,
                                                          ).pop();
                                                        } else {
                                                          CustomToast.failureToast(
                                                            context,
                                                            "Select a subpage to delete",
                                                            "",
                                                          );
                                                        }
                                                        setState(() {});
                                                      },
                                                    );
                                                  },
                                                );
                                              },
                                            ),
                                  ],
                                ),
                                const SizedBox(width: 10),
                                if (selectedSubRoute != "Not Selected")
                                  Column(
                                    children: [
                                      _buildDropdown(
                                        label: "Select SubRouteSubPage",
                                        items: subRoutes1SubPages,
                                        selectedItem: selectedSubRoute1SubPage,
                                        onChanged: (String? newValue) async {
                                          if (newValue != null) {
                                            isRestoreSubRoute1SubPage =
                                                await FirebaseAdminRoutes.checkForRestoreSubRoutePage(
                                                  routeName: selectedRoute,
                                                  subRouteName:
                                                      selectedSubRoute,
                                                  subPageId: newValue,
                                                );
                                            setState(() {
                                              selectedSubRoute1SubPage =
                                                  newValue;
                                            });
                                          }
                                        },
                                      ),
                                      const SizedBox(height: 10),
                                      _buildActionButton(
                                        text: "Add SubRoute SubPage",
                                        onPressed: () {
                                          showDialog(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return AddAdminRouteDialog(
                                                isSubPage: true,
                                                fetch:
                                                    (
                                                      pageName,
                                                      pageId,
                                                      buttoText,
                                                      isEnglish,
                                                      isHindi,
                                                    ) async {
                                                      await FirebaseAdminRoutes.addSubRoutePage(
                                                        isUpdate: true,
                                                        routeName:
                                                            selectedRoute,
                                                        subRouteName:
                                                            selectedSubRoute,
                                                        subPageId: pageName,
                                                        pageData: {
                                                          'pageID': pageId,
                                                        },
                                                      );

                                                      await createDefaultPage(
                                                        pageId: pageId,
                                                        pageName: pageName,
                                                        isEnglish: isEnglish,
                                                        isHindi: isHindi,
                                                      );

                                                      subRoutes1SubPages =
                                                          await FirebaseAdminRoutes.getSubRoutePagesDocumentIds(
                                                            routeName:
                                                                selectedRoute,
                                                            subRouteName:
                                                                selectedSubRoute,
                                                          );
                                                      setState(() {});
                                                    },
                                              );
                                            },
                                          );
                                        },
                                      ),
                                      const SizedBox(height: 10),
                                      if (selectedSubRoute1SubPage !=
                                          "Not Selected")
                                        _buildActionButton(
                                          text: "Edit SubRoute SubPage",
                                          onPressed: () async {
                                            String fetchedPageId =
                                                await FirebaseAdminRoutes.getSubRoutePageId(
                                                  routeName: selectedRoute,
                                                  subRouteName:
                                                      selectedSubRoute,
                                                  subPageId:
                                                      selectedSubRoute1SubPage,
                                                );

                                            showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return EditAdminSubPageDialog(
                                                  isSubPage: true,
                                                  pageId: fetchedPageId,
                                                  pageName:
                                                      selectedSubRoute1SubPage,
                                                  fetch:
                                                      (
                                                        pageName,
                                                        pageId,
                                                        isEnglish,
                                                        isHindi,
                                                      ) async {
                                                        await FirebaseAdminRoutes.addSubRoutePage(
                                                          isUpdate: false,
                                                          routeName:
                                                              selectedRoute,
                                                          subRouteName:
                                                              selectedSubRoute,
                                                          subPageId: pageName,
                                                          pageData: {
                                                            'pageID': pageId,
                                                          },
                                                        );

                                                        await createDefaultPage(
                                                          pageId: pageId,
                                                          pageName: pageName,
                                                          isEnglish: isEnglish,
                                                          isHindi: isHindi,
                                                        );
                                                        print(
                                                          "before places $pageName $isEnglish $isHindi",
                                                        );
                                                        if (pageName ==
                                                            "Places") {
                                                          print(
                                                            "in places $pageName",
                                                          );
                                                          if (isEnglish) {
                                                            print(
                                                              "before English",
                                                            );
                                                            await FirebasePlacesPage.createDefaultPage(
                                                              newPageName:
                                                                  pageId,
                                                            );
                                                            print(
                                                              "places English",
                                                            );
                                                          }
                                                          if (isHindi) {
                                                            print(
                                                              "before hindi",
                                                            );
                                                            await FirebasePlacesPage.createHindiDefaultPage(
                                                              newPageName:
                                                                  pageId,
                                                            );
                                                            print(
                                                              "places Hindi",
                                                            );
                                                          }
                                                        }
                                                        if (pageName ==
                                                            "Categories") {
                                                          if (isEnglish) {
                                                            await FirebaseCategoriesPage.createDefaultPage(
                                                              newPageName:
                                                                  pageId,
                                                            );
                                                          }
                                                          if (isHindi) {
                                                            await FirebaseCategoriesPage.createHindiDefaultPage(
                                                              newPageName:
                                                                  pageId,
                                                            );
                                                          }
                                                        }

                                                        if (pageName ==
                                                            "Products") {
                                                          if (isEnglish) {
                                                            await FirebaseProductsPage.createDefaultPage(
                                                              newPageName:
                                                                  pageId,
                                                            );
                                                          }
                                                          if (isHindi) {
                                                            await FirebaseProductsPage.createHindiDefaultPage(
                                                              newPageName:
                                                                  pageId,
                                                            );
                                                          }
                                                        }

                                                        if (pageName ==
                                                            "Markets") {
                                                          if (isEnglish) {
                                                            await FirebaseMarketsPage.createDefaultPage(
                                                              newPageName:
                                                                  pageId,
                                                            );
                                                          }

                                                          if (isHindi) {
                                                            await FirebaseMarketsPage.createHindiDefaultPage(
                                                              newPageName:
                                                                  pageId,
                                                            );
                                                          }
                                                        }

                                                        subRoutes1SubPages =
                                                            await FirebaseAdminRoutes.getSubRoutePagesDocumentIds(
                                                              routeName:
                                                                  selectedRoute,
                                                              subRouteName:
                                                                  selectedSubRoute,
                                                            );
                                                        setState(() {});
                                                      },
                                                );
                                              },
                                            );
                                          },
                                        ),
                                      const SizedBox(height: 10),
                                      if (selectedSubRoute1SubPage !=
                                          "Not Selected")
                                        isRestoreSubRoute1SubPage
                                            ? _buildActionButton(
                                                text:
                                                    "Restore SubRoute SubPage",
                                                isDelete: true,
                                                onPressed: () {
                                                  showDialog(
                                                    context: context,
                                                    builder: (BuildContext context) {
                                                      return RestoreAdminRouteDialog(
                                                        fetch: ({required position}) async {
                                                          if (selectedSubRoute1SubPage !=
                                                              "Not Selected") {
                                                            await FirebaseAdminRoutes.restoreSubRouteSubPagePosition(
                                                              routeName:
                                                                  selectedRoute,
                                                              subRouteName:
                                                                  selectedSubRoute,
                                                              subPageId:
                                                                  selectedSubRoute1SubPage,
                                                              newPosition:
                                                                  position,
                                                            );

                                                            subRoutes1SubPages =
                                                                await FirebaseAdminRoutes.getSubRoutePagesDocumentIds(
                                                                  routeName:
                                                                      selectedRoute,
                                                                  subRouteName:
                                                                      selectedSubRoute,
                                                                );
                                                            selectedSubRoute1SubPage =
                                                                "Not Selected";
                                                          } else {
                                                            CustomToast.failureToast(
                                                              context,
                                                              "Select a subpage to delete",
                                                              "",
                                                            );
                                                          }
                                                          setState(() {});
                                                        },
                                                      );
                                                    },
                                                  );
                                                },
                                              )
                                            : _buildActionButton(
                                                text: "Delete SubRoute SubPage",
                                                isDelete: true,
                                                onPressed: () {
                                                  showDialog(
                                                    context: context,
                                                    builder: (BuildContext context) {
                                                      return DeleteDialog(
                                                        onPressDelete: () async {
                                                          if (selectedSubRoute1SubPage !=
                                                              "Not Selected") {
                                                            await FirebaseAdminRoutes.deleteSpecificSubRoutePage(
                                                              routeName:
                                                                  selectedRoute,
                                                              subRouteName:
                                                                  selectedSubRoute,
                                                              subPageId:
                                                                  selectedSubRoute1SubPage,
                                                            );

                                                            subRoutes1SubPages =
                                                                await FirebaseAdminRoutes.getSubRoutePagesDocumentIds(
                                                                  routeName:
                                                                      selectedRoute,
                                                                  subRouteName:
                                                                      selectedSubRoute,
                                                                );
                                                            selectedSubRoute1SubPage =
                                                                "Not Selected";
                                                            Navigator.of(
                                                              context,
                                                            ).pop();
                                                            setState(() {});
                                                          } else {
                                                            CustomToast.failureToast(
                                                              context,
                                                              "Select a subpage to delete",
                                                              "",
                                                            );
                                                          }
                                                          setState(() {});
                                                        },
                                                      );
                                                    },
                                                  );
                                                },
                                              ),
                                    ],
                                  ),
                              ],
                            ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              const SizedBox(width: 20),
                              if (selectedSubRoute != "Not Selected")
                                Column(
                                  children: [
                                    _buildDropdown(
                                      label: "Select SubSubRoute",
                                      items: subRoutes2SubRoute,
                                      selectedItem: selectedSubRoute2SubRoute,
                                      onChanged: (String? newValue) async {
                                        if (newValue != null) {
                                          selectedSubRoute3SubRoute =
                                              "Not Selected";
                                          selectedSubRoute3SubPage =
                                              "Not Selected";
                                          subSubRoutes2SubPages.clear();
                                          selectedSubRoute2SubPage =
                                              "Not Selected";
                                          subSubRoutes2SubPages =
                                              await FirebaseAdminRoutes.getSubSubRouteSubPage(
                                                selectedSubSubRoute: newValue,
                                                selectedRoute: selectedRoute,
                                                selectedSubRoute:
                                                    selectedSubRoute,
                                              );

                                          subRoutes3SubRoute =
                                              await FirebaseAdminRoutes.getSubRoute3DocumentIds(
                                                routeName: selectedRoute,
                                                subRouteName: selectedSubRoute,
                                                subRouteName2: newValue,
                                              );

                                          isRestoreSubRoute2SubRoute =
                                              await FirebaseAdminRoutes.checkForRestoreSubSubRoute(
                                                routeName: selectedRoute,
                                                subRouteId: newValue,
                                                subRouteName: selectedSubRoute,
                                              );
                                          setState(() {
                                            selectedSubRoute2SubRoute =
                                                newValue;
                                          });
                                        }
                                      },
                                    ),
                                    const SizedBox(height: 10),
                                    _buildActionButton(
                                      text: "Add SubSubRoute",
                                      onPressed: () {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AddAdminRouteDialog(
                                              isUrl: true,
                                              fetch:
                                                  (
                                                    pageName,
                                                    pageId,
                                                    buttoText,
                                                    appPageId,
                                                    asda,
                                                  ) async {
                                                    String? subUrl =
                                                        await FirebaseAdminRoutes.fetchSubRouteUrlField(
                                                          route0: selectedRoute,
                                                          route1:
                                                              selectedSubRoute,
                                                        );

                                                    await FirebaseAdminRoutes.addSubSubRoute(
                                                      subSubRouteName: pageName,
                                                      pageName: selectedRoute,
                                                      subRouteName:
                                                          selectedSubRoute,
                                                      url:
                                                          "$subUrl/${pageName.toLowerCase()}",
                                                      buttonText: buttoText,
                                                    );

                                                    await FirebaseAdminRoutes.addSubSubPage(
                                                      isUpdate: true,
                                                      pageName: selectedRoute,
                                                      selectedSubRoute:
                                                          selectedSubRoute,
                                                      selectedSubSubRoute:
                                                          pageName,
                                                      subPageName: "Services",
                                                      pageId:
                                                          "Services_${capitalizeFirstLetter(selectedSubRoute)}_${capitalizeFirstLetter(pageName)}",
                                                    );
                                                    await FirebaseServicesPage.createDefaultPage(
                                                      newPageName:
                                                          "Services_${capitalizeFirstLetter(selectedSubRoute)}_${capitalizeFirstLetter(pageName)}",
                                                    );
                                                    await FirebaseServicesPage.createHindiDefaultPage(
                                                      newPageName:
                                                          "Services_${capitalizeFirstLetter(selectedSubRoute)}_${capitalizeFirstLetter(pageName)}",
                                                    );

                                                    await FirebaseAdminRoutes.addSubSubPage(
                                                      isUpdate: true,
                                                      pageName: selectedRoute,
                                                      selectedSubRoute:
                                                          selectedSubRoute,
                                                      selectedSubSubRoute:
                                                          pageName,
                                                      subPageName: "Markets",
                                                      pageId:
                                                          "Markets_${capitalizeFirstLetter(selectedSubRoute)}_${capitalizeFirstLetter(pageName)}",
                                                    );
                                                    await FirebaseMarketsPage.createDefaultPage(
                                                      newPageName:
                                                          "Markets_${capitalizeFirstLetter(selectedSubRoute)}_${capitalizeFirstLetter(pageName)}",
                                                    );
                                                    await FirebaseMarketsPage.createHindiDefaultPage(
                                                      newPageName:
                                                          "Markets_${capitalizeFirstLetter(selectedSubRoute)}_${capitalizeFirstLetter(pageName)}",
                                                    );

                                                    subRoutes2SubRoute =
                                                        await FirebaseAdminRoutes.getSubSubRouteDocumentIds(
                                                          routeName:
                                                              selectedRoute,
                                                          subRouteName:
                                                              selectedSubRoute,
                                                        );

                                                    setState(() {});
                                                  },
                                            );
                                          },
                                        );
                                      },
                                    ),
                                    const SizedBox(height: 10),
                                    if (selectedSubRoute2SubRoute !=
                                        "Not Selected")
                                      isRestoreSubRoute2SubRoute
                                          ? _buildActionButton(
                                              text: "Restore SubSubRoute",
                                              isDelete: true,
                                              onPressed: () {
                                                showDialog(
                                                  context: context,
                                                  builder: (BuildContext context) {
                                                    return RestoreAdminRouteDialog(
                                                      fetch: ({required int position}) async {
                                                        if (selectedSubRoute2SubRoute !=
                                                            "Not Selected") {
                                                          await FirebaseAdminRoutes.deleteSpecificSubSubRoute(
                                                            routeName:
                                                                selectedRoute,
                                                            subRouteName:
                                                                selectedSubRoute,
                                                            subRouteId:
                                                                selectedSubRoute2SubRoute,
                                                          );

                                                          await FirebaseAdminRoutes.restoreSubSubRoutePosition(
                                                            routeName:
                                                                selectedRoute,
                                                            subRouteName:
                                                                selectedSubRoute,
                                                            subRouteId:
                                                                selectedSubRoute2SubRoute,
                                                            newPosition:
                                                                position,
                                                          );
                                                          subRoutes2SubRoute =
                                                              await FirebaseAdminRoutes.getSubSubRouteDocumentIds(
                                                                routeName:
                                                                    selectedRoute,
                                                                subRouteName:
                                                                    selectedSubRoute,
                                                              );
                                                          selectedSubRoute2SubRoute =
                                                              "Not Selected";
                                                        } else {
                                                          CustomToast.failureToast(
                                                            context,
                                                            "Select a subroute to delete",
                                                            "",
                                                          );
                                                        }
                                                        setState(() {});
                                                      },
                                                    );
                                                  },
                                                );
                                              },
                                            )
                                          : _buildActionButton(
                                              text: "Delete SubSubRoute",
                                              isDelete: true,
                                              onPressed: () {
                                                showDialog(
                                                  context: context,
                                                  builder: (BuildContext context) {
                                                    return DeleteDialog(
                                                      onPressDontShow: () async {
                                                        if (selectedSubRoute2SubRoute !=
                                                            "Not Selected") {
                                                          await FirebaseAdminRoutes.deleteDrawerSpecificSubSubRoute(
                                                            routeName:
                                                                selectedRoute,
                                                            subRouteName:
                                                                selectedSubRoute,
                                                            subRouteId:
                                                                selectedSubRoute2SubRoute,
                                                          );
                                                          subRoutes2SubRoute =
                                                              await FirebaseAdminRoutes.getSubSubRouteDocumentIds(
                                                                routeName:
                                                                    selectedRoute,
                                                                subRouteName:
                                                                    selectedSubRoute,
                                                              );
                                                          selectedSubRoute2SubRoute =
                                                              "Not Selected";
                                                          Navigator.of(
                                                            context,
                                                          ).pop();
                                                          setState(() {});
                                                        } else {
                                                          CustomToast.failureToast(
                                                            context,
                                                            "Select a subroute to delete",
                                                            "",
                                                          );
                                                        }
                                                      },
                                                      onPressDelete: () async {
                                                        if (selectedSubRoute2SubRoute !=
                                                            "Not Selected") {
                                                          await FirebaseAdminRoutes.deleteSpecificSubSubRoute(
                                                            routeName:
                                                                selectedRoute,
                                                            subRouteName:
                                                                selectedSubRoute,
                                                            subRouteId:
                                                                selectedSubRoute2SubRoute,
                                                          );
                                                          subRoutes2SubRoute =
                                                              await FirebaseAdminRoutes.getSubSubRouteDocumentIds(
                                                                routeName:
                                                                    selectedRoute,
                                                                subRouteName:
                                                                    selectedSubRoute,
                                                              );
                                                          selectedSubRoute2SubRoute =
                                                              "Not Selected";
                                                          Navigator.of(
                                                            context,
                                                          ).pop();
                                                          setState(() {});
                                                        } else {
                                                          CustomToast.failureToast(
                                                            context,
                                                            "Select a subroute to delete",
                                                            "",
                                                          );
                                                        }
                                                        setState(() {});
                                                      },
                                                    );
                                                  },
                                                );
                                              },
                                            ),
                                  ],
                                ),
                              const SizedBox(width: 20),
                              if (selectedSubRoute2SubRoute != "Not Selected")
                                Column(
                                  children: [
                                    _buildDropdown(
                                      label: "Select SubSubPage",
                                      items: subSubRoutes2SubPages,
                                      selectedItem: selectedSubRoute2SubPage,
                                      onChanged: (String? newValue) async {
                                        if (newValue != null) {
                                          isRestoreSubRoute2SubPage =
                                              await FirebaseAdminRoutes.checkForRestoreSubSubPage(
                                                selectedSubRoute:
                                                    selectedSubRoute,
                                                selectedSubSubRoute:
                                                    selectedSubRoute2SubRoute,
                                                pageName: selectedRoute,
                                                instanceName: newValue,
                                              );
                                          setState(() {
                                            selectedSubRoute2SubPage = newValue;
                                          });
                                        }
                                      },
                                    ),
                                    const SizedBox(height: 10),
                                    Column(
                                      children: [
                                        _buildActionButton(
                                          text: "Add SubSubPage",
                                          onPressed: () {
                                            showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return AddAdminRouteDialog(
                                                  isSubPage: true,
                                                  fetch:
                                                      (
                                                        pageName,
                                                        pageId,
                                                        buttoText,
                                                        isEnglish,
                                                        isHindi,
                                                      ) async {
                                                        await FirebaseAdminRoutes.addSubSubPage(
                                                          isUpdate: true,
                                                          pageName:
                                                              selectedRoute,
                                                          subPageName: pageName,
                                                          selectedSubRoute:
                                                              selectedSubRoute,
                                                          selectedSubSubRoute:
                                                              selectedSubRoute2SubRoute,
                                                          pageId: pageId,
                                                        );

                                                        await createDefaultPage(
                                                          pageId: pageId,
                                                          pageName: pageName,
                                                          isEnglish: isEnglish,
                                                          isHindi: isHindi,
                                                        );

                                                        subSubRoutes2SubPages =
                                                            await FirebaseAdminRoutes.getSubSubRouteSubPage(
                                                              selectedSubSubRoute:
                                                                  selectedSubRoute2SubRoute,
                                                              selectedRoute:
                                                                  selectedRoute,
                                                              selectedSubRoute:
                                                                  selectedSubRoute,
                                                            );
                                                        setState(() {});
                                                      },
                                                );
                                              },
                                            );
                                          },
                                        ),
                                        const SizedBox(height: 10),
                                        if (selectedSubRoute2SubPage !=
                                            "Not Selected")
                                          _buildActionButton(
                                            text: "Edit SubSubPage",
                                            onPressed: () async {
                                              String fetchedPageId =
                                                  await FirebaseAdminRoutes.getSubPage2Id(
                                                    routeName: selectedRoute,
                                                    subPageId:
                                                        selectedSubRoute2SubPage,
                                                    subRoute1: selectedSubRoute,
                                                    subRoute2:
                                                        selectedSubRoute2SubRoute,
                                                  );

                                              showDialog(
                                                context: context,
                                                builder: (BuildContext context) {
                                                  return EditAdminSubPageDialog(
                                                    isSubPage: true,
                                                    pageName:
                                                        selectedSubRoute2SubPage,
                                                    pageId: fetchedPageId,
                                                    fetch:
                                                        (
                                                          pageName,
                                                          pageId,
                                                          isEnglish,
                                                          isHindi,
                                                        ) async {
                                                          await FirebaseAdminRoutes.addSubSubPage(
                                                            isUpdate: false,
                                                            pageName:
                                                                selectedRoute,
                                                            subPageName:
                                                                pageName,
                                                            selectedSubRoute:
                                                                selectedSubRoute,
                                                            selectedSubSubRoute:
                                                                selectedSubRoute2SubRoute,
                                                            pageId: pageId,
                                                          );

                                                          await createDefaultPage(
                                                            pageId: pageId,
                                                            pageName: pageName,
                                                            isEnglish:
                                                                isEnglish,
                                                            isHindi: isHindi,
                                                          );

                                                          subSubRoutes2SubPages =
                                                              await FirebaseAdminRoutes.getSubSubRouteSubPage(
                                                                selectedSubSubRoute:
                                                                    selectedSubRoute2SubRoute,
                                                                selectedRoute:
                                                                    selectedRoute,
                                                                selectedSubRoute:
                                                                    selectedSubRoute,
                                                              );
                                                          setState(() {});
                                                        },
                                                  );
                                                },
                                              );
                                            },
                                          ),
                                        const SizedBox(height: 10),
                                        if (selectedSubRoute2SubPage !=
                                            "Not Selected")
                                          isRestoreSubRoute2SubPage
                                              ? _buildActionButton(
                                                  text: "Restore SubSubPage",
                                                  isDelete: true,
                                                  onPressed: () {
                                                    showDialog(
                                                      context: context,
                                                      builder: (BuildContext context) {
                                                        return RestoreAdminRouteDialog(
                                                          fetch:
                                                              ({
                                                                required int
                                                                position,
                                                              }) async {
                                                                if (selectedSubRoute2SubPage !=
                                                                    "Not Selected") {
                                                                  await FirebaseAdminRoutes.restoreSubSubPagePosition(
                                                                    pageName:
                                                                        selectedRoute,
                                                                    instanceName:
                                                                        selectedSubPage,
                                                                    selectedSubRoute:
                                                                        selectedSubRoute,
                                                                    selectedSubSubRoute:
                                                                        selectedSubRoute2SubRoute,
                                                                    newPosition:
                                                                        position,
                                                                  );

                                                                  subSubRoutes2SubPages = await FirebaseAdminRoutes.getSubSubRouteSubPage(
                                                                    selectedSubSubRoute:
                                                                        selectedSubRoute,
                                                                    selectedRoute:
                                                                        selectedRoute,
                                                                    selectedSubRoute:
                                                                        selectedSubRoute,
                                                                  );
                                                                  selectedSubRoute2SubPage =
                                                                      "Not Selected";
                                                                  // Navigator.of(context)
                                                                  //     .pop();
                                                                } else {
                                                                  CustomToast.failureToast(
                                                                    context,
                                                                    "Select a subpage to delete",
                                                                    "",
                                                                  );
                                                                }
                                                                setState(() {});
                                                              },
                                                        );
                                                      },
                                                    );
                                                  },
                                                )
                                              : _buildActionButton(
                                                  text: "Delete SubSubPage",
                                                  isDelete: true,
                                                  onPressed: () {
                                                    showDialog(
                                                      context: context,
                                                      builder: (BuildContext context) {
                                                        return DeleteDialog(
                                                          onPressDelete: () async {
                                                            if (selectedSubRoute2SubPage !=
                                                                "Not Selected") {
                                                              await FirebaseAdminRoutes.deleteSubSubPage(
                                                                selectedSubRoute:
                                                                    selectedSubRoute,
                                                                selectedSubSubRoute:
                                                                    selectedSubRoute2SubRoute,
                                                                pageName:
                                                                    selectedRoute,
                                                                instanceName:
                                                                    selectedSubRoute2SubPage,
                                                              );

                                                              subSubRoutes2SubPages = await FirebaseAdminRoutes.getSubSubRouteSubPage(
                                                                selectedSubSubRoute:
                                                                    selectedSubRoute2SubRoute,
                                                                selectedRoute:
                                                                    selectedRoute,
                                                                selectedSubRoute:
                                                                    selectedSubRoute,
                                                              );
                                                              selectedSubRoute2SubPage =
                                                                  "Not Selected";
                                                              Navigator.of(
                                                                context,
                                                              ).pop();
                                                            } else {
                                                              CustomToast.failureToast(
                                                                context,
                                                                "Select a subpage to delete",
                                                                "",
                                                              );
                                                            }
                                                            setState(() {});
                                                          },
                                                        );
                                                      },
                                                    );
                                                  },
                                                ),
                                      ],
                                    ),
                                  ],
                                ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              const SizedBox(width: 20),
                              if (selectedSubRoute2SubRoute != "Not Selected")
                                Column(
                                  children: [
                                    _buildDropdown(
                                      label: "Select SubRoute3",
                                      items: subRoutes3SubRoute,
                                      selectedItem: selectedSubRoute3SubRoute,
                                      onChanged: (String? newValue) async {
                                        if (newValue != null) {
                                          subSubRoutes3SubPages.clear();
                                          selectedSubRoute3SubPage =
                                              "Not Selected";
                                          subSubRoutes3SubPages =
                                              await FirebaseAdminRoutes.getSubRouteSubPage3(
                                                selectedSubRoute2:
                                                    selectedSubRoute2SubRoute,
                                                selectedSubRoute3: newValue,
                                                selectedRoute: selectedRoute,
                                                selectedSubRoute:
                                                    selectedSubRoute,
                                              );

                                          subRoutes4SubRoute =
                                              await FirebaseAdminRoutes.getSubRoute4DocumentIds(
                                                routeName: selectedRoute,
                                                subRouteName: selectedSubRoute,
                                                subRouteName2:
                                                    selectedSubRoute2SubRoute,
                                                subRouteName3: newValue,
                                              );
                                          isRestoreSubRoute3 =
                                              await FirebaseAdminRoutes.checkForRestoreSubRoute3(
                                                routeName: selectedRoute,
                                                subRouteId3: newValue,
                                                subRouteId:
                                                    selectedSubRoute2SubRoute,
                                                subRouteName: selectedSubRoute,
                                              );
                                          setState(() {
                                            selectedSubRoute3SubRoute =
                                                newValue;
                                          });
                                        }
                                      },
                                    ),
                                    const SizedBox(height: 10),
                                    _buildActionButton(
                                      text: "Add SubRoute3",
                                      onPressed: () {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AddAdminRouteDialog(
                                              isUrl: true,
                                              fetch:
                                                  (
                                                    pageName,
                                                    pageId,
                                                    buttoText,
                                                    appPageId,
                                                    asd,
                                                  ) async {
                                                    String? subUrl =
                                                        await FirebaseAdminRoutes.fetchSubSubRouteUrlField(
                                                          route0: selectedRoute,
                                                          subRoute1:
                                                              selectedSubRoute,
                                                          subRoute2:
                                                              selectedSubRoute2SubRoute,
                                                        );

                                                    await FirebaseAdminRoutes.addSubRoute3(
                                                      subRoute2:
                                                          selectedSubRoute2SubRoute,
                                                      subRoute3Name: pageName,
                                                      pageName: selectedRoute,
                                                      subRouteName:
                                                          selectedSubRoute,
                                                      url:
                                                          "$subUrl/${pageName.toLowerCase()}",
                                                      buttonText: buttoText,
                                                    );

                                                    await FirebaseAdminRoutes.addSubRouteSubPage3(
                                                      isUpdate: true,
                                                      pageName: selectedRoute,
                                                      selectedSubRoute:
                                                          selectedSubRoute,
                                                      selectedSubRoute2:
                                                          selectedSubRoute2SubRoute,
                                                      selectedSubRoute3:
                                                          pageName,
                                                      subPageName: "Services",
                                                      pageId:
                                                          "Services_${capitalizeFirstLetter(selectedSubRoute)}_${capitalizeFirstLetter(selectedSubRoute2SubRoute)}_${capitalizeFirstLetter(pageName)}",
                                                    );

                                                    await FirebaseServicesPage.createDefaultPage(
                                                      newPageName:
                                                          "Services_${capitalizeFirstLetter(selectedSubRoute)}_${capitalizeFirstLetter(selectedSubRoute2SubRoute)}_${capitalizeFirstLetter(pageName)}",
                                                    );
                                                    await FirebaseServicesPage.createHindiDefaultPage(
                                                      newPageName:
                                                          "Services_${capitalizeFirstLetter(selectedSubRoute)}_${capitalizeFirstLetter(selectedSubRoute2SubRoute)}_${capitalizeFirstLetter(pageName)}",
                                                    );

                                                    await FirebaseAdminRoutes.addSubRouteSubPage3(
                                                      isUpdate: true,
                                                      pageName: selectedRoute,
                                                      selectedSubRoute:
                                                          selectedSubRoute,
                                                      selectedSubRoute2:
                                                          selectedSubRoute2SubRoute,
                                                      selectedSubRoute3:
                                                          pageName,
                                                      subPageName: "Stores",
                                                      pageId:
                                                          "Stores_${capitalizeFirstLetter(selectedSubRoute)}_${capitalizeFirstLetter(selectedSubRoute2SubRoute)}_${capitalizeFirstLetter(pageName)}",
                                                    );

                                                    await FirebaseStoresPage.createDefaultPage(
                                                      newPageName:
                                                          "Stores_${capitalizeFirstLetter(selectedSubRoute)}_${capitalizeFirstLetter(selectedSubRoute2SubRoute)}_${capitalizeFirstLetter(pageName)}",
                                                    );

                                                    await FirebaseStoresPage.createHindiDefaultPage(
                                                      newPageName:
                                                          "Stores_${capitalizeFirstLetter(selectedSubRoute)}_${capitalizeFirstLetter(selectedSubRoute2SubRoute)}_${capitalizeFirstLetter(pageName)}",
                                                    );

                                                    subRoutes3SubRoute =
                                                        await FirebaseAdminRoutes.getSubRoute3DocumentIds(
                                                          routeName:
                                                              selectedRoute,
                                                          subRouteName:
                                                              selectedSubRoute,
                                                          subRouteName2:
                                                              selectedSubRoute2SubRoute,
                                                        );

                                                    setState(() {});
                                                  },
                                            );
                                          },
                                        );
                                      },
                                    ),
                                    const SizedBox(height: 10),
                                    if (selectedSubRoute3SubRoute !=
                                        "Not Selected")
                                      isRestoreSubRoute3
                                          ? _buildActionButton(
                                              text: "Restore SubRoute3",
                                              isDelete: true,
                                              onPressed: () {
                                                showDialog(
                                                  context: context,
                                                  builder: (BuildContext context) {
                                                    return RestoreAdminRouteDialog(
                                                      fetch: ({required int position}) async {
                                                        if (selectedSubRoute3SubRoute !=
                                                            "Not Selected") {
                                                          await FirebaseAdminRoutes.deleteSpecificSubRoute3(
                                                            routeName:
                                                                selectedRoute,
                                                            subRouteName:
                                                                selectedSubRoute,
                                                            subRouteId:
                                                                selectedSubRoute2SubRoute,
                                                            subRoute3:
                                                                selectedSubRoute3SubRoute,
                                                          );

                                                          await FirebaseAdminRoutes.restoreSubRoute3Position(
                                                            routeName:
                                                                selectedRoute,
                                                            subRouteName:
                                                                selectedSubRoute,
                                                            subRouteId:
                                                                selectedSubRoute2SubRoute,
                                                            subRoute3:
                                                                selectedSubRoute3SubRoute,
                                                            newPosition:
                                                                position,
                                                          );
                                                          subRoutes3SubRoute =
                                                              await FirebaseAdminRoutes.getSubRoute3DocumentIds(
                                                                routeName:
                                                                    selectedRoute,
                                                                subRouteName:
                                                                    selectedSubRoute,
                                                                subRouteName2:
                                                                    selectedSubRoute2SubRoute,
                                                              );
                                                          selectedSubRoute3SubRoute =
                                                              "Not Selected";
                                                        } else {
                                                          CustomToast.failureToast(
                                                            context,
                                                            "Select a subroute to delete",
                                                            "",
                                                          );
                                                        }
                                                        setState(() {});
                                                      },
                                                    );
                                                  },
                                                );
                                              },
                                            )
                                          : _buildActionButton(
                                              text: "Delete SubRoute 3",
                                              isDelete: true,
                                              onPressed: () {
                                                showDialog(
                                                  context: context,
                                                  builder: (BuildContext context) {
                                                    return DeleteDialog(
                                                      onPressDontShow: () async {
                                                        if (selectedSubRoute3SubRoute !=
                                                            "Not Selected") {
                                                          await FirebaseAdminRoutes.deleteDrawerSpecificSubRoute3(
                                                            routeName:
                                                                selectedRoute,
                                                            subRouteName:
                                                                selectedSubRoute,
                                                            subRouteId:
                                                                selectedSubRoute2SubRoute,
                                                            subRoute3:
                                                                selectedSubRoute3SubRoute,
                                                          );
                                                          subRoutes3SubRoute =
                                                              await FirebaseAdminRoutes.getSubRoute3DocumentIds(
                                                                routeName:
                                                                    selectedRoute,
                                                                subRouteName:
                                                                    selectedSubRoute,
                                                                subRouteName2:
                                                                    selectedSubRoute2SubRoute,
                                                              );
                                                          selectedSubRoute3SubRoute =
                                                              "Not Selected";
                                                          Navigator.of(
                                                            context,
                                                          ).pop();
                                                          setState(() {});
                                                        } else {
                                                          CustomToast.failureToast(
                                                            context,
                                                            "Select a subroute to delete",
                                                            "",
                                                          );
                                                        }
                                                      },
                                                      onPressDelete: () async {
                                                        if (selectedSubRoute3SubRoute !=
                                                            "Not Selected") {
                                                          await FirebaseAdminRoutes.deleteSpecificSubRoute3(
                                                            routeName:
                                                                selectedRoute,
                                                            subRouteName:
                                                                selectedSubRoute,
                                                            subRouteId:
                                                                selectedSubRoute2SubRoute,
                                                            subRoute3:
                                                                selectedSubRoute3SubRoute,
                                                          );
                                                          subRoutes3SubRoute =
                                                              await FirebaseAdminRoutes.getSubRoute3DocumentIds(
                                                                routeName:
                                                                    selectedRoute,
                                                                subRouteName:
                                                                    selectedSubRoute,
                                                                subRouteName2:
                                                                    selectedSubRoute2SubRoute,
                                                              );
                                                          selectedSubRoute3SubRoute =
                                                              "Not Selected";
                                                          Navigator.of(
                                                            context,
                                                          ).pop();
                                                          setState(() {});
                                                        } else {
                                                          CustomToast.failureToast(
                                                            context,
                                                            "Select a subroute to delete",
                                                            "",
                                                          );
                                                        }
                                                        setState(() {});
                                                      },
                                                    );
                                                  },
                                                );
                                              },
                                            ),
                                  ],
                                ),
                              const SizedBox(width: 20),
                              if (selectedSubRoute3SubRoute != "Not Selected")
                                Column(
                                  children: [
                                    _buildDropdown(
                                      label: "Select SubPage 3",
                                      items: subSubRoutes3SubPages,
                                      selectedItem: selectedSubRoute3SubPage,
                                      onChanged: (String? newValue) async {
                                        if (newValue != null) {
                                          isRestoreSubRouteSubPage3 =
                                              await FirebaseAdminRoutes.checkForRestoreSubRouteSubPage3(
                                                selectedSubRoute2:
                                                    selectedSubRoute2SubRoute,
                                                selectedSubRoute3:
                                                    selectedSubRoute3SubRoute,
                                                selectedSubRoute:
                                                    selectedSubRoute,
                                                pageName: selectedRoute,
                                                instanceName: newValue,
                                              );
                                          setState(() {
                                            selectedSubRoute3SubPage = newValue;
                                          });
                                        }
                                      },
                                    ),
                                    const SizedBox(height: 10),
                                    Column(
                                      children: [
                                        _buildActionButton(
                                          text: "Add SubPage 3",
                                          onPressed: () {
                                            showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return AddAdminRouteDialog(
                                                  isSubPage: true,
                                                  fetch:
                                                      (
                                                        pageName,
                                                        pageId,
                                                        buttoText,
                                                        isEnglish,
                                                        isHindi,
                                                      ) async {
                                                        await FirebaseAdminRoutes.addSubRouteSubPage3(
                                                          isUpdate: true,
                                                          pageName:
                                                              selectedRoute,
                                                          subPageName: pageName,
                                                          selectedSubRoute:
                                                              selectedSubRoute,
                                                          selectedSubRoute2:
                                                              selectedSubRoute2SubRoute,
                                                          selectedSubRoute3:
                                                              selectedSubRoute3SubRoute,
                                                          pageId: pageId,
                                                        );

                                                        await createDefaultPage(
                                                          pageId: pageId,
                                                          pageName: pageName,
                                                          isEnglish: isEnglish,
                                                          isHindi: isHindi,
                                                        );

                                                        subSubRoutes3SubPages =
                                                            await FirebaseAdminRoutes.getSubRouteSubPage3(
                                                              selectedSubRoute3:
                                                                  selectedSubRoute3SubRoute,
                                                              selectedSubRoute2:
                                                                  selectedSubRoute2SubRoute,
                                                              selectedRoute:
                                                                  selectedRoute,
                                                              selectedSubRoute:
                                                                  selectedSubRoute,
                                                            );
                                                        setState(() {});
                                                      },
                                                );
                                              },
                                            );
                                          },
                                        ),
                                        const SizedBox(height: 10),
                                        if (selectedSubRoute3SubPage !=
                                            "Not Selected")
                                          _buildActionButton(
                                            text: "Edit SubPage 3",
                                            onPressed: () async {
                                              String fetchedPageId =
                                                  await FirebaseAdminRoutes.getSubPage3Id(
                                                    selectedRoute:
                                                        selectedRoute,
                                                    selectedSubRoute2:
                                                        selectedSubRoute2SubRoute,
                                                    selectedSubRoute3:
                                                        selectedSubRoute3SubRoute,
                                                    selectedSubRoute:
                                                        selectedSubRoute,
                                                    subPageId:
                                                        selectedSubRoute3SubPage,
                                                  );

                                              showDialog(
                                                context: context,
                                                builder: (BuildContext context) {
                                                  return EditAdminSubPageDialog(
                                                    isSubPage: true,
                                                    pageId: fetchedPageId,
                                                    pageName:
                                                        selectedSubRoute3SubPage,
                                                    fetch:
                                                        (
                                                          pageName,
                                                          pageId,
                                                          isEnglish,
                                                          isHindi,
                                                        ) async {
                                                          await FirebaseAdminRoutes.addSubRouteSubPage3(
                                                            isUpdate: false,
                                                            pageName:
                                                                selectedRoute,
                                                            subPageName:
                                                                pageName,
                                                            selectedSubRoute:
                                                                selectedSubRoute,
                                                            selectedSubRoute2:
                                                                selectedSubRoute2SubRoute,
                                                            selectedSubRoute3:
                                                                selectedSubRoute3SubRoute,
                                                            pageId: pageId,
                                                          );

                                                          await createDefaultPage(
                                                            pageId: pageId,
                                                            pageName: pageName,
                                                            isEnglish:
                                                                isEnglish,
                                                            isHindi: isHindi,
                                                          );

                                                          subSubRoutes3SubPages = await FirebaseAdminRoutes.getSubRouteSubPage3(
                                                            selectedSubRoute3:
                                                                selectedSubRoute3SubRoute,
                                                            selectedSubRoute2:
                                                                selectedSubRoute2SubRoute,
                                                            selectedRoute:
                                                                selectedRoute,
                                                            selectedSubRoute:
                                                                selectedSubRoute,
                                                          );
                                                          setState(() {});
                                                        },
                                                  );
                                                },
                                              );
                                            },
                                          ),
                                        const SizedBox(height: 10),
                                        if (selectedSubRoute3SubPage !=
                                            "Not Selected")
                                          isRestoreSubRouteSubPage3
                                              ? _buildActionButton(
                                                  text: "Restore SubPage 3",
                                                  isDelete: true,
                                                  onPressed: () {
                                                    showDialog(
                                                      context: context,
                                                      builder: (BuildContext context) {
                                                        return RestoreAdminRouteDialog(
                                                          fetch:
                                                              ({
                                                                required int
                                                                position,
                                                              }) async {
                                                                if (selectedSubRoute3SubPage !=
                                                                    "Not Selected") {
                                                                  await FirebaseAdminRoutes.restoreSubRouteSubPage3Position(
                                                                    pageName:
                                                                        selectedRoute,
                                                                    instanceName:
                                                                        selectedSubRoute3SubPage,
                                                                    selectedSubRoute:
                                                                        selectedSubRoute,
                                                                    selectedSubRoute2:
                                                                        selectedSubRoute2SubRoute,
                                                                    selectedSubRoute3:
                                                                        selectedSubRoute3SubRoute,
                                                                    newPosition:
                                                                        position,
                                                                  );

                                                                  subSubRoutes3SubPages = await FirebaseAdminRoutes.getSubRouteSubPage3(
                                                                    selectedRoute:
                                                                        selectedRoute,
                                                                    selectedSubRoute:
                                                                        selectedSubRoute,
                                                                    selectedSubRoute2:
                                                                        selectedSubRoute2SubRoute,
                                                                    selectedSubRoute3:
                                                                        selectedSubRoute3SubRoute,
                                                                  );

                                                                  selectedSubRoute3SubPage =
                                                                      "Not Selected";
                                                                  // Navigator.of(context)
                                                                  //     .pop();
                                                                } else {
                                                                  CustomToast.failureToast(
                                                                    context,
                                                                    "Select a subpage to delete",
                                                                    "",
                                                                  );
                                                                }
                                                                setState(() {});
                                                              },
                                                        );
                                                      },
                                                    );
                                                  },
                                                )
                                              : _buildActionButton(
                                                  text: "Delete SubPage3",
                                                  isDelete: true,
                                                  onPressed: () {
                                                    showDialog(
                                                      context: context,
                                                      builder: (BuildContext context) {
                                                        return DeleteDialog(
                                                          onPressDelete: () async {
                                                            if (selectedSubRoute3SubPage !=
                                                                "Not Selected") {
                                                              await FirebaseAdminRoutes.deleteSubRouteSubPage3(
                                                                pageName:
                                                                    selectedRoute,
                                                                instanceName:
                                                                    selectedSubRoute3SubPage,
                                                                selectedSubRoute:
                                                                    selectedSubRoute,
                                                                selectedSubRoute2:
                                                                    selectedSubRoute2SubRoute,
                                                                selectedSubRoute3:
                                                                    selectedSubRoute3SubRoute,
                                                              );

                                                              subSubRoutes3SubPages = await FirebaseAdminRoutes.getSubRouteSubPage3(
                                                                selectedRoute:
                                                                    selectedRoute,
                                                                selectedSubRoute:
                                                                    selectedSubRoute,
                                                                selectedSubRoute2:
                                                                    selectedSubRoute2SubRoute,
                                                                selectedSubRoute3:
                                                                    selectedSubRoute3SubRoute,
                                                              );
                                                              selectedSubRoute3SubPage =
                                                                  "Not Selected";
                                                              Navigator.of(
                                                                context,
                                                              ).pop();
                                                            } else {
                                                              CustomToast.failureToast(
                                                                context,
                                                                "Select a subpage to delete",
                                                                "",
                                                              );
                                                            }
                                                            setState(() {});
                                                          },
                                                        );
                                                      },
                                                    );
                                                  },
                                                ),
                                      ],
                                    ),
                                  ],
                                ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              const SizedBox(width: 20),
                              if (selectedSubRoute3SubRoute != "Not Selected")
                                Column(
                                  children: [
                                    _buildDropdown(
                                      label: "Select SubRoute4",
                                      items: subRoutes4SubRoute,
                                      selectedItem: selectedSubRoute4SubRoute,
                                      onChanged: (String? newValue) async {
                                        if (newValue != null) {
                                          subSubRoutes4SubPages.clear();
                                          selectedSubRoute4SubPage =
                                              "Not Selected";
                                          subSubRoutes4SubPages =
                                              await FirebaseAdminRoutes.getSubRouteSubPage4(
                                                selectedSubRoute2:
                                                    selectedSubRoute2SubRoute,
                                                selectedSubRoute3:
                                                    selectedSubRoute3SubRoute,
                                                selectedRoute: selectedRoute,
                                                selectedSubRoute:
                                                    selectedSubRoute,
                                                selectedSubRoute4: newValue,
                                              );

                                          subRoutes5SubRoute =
                                              await FirebaseAdminRoutes.getSubRoute5DocumentIds(
                                                routeName: selectedRoute,
                                                subRouteName: selectedSubRoute,
                                                subRouteName2:
                                                    selectedSubRoute2SubRoute,
                                                subRouteName4: newValue,
                                                subRouteName3:
                                                    selectedSubRoute3SubRoute,
                                              );
                                          isRestoreSubRoute4 =
                                              await FirebaseAdminRoutes.checkForRestoreSubRoute4(
                                                routeName: selectedRoute,
                                                subRouteId3: newValue,
                                                subRouteId1: selectedSubRoute,
                                                subRouteId2:
                                                    selectedSubRoute2SubRoute,
                                                subRouteId4: newValue,
                                              );
                                          setState(() {
                                            selectedSubRoute4SubRoute =
                                                newValue;
                                          });
                                        }
                                      },
                                    ),
                                    const SizedBox(height: 10),
                                    _buildActionButton(
                                      text: "Add SubRoute4",
                                      onPressed: () {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AddAdminRouteDialog(
                                              isUrl: true,
                                              fetch:
                                                  (
                                                    pageName,
                                                    pageId,
                                                    buttoText,
                                                    appPageId,
                                                    asd,
                                                  ) async {
                                                    String?
                                                    subUrl = await FirebaseAdminRoutes.fetchSubRoute3UrlField(
                                                      route0: selectedRoute,
                                                      subRoute1:
                                                          selectedSubRoute,
                                                      subRoute2:
                                                          selectedSubRoute2SubRoute,
                                                      subRoute3:
                                                          selectedSubRoute3SubRoute,
                                                    );

                                                    await FirebaseAdminRoutes.addSubRoute4(
                                                      subRoute2:
                                                          selectedSubRoute2SubRoute,
                                                      subRoute3:
                                                          selectedSubRoute3SubRoute,
                                                      pageName: selectedRoute,
                                                      subRoute4Name: pageName,
                                                      subRouteName:
                                                          selectedSubRoute,
                                                      url:
                                                          "$subUrl/${pageName.toLowerCase()}",
                                                      buttonText: buttoText,
                                                    );

                                                    subRoutes4SubRoute =
                                                        await FirebaseAdminRoutes.getSubRoute4DocumentIds(
                                                          routeName:
                                                              selectedRoute,
                                                          subRouteName:
                                                              selectedSubRoute,
                                                          subRouteName2:
                                                              selectedSubRoute2SubRoute,
                                                          subRouteName3:
                                                              selectedSubRoute3SubRoute,
                                                        );

                                                    setState(() {});
                                                  },
                                            );
                                          },
                                        );
                                      },
                                    ),
                                    const SizedBox(height: 10),
                                    if (selectedSubRoute4SubRoute !=
                                        "Not Selected")
                                      isRestoreSubRoute4
                                          ? _buildActionButton(
                                              text: "Restore SubRoute4",
                                              isDelete: true,
                                              onPressed: () {
                                                showDialog(
                                                  context: context,
                                                  builder: (BuildContext context) {
                                                    return RestoreAdminRouteDialog(
                                                      fetch: ({required int position}) async {
                                                        if (selectedSubRoute4SubRoute !=
                                                            "Not Selected") {
                                                          await FirebaseAdminRoutes.deleteSpecificSubRoute4(
                                                            routeName:
                                                                selectedRoute,
                                                            subRoute1:
                                                                selectedSubRoute,
                                                            subRoute2:
                                                                selectedSubRoute2SubRoute,
                                                            subRoute3:
                                                                selectedSubRoute3SubRoute,
                                                            subRoute4:
                                                                selectedSubRoute4SubRoute,
                                                          );

                                                          await FirebaseAdminRoutes.restoreSubRoute4Position(
                                                            routeName:
                                                                selectedRoute,
                                                            subRoute1:
                                                                selectedSubRoute,
                                                            subRoute2:
                                                                selectedSubRoute2SubRoute,
                                                            subRoute3:
                                                                selectedSubRoute3SubRoute,
                                                            subRoute4:
                                                                selectedSubRoute4SubRoute,
                                                            newPosition:
                                                                position,
                                                          );
                                                          subRoutes4SubRoute =
                                                              await FirebaseAdminRoutes.getSubRoute4DocumentIds(
                                                                routeName:
                                                                    selectedRoute,
                                                                subRouteName:
                                                                    selectedSubRoute,
                                                                subRouteName2:
                                                                    selectedSubRoute2SubRoute,
                                                                subRouteName3:
                                                                    selectedSubRoute3SubRoute,
                                                              );
                                                          selectedSubRoute4SubRoute =
                                                              "Not Selected";
                                                        } else {
                                                          CustomToast.failureToast(
                                                            context,
                                                            "Select a subroute to delete",
                                                            "",
                                                          );
                                                        }
                                                        setState(() {});
                                                      },
                                                    );
                                                  },
                                                );
                                              },
                                            )
                                          : _buildActionButton(
                                              text: "Delete SubRoute 4",
                                              isDelete: true,
                                              onPressed: () {
                                                showDialog(
                                                  context: context,
                                                  builder: (BuildContext context) {
                                                    return DeleteDialog(
                                                      onPressDontShow: () async {
                                                        if (selectedSubRoute4SubRoute !=
                                                            "Not Selected") {
                                                          await FirebaseAdminRoutes.deleteDrawerSpecificSubRoute4(
                                                            routeName:
                                                                selectedRoute,
                                                            subRoute1:
                                                                selectedSubRoute,
                                                            subRoute2:
                                                                selectedSubRoute2SubRoute,
                                                            subRoute3:
                                                                selectedSubRoute3SubRoute,
                                                            subRoute4:
                                                                selectedSubRoute4SubRoute,
                                                          );
                                                          subRoutes4SubRoute =
                                                              await FirebaseAdminRoutes.getSubRoute4DocumentIds(
                                                                routeName:
                                                                    selectedRoute,
                                                                subRouteName:
                                                                    selectedSubRoute,
                                                                subRouteName2:
                                                                    selectedSubRoute2SubRoute,
                                                                subRouteName3:
                                                                    selectedSubRoute3SubRoute,
                                                              );
                                                          selectedSubRoute4SubRoute =
                                                              "Not Selected";
                                                          Navigator.of(
                                                            context,
                                                          ).pop();
                                                          setState(() {});
                                                        } else {
                                                          CustomToast.failureToast(
                                                            context,
                                                            "Select a subroute to delete",
                                                            "",
                                                          );
                                                        }
                                                      },
                                                      onPressDelete: () async {
                                                        if (selectedSubRoute4SubRoute !=
                                                            "Not Selected") {
                                                          await FirebaseAdminRoutes.deleteSpecificSubRoute4(
                                                            routeName:
                                                                selectedRoute,
                                                            subRoute1:
                                                                selectedSubRoute,
                                                            subRoute2:
                                                                selectedSubRoute3SubRoute,
                                                            subRoute3:
                                                                selectedSubRoute3SubRoute,
                                                            subRoute4:
                                                                selectedSubRoute4SubRoute,
                                                          );
                                                          subRoutes4SubRoute =
                                                              await FirebaseAdminRoutes.getSubRoute4DocumentIds(
                                                                routeName:
                                                                    selectedRoute,
                                                                subRouteName:
                                                                    selectedSubRoute,
                                                                subRouteName2:
                                                                    selectedSubRoute2SubRoute,
                                                                subRouteName3:
                                                                    selectedSubRoute3SubRoute,
                                                              );
                                                          selectedSubRoute4SubRoute =
                                                              "Not Selected";
                                                          Navigator.of(
                                                            context,
                                                          ).pop();
                                                          setState(() {});
                                                        } else {
                                                          CustomToast.failureToast(
                                                            context,
                                                            "Select a subroute to delete",
                                                            "",
                                                          );
                                                        }
                                                        setState(() {});
                                                      },
                                                    );
                                                  },
                                                );
                                              },
                                            ),
                                  ],
                                ),
                              const SizedBox(width: 20),
                              if (selectedSubRoute4SubRoute != "Not Selected")
                                Column(
                                  children: [
                                    _buildDropdown(
                                      label: "Select SubPage 4",
                                      items: subSubRoutes4SubPages,
                                      selectedItem: selectedSubRoute4SubPage,
                                      onChanged: (String? newValue) async {
                                        if (newValue != null) {
                                          isRestoreSubRouteSubPage4 =
                                              await FirebaseAdminRoutes.checkForRestoreSubRouteSubPage4(
                                                selectedSubRoute2:
                                                    selectedSubRoute2SubRoute,
                                                selectedSubRoute3:
                                                    selectedSubRoute3SubRoute,
                                                selectedSubRoute:
                                                    selectedSubRoute,
                                                selectedSubRoute4:
                                                    selectedSubRoute4SubRoute,
                                                pageName: selectedRoute,
                                                instanceName: newValue,
                                              );
                                          setState(() {
                                            selectedSubRoute4SubPage = newValue;
                                          });
                                        }
                                      },
                                    ),
                                    const SizedBox(height: 10),
                                    Column(
                                      children: [
                                        _buildActionButton(
                                          text: "Add SubPage 4",
                                          onPressed: () {
                                            showDialog(
                                              context: context,
                                              builder: (BuildContext context) {
                                                return AddAdminRouteDialog(
                                                  isSubPage: true,
                                                  fetch:
                                                      (
                                                        pageName,
                                                        pageId,
                                                        buttoText,
                                                        isEnglish,
                                                        isHindi,
                                                      ) async {
                                                        await FirebaseAdminRoutes.addSubRouteSubPage4(
                                                          isUpdate: true,
                                                          pageName:
                                                              selectedRoute,
                                                          subPageName: pageName,
                                                          selectedSubRoute:
                                                              selectedSubRoute,
                                                          selectedSubRoute2:
                                                              selectedSubRoute2SubRoute,
                                                          selectedSubRoute3:
                                                              selectedSubRoute3SubRoute,
                                                          pageId: pageId,
                                                          selectedSubRoute4:
                                                              selectedSubRoute4SubRoute,
                                                        );

                                                        await createDefaultPage(
                                                          pageId: pageId,
                                                          pageName: pageName,
                                                          isEnglish: isEnglish,
                                                          isHindi: isHindi,
                                                          isLevel4: true,
                                                        );

                                                        subSubRoutes4SubPages =
                                                            await FirebaseAdminRoutes.getSubRouteSubPage4(
                                                              selectedSubRoute3:
                                                                  selectedSubRoute3SubRoute,
                                                              selectedSubRoute2:
                                                                  selectedSubRoute2SubRoute,
                                                              selectedSubRoute4:
                                                                  selectedSubRoute4SubRoute,
                                                              selectedRoute:
                                                                  selectedRoute,
                                                              selectedSubRoute:
                                                                  selectedSubRoute,
                                                            );
                                                        setState(() {});
                                                      },
                                                );
                                              },
                                            );
                                          },
                                        ),
                                        const SizedBox(height: 10),
                                        if (selectedSubRoute4SubPage !=
                                            "Not Selected")
                                          _buildActionButton(
                                            text: "Edit SubPage 4",
                                            onPressed: () async {
                                              String fetchedPageId =
                                                  await FirebaseAdminRoutes.getSubPage4Id(
                                                    selectedRoute:
                                                        selectedRoute,
                                                    selectedSubRoute2:
                                                        selectedSubRoute2SubRoute,
                                                    selectedSubRoute3:
                                                        selectedSubRoute3SubRoute,
                                                    selectedSubRoute:
                                                        selectedSubRoute,
                                                    selectedSubRoute4:
                                                        selectedSubRoute4SubRoute,
                                                    subPageId:
                                                        selectedSubRoute4SubPage,
                                                  );

                                              showDialog(
                                                context: context,
                                                builder: (BuildContext context) {
                                                  return EditAdminSubPageDialog(
                                                    pageId: fetchedPageId,
                                                    pageName:
                                                        selectedSubRoute4SubPage,
                                                    fetch:
                                                        (
                                                          pageName,
                                                          pageId,
                                                          isEnglish,
                                                          isHindi,
                                                        ) async {
                                                          await FirebaseAdminRoutes.addSubRouteSubPage4(
                                                            isUpdate: false,
                                                            pageName:
                                                                selectedRoute,
                                                            subPageName:
                                                                pageName,
                                                            selectedSubRoute:
                                                                selectedSubRoute,
                                                            selectedSubRoute2:
                                                                selectedSubRoute2SubRoute,
                                                            selectedSubRoute3:
                                                                selectedSubRoute3SubRoute,
                                                            selectedSubRoute4:
                                                                selectedSubRoute4SubRoute,
                                                            pageId: pageId,
                                                          );

                                                          await createDefaultPage(
                                                            pageId: pageId,
                                                            pageName: pageName,
                                                            isEnglish:
                                                                isEnglish,
                                                            isHindi: isHindi,
                                                            isLevel4: true,
                                                          );

                                                          subSubRoutes4SubPages = await FirebaseAdminRoutes.getSubRouteSubPage4(
                                                            selectedSubRoute4:
                                                                selectedSubRoute4SubRoute,
                                                            selectedSubRoute3:
                                                                selectedSubRoute3SubRoute,
                                                            selectedSubRoute2:
                                                                selectedSubRoute2SubRoute,
                                                            selectedRoute:
                                                                selectedRoute,
                                                            selectedSubRoute:
                                                                selectedSubRoute,
                                                          );
                                                          setState(() {});
                                                        },
                                                    isSubPage: true,
                                                  );
                                                },
                                              );
                                            },
                                          ),
                                        const SizedBox(height: 10),
                                        if (selectedSubRoute4SubPage !=
                                            "Not Selected")
                                          isRestoreSubRouteSubPage4
                                              ? _buildActionButton(
                                                  text: "Restore SubPage 4",
                                                  isDelete: true,
                                                  onPressed: () {
                                                    showDialog(
                                                      context: context,
                                                      builder: (BuildContext context) {
                                                        return RestoreAdminRouteDialog(
                                                          fetch:
                                                              ({
                                                                required int
                                                                position,
                                                              }) async {
                                                                if (selectedSubRoute4SubPage !=
                                                                    "Not Selected") {
                                                                  await FirebaseAdminRoutes.restoreSubRouteSubPage4Position(
                                                                    pageName:
                                                                        selectedRoute,
                                                                    instanceName:
                                                                        selectedSubRoute4SubPage,
                                                                    selectedSubRoute:
                                                                        selectedSubRoute,
                                                                    selectedSubRoute2:
                                                                        selectedSubRoute2SubRoute,
                                                                    selectedSubRoute3:
                                                                        selectedSubRoute3SubRoute,
                                                                    selectedSubRoute4:
                                                                        selectedSubRoute4SubRoute,
                                                                    newPosition:
                                                                        position,
                                                                  );

                                                                  subSubRoutes4SubPages = await FirebaseAdminRoutes.getSubRouteSubPage4(
                                                                    selectedRoute:
                                                                        selectedRoute,
                                                                    selectedSubRoute:
                                                                        selectedSubRoute,
                                                                    selectedSubRoute2:
                                                                        selectedSubRoute2SubRoute,
                                                                    selectedSubRoute3:
                                                                        selectedSubRoute3SubRoute,
                                                                    selectedSubRoute4:
                                                                        selectedSubRoute4SubRoute,
                                                                  );

                                                                  selectedSubRoute4SubPage =
                                                                      "Not Selected";
                                                                } else {
                                                                  CustomToast.failureToast(
                                                                    context,
                                                                    "Select a subpage to delete",
                                                                    "",
                                                                  );
                                                                }
                                                                setState(() {});
                                                              },
                                                        );
                                                      },
                                                    );
                                                  },
                                                )
                                              : _buildActionButton(
                                                  text: "Delete SubPage4",
                                                  isDelete: true,
                                                  onPressed: () {
                                                    showDialog(
                                                      context: context,
                                                      builder: (BuildContext context) {
                                                        return DeleteDialog(
                                                          onPressDelete: () async {
                                                            if (selectedSubRoute4SubPage !=
                                                                "Not Selected") {
                                                              await FirebaseAdminRoutes.deleteSubRouteSubPage4(
                                                                pageName:
                                                                    selectedRoute,
                                                                instanceName:
                                                                    selectedSubRoute4SubPage,
                                                                selectedSubRoute4:
                                                                    selectedSubRoute4SubRoute,
                                                                selectedSubRoute:
                                                                    selectedSubRoute,
                                                                selectedSubRoute2:
                                                                    selectedSubRoute2SubRoute,
                                                                selectedSubRoute3:
                                                                    selectedSubRoute3SubRoute,
                                                              );

                                                              subSubRoutes4SubPages = await FirebaseAdminRoutes.getSubRouteSubPage4(
                                                                selectedRoute:
                                                                    selectedRoute,
                                                                selectedSubRoute:
                                                                    selectedSubRoute,
                                                                selectedSubRoute2:
                                                                    selectedSubRoute2SubRoute,
                                                                selectedSubRoute3:
                                                                    selectedSubRoute3SubRoute,
                                                                selectedSubRoute4:
                                                                    selectedSubRoute4SubRoute,
                                                              );
                                                              selectedSubRoute4SubPage =
                                                                  "Not Selected";
                                                              Navigator.of(
                                                                context,
                                                              ).pop();
                                                            } else {
                                                              CustomToast.failureToast(
                                                                context,
                                                                "Select a subpage to delete",
                                                                "",
                                                              );
                                                            }
                                                            setState(() {});
                                                          },
                                                        );
                                                      },
                                                    );
                                                  },
                                                ),
                                      ],
                                    ),
                                  ],
                                ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            selectedRoute = "Not Selected";
            selectedSubPage = "Not Selected";
            selectedSubRoute = "Not Selected";
            selectedSubRoute1SubPage = "Not Selected";
            selectedSubRoute2SubRoute = "Not Selected";
            selectedSubRoute2SubPage = "Not Selected";
            selectedSubRoute3SubRoute = "Not Selected";
            selectedSubRoute3SubPage = "Not Selected";
            selectedSubRoute4SubRoute = "Not Selected";
            selectedSubRoute4SubPage = "Not Selected";
            selectedRouteWithPosition = "Not Selected";
            subPages.clear();
            subRoutes1.clear();
            subRoutes1SubPages.clear();
            subRoutes2SubRoute.clear();
            subSubRoutes2SubPages.clear();
            subRoutes3SubRoute.clear();
            subSubRoutes3SubPages.clear();
            subRoutes4SubRoute.clear();
            subSubRoutes4SubPages.clear();
            setState(() {});
          },
          tooltip: 'Refresh',
          child: const Icon(Icons.refresh),
        ),
      );
    }
  }

  // Reusable function for Dropdown creation
  Widget _buildDropdown({
    required String label,
    required List<String> items,
    required String selectedItem,
    required ValueChanged<String?> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: SizedBox(
        width: 400,
        child: DropdownSearch<String>(
          popupProps: const PopupProps.menu(
            showSearchBox: true,
            searchFieldProps: TextFieldProps(),
            showSelectedItems: true,
          ),
          items: items,
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: const TextStyle(color: Colors.black),
            dropdownSearchDecoration: InputDecoration(
              labelText: label,
              labelStyle: const TextStyle(color: Colors.black, fontSize: 16),
              hintText: "Search $label",
              hintStyle: const TextStyle(color: Colors.black),
              floatingLabelStyle: const TextStyle(color: Colors.black),
              enabledBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: ColorManager.primaryColor),
              ),
              focusedBorder: const OutlineInputBorder(
                borderSide: BorderSide(color: ColorManager.primaryColor),
              ),
            ),
          ),
          onChanged: onChanged,
          selectedItem: selectedItem,
        ),
      ),
    );
  }

  String capitalizeFirstLetter(String input) {
    final Map<String, String> directionMap = {
      "northeast": "NE",
      "northwest": "NW",
      "southeast": "SE",
      "southwest": "SW",
    };

    return directionMap[input.toLowerCase()] ??
        (input.isNotEmpty
            ? input[0].toUpperCase() + input.substring(1)
            : input);
  }

  // Reusable function for Button creation
  Widget _buildActionButton({
    required String text,
    required VoidCallback onPressed,
    bool isDelete = false,
  }) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: isDelete
            ? ColorManager.alertColor
            : ColorManager.primaryColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      ),
      child: Text(text, style: const TextStyle(color: Colors.white)),
    );
  }

  Future<void> createDefaultPage({
    required String pageName,
    required String pageId,
    required bool isEnglish,
    required bool isHindi,
    bool isLevel4 = false,
  }) async {
    if (pageName == "Goods") {
      if (isEnglish) {
        await FirebaseGoodsPage.createDefaultPage(newPageName: pageId);
      }

      if (isHindi) {
        await FirebaseGoodsPage.createHindiDefaultPage(newPageName: pageId);
      }
    }

    if (pageName == "Services" && !isLevel4) {
      if (isEnglish) {
        await FirebaseServicesPage.createDefaultPage(newPageName: pageId);
      }
      if (isHindi) {
        await FirebaseServicesPage.createHindiDefaultPage(newPageName: pageId);
      }
    }
    if (pageName == "Stores") {
      if (isEnglish) {
        await FirebaseStoresPage.createDefaultPage(newPageName: pageId);
      }
      if (isHindi) {
        await FirebaseStoresPage.createHindiDefaultPage(newPageName: pageId);
      }
    }

    if (pageName == "Sourcing") {
      if (isEnglish) {
        await FirebaseSourcingPage.createDefaultPage(newPageName: pageId);
      }
      if (isHindi) {
        await FirebaseSourcingPage.createHindiDefaultPage(newPageName: pageId);
      }
    }

    if (pageName == "Personal") {
      if (isEnglish) {
        await FirebasePersonalPage.createDefaultPage(newPageName: pageId);
      }
      if (isHindi) {
        await FirebasePersonalPage.createHindiDefaultPage(newPageName: pageId);
      }
    }
    if (pageName == "Professional") {
      if (isEnglish) {
        await FirebaseProfessionalPage.createDefaultPage(newPageName: pageId);
      }
      if (isHindi) {
        await FirebaseProfessionalPage.createHindiDefaultPage(
          newPageName: pageId,
        );
      }
    }
    if (pageName == "Search") {
      if (isEnglish) {
        await FirebaseSearchPage.createDefaultPage(newPageName: pageId);
      }
      if (isHindi) {
        await FirebaseSearchPage.createHindiDefaultPage(newPageName: pageId);
      }
    }
    if (pageName == "Support") {
      if (isEnglish) {
        await FirebaseSupportPage.createDefaultPage(newPageName: pageId);
      }
      if (isHindi) {
        await FirebaseSupportPage.createHindiDefaultPage(newPageName: pageId);
      }
    }
    if (pageName == "Categories") {
      if (isEnglish) {
        await FirebaseCategoriesPage.createDefaultPage(newPageName: pageId);
      }
      if (isHindi) {
        await FirebaseCategoriesPage.createHindiDefaultPage(
          newPageName: pageId,
        );
      }
    }
    if (pageName == "Home") {
      if (isEnglish) {
        await FirebaseHomePage.createDefaultPage(newPageName: pageId);
      }
      if (isHindi) {
        await FirebaseHomePage.createHindiDefaultPage(newPageName: pageId);
      }
    }

    if (isLevel4) {
      if (isEnglish) {
        await FirebaseServicesL4Page.createDefaultPage(newPageName: pageId);
      }

      if (isHindi) {
        await FirebaseServicesL4Page.createHindiDefaultPage(
          newPageName: pageId,
        );
      }
    }

    if (pageName == "Products") {
      if (isEnglish) {
        await FirebaseProductsPage.createDefaultPage(newPageName: pageId);
      }
      if (isHindi) {
        await FirebaseProductsPage.createHindiDefaultPage(newPageName: pageId);
      }
    }
    if (pageName == "Markets") {
      if (isEnglish) {
        await FirebaseMarketsPage.createDefaultPage(newPageName: pageId);
      }

      if (isHindi) {
        await FirebaseMarketsPage.createHindiDefaultPage(newPageName: pageId);
      }
    }
    if (pageName == "Places") {
      if (isEnglish) {
        await FirebasePlacesPage.createDefaultPage(newPageName: pageId);
      }
      if (isHindi) {
        await FirebasePlacesPage.createHindiDefaultPage(newPageName: pageId);
      }
    }
  }
}
