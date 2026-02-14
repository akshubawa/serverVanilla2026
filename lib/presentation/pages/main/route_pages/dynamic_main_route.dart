import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/data/firebase/admin/settings/firebase_settings.dart';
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
import 'package:servervanilla2026/data/firebase/main/firebase_routes.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/main/page/page_model.dart';
import 'package:servervanilla2026/domain/models/main/section/section_model.dart';
import 'package:servervanilla2026/domain/models/user/posts/post_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/user/posts/posts_provider.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/presentation/globalwidgets/app_menu/route_nav_bar.dart';
import 'package:servervanilla2026/presentation/globalwidgets/chat_dialog/chat_dialog.dart';
import 'package:servervanilla2026/presentation/globalwidgets/drawer/route_drawer.dart';
import 'package:servervanilla2026/presentation/globalwidgets/featured/feature.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/widgets/landing_hero_section.dart';

class DynamicRoute extends ConsumerStatefulWidget {
  const DynamicRoute({
    super.key,
    required this.mainDocumentId,
    required this.subRoutesDocumentId,
    this.subSubRouteId = "",
    this.subRoute3 = "",
    this.subRoute4 = "",
    this.subRoute5 = "",
    this.searchText = "",
    this.fetchDirectionColonies = false,
    this.showBlocks = false,
    this.isLevel4 = false,
  });

  final String mainDocumentId;
  final String subRoutesDocumentId;
  final String subSubRouteId;
  final String subRoute3;
  final String subRoute4;
  final String subRoute5;
  final bool fetchDirectionColonies;
  final bool showBlocks;
  final String searchText;
  final bool isLevel4;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _DynamicRouteState();
}

class _DynamicRouteState extends ConsumerState<DynamicRoute> {
  final FocusNode _focusNode = FocusNode();
  UserData? myUserData;
  bool isAnonymous = true;
  bool isLoadingPage = true;
  bool isContentLoading = true;
  PageData? homepageDetails;
  String headline = "";
  String subheadline = "";
  String heroRoleId = "";
  String otherUserDataId = "";
  String searchHintText = "";
  String featuredCardMainHeading = "";
  String featuredCardMainSubheading = "";
  List<Map<String, dynamic>> allPosts = [];
  List<Map<String, dynamic>> menuItems = [];
  List<Map<String, dynamic>> featuredBoxes = [];
  List<PostModel> allFeaturedPosts = [];
  List<Map<String, dynamic>> promptsList = [];
  List<Map<String, dynamic>> trySayingCardDetailsList = [];
  List<Map<String, dynamic>> drawerItems = [
    {'buttonText': 'Home', 'url': '/', 'position': 0},
  ];

  List<Map<String, dynamic>> fetchedMenuItems = [];

  List<Map<String, dynamic>> searchDrawer = [];

  String anonymousUserDataId = "";
  String chatBoxImage = "";
  String chatStartText = "What can we help you with ?";

  String selectedSection = "";
  String selectedSectionId = "";
  String myUserDataId = "";
  String currentLanguage = "en";

  List<PostModel> posts = [];
  String otherUserProfilePic = "";
  String otherUsername = "";
  UserData? otherUserData;
  bool showAppHome = true;

  Future<void> getMyUserData() async {
    try {
      if (FirebaseAuth.instance.currentUser != null) {
        if (!FirebaseAuth.instance.currentUser!.isAnonymous) {
          String selectedUserDataId = ref.read(getCurrentUserDataIdProvider);

          if (selectedUserDataId.isNotEmpty) {
            myUserData = await ref.read(
              getUserDataUsingDataIdProvider(
                userDataId: selectedUserDataId,
              ).future,
            );
          } else {
            myUserData = await ref.read(
              getUserDataUsingUserIdProvider(
                userId: FirebaseAuth.instance.currentUser!.uid,
              ).future,
            );
          }
          if (myUserData != null) {
            myUserDataId = myUserData!.userDataId;
          }
          isAnonymous = false;
        }
      }
    } catch (e) {
      print("An error on home ${e.toString()}");
    }
    isLoadingPage = false;
    showAppHome = await FirebaseSettings.checkAppHomeShow();
    setState(() {});
  }

  @override
  void initState() {
    fetchMenuItems();
    getMyUserData();
    super.initState();
  }

  Future<void> fetchMenuItems() async {
    currentLanguage = await ref.read(getLanguageCodeProvider.future);

    try {
      if (widget.subRoutesDocumentId.isEmpty) {
        fetchedMenuItems = await FirebaseRoutes.getMenuSubPages(
          page: widget.mainDocumentId,
        );
        fetchedMenuItems = fetchedMenuItems
            .where(
              (item) =>
                  item['position'] != -1 &&
                  item['position'] != 99 &&
                  item['position'] != null,
            )
            .toList();

        fetchedMenuItems.sort((a, b) {
          int posA = a['position'] as int;
          int posB = b['position'] as int;
          return posA.compareTo(posB);
        });

        if (fetchedMenuItems.isNotEmpty) {
          setState(() {
            selectedSection = fetchedMenuItems.first['pageName'];
            selectedSectionId = fetchedMenuItems.first["pageID"];
            menuItems = fetchedMenuItems;
          });
        }
      }

      // List<Map<String, dynamic>> fetchedMenuItems = [];
      if (widget.subRoutesDocumentId.isNotEmpty) {
        if (widget.subSubRouteId.isEmpty) {
          fetchedMenuItems = await FirebaseRoutes.getRouteMenuSubRoutes(
            page: widget.mainDocumentId,
            subRoute: widget.subRoutesDocumentId,
          );
          fetchedMenuItems = fetchedMenuItems
              .where(
                (item) =>
                    item['position'] != -1 &&
                    item['position'] != 99 &&
                    item['position'] != null,
              )
              .toList();

          fetchedMenuItems.sort((a, b) {
            int posA = a['position'] as int;
            int posB = b['position'] as int;
            return posA.compareTo(posB);
          });
          setState(() {
            selectedSection = fetchedMenuItems.first['pageName'];
            selectedSectionId = fetchedMenuItems.first["pageID"];
            menuItems = fetchedMenuItems;
          });
        }
        if (widget.subSubRouteId.isNotEmpty) {
          if (widget.subRoute3.isEmpty) {
            fetchedMenuItems = await FirebaseRoutes.getSubSubRouteMenuSubRoutes(
              subSubRoute: widget.subSubRouteId,
              page: widget.mainDocumentId,
              subRoute: widget.subRoutesDocumentId,
            );
            fetchedMenuItems = fetchedMenuItems
                .where(
                  (item) =>
                      item['position'] != -1 &&
                      item['position'] != 99 &&
                      item['position'] != null,
                )
                .toList();

            fetchedMenuItems.sort((a, b) {
              int posA = a['position'] as int;
              int posB = b['position'] as int;
              return posA.compareTo(posB);
            });
            setState(() {
              selectedSection = fetchedMenuItems.first['pageName'];
              selectedSectionId = fetchedMenuItems.first["pageID"];
              menuItems = fetchedMenuItems;
            });
          }

          if (widget.subRoute3.isNotEmpty) {
            if (widget.subRoute4.isEmpty) {
              fetchedMenuItems = await FirebaseRoutes.getSubRoute3MenuSubRoutes(
                subSubRoute: widget.subSubRouteId,
                page: widget.mainDocumentId,
                subRoute: widget.subRoutesDocumentId,
                subRoute3: widget.subRoute3,
              );
              fetchedMenuItems = fetchedMenuItems
                  .where(
                    (item) =>
                        item['position'] != -1 &&
                        item['position'] != 99 &&
                        item['position'] != null,
                  )
                  .toList();

              fetchedMenuItems.sort((a, b) {
                int posA = a['position'] as int;
                int posB = b['position'] as int;
                return posA.compareTo(posB);
              });
              setState(() {
                selectedSection = fetchedMenuItems.first['pageName'];
                selectedSectionId = fetchedMenuItems.first["pageID"];
                menuItems = fetchedMenuItems;
              });
            }
            if (widget.subRoute4.isNotEmpty) {
              fetchedMenuItems = await FirebaseRoutes.getSubRoute4MenuSubRoutes(
                subSubRoute: widget.subSubRouteId,
                page: widget.mainDocumentId,
                subRoute: widget.subRoutesDocumentId,
                subRoute3: widget.subRoute3,
                subRoute4: widget.subRoute4,
              );
              fetchedMenuItems = fetchedMenuItems
                  .where(
                    (item) =>
                        item['position'] != -1 &&
                        item['position'] != 99 &&
                        item['position'] != null,
                  )
                  .toList();

              fetchedMenuItems.sort((a, b) {
                int posA = a['position'] as int;
                int posB = b['position'] as int;
                return posA.compareTo(posB);
              });
              setState(() {
                selectedSection = fetchedMenuItems.first['pageName'];
                selectedSectionId = fetchedMenuItems.first["pageID"];
                menuItems = fetchedMenuItems;
              });
            }
          }
        }
      }

      if (widget.mainDocumentId.isNotEmpty &&
          widget.subRoutesDocumentId.isEmpty) {
        List<Map<String, dynamic>> drawer =
            await FirebaseRoutes.getRouteForDrawer(
              routeName: widget.mainDocumentId,
            );

        searchDrawer = drawer.where((item) {
          int pos = (item['position'] is int)
              ? item['position']
              : int.tryParse(item['position'] ?? '0') ?? 0;

          return pos != -1;
        }).toList();
        for (var item in drawer) {
          if (item['buttonText'] != 'Null') {
            drawerItems.add(item);
          }
        }

        drawerItems = drawerItems
            .where(
              (item) =>
                  item['position'] != -1 &&
                  item['position'] != 99 &&
                  item['position'] != null,
            )
            .toList();

        drawerItems.sort((a, b) {
          int posA = a['position'] as int;
          int posB = b['position'] as int;
          return posA.compareTo(posB);
        });
      }

      if (widget.subRoutesDocumentId.isNotEmpty &&
          widget.subSubRouteId.isEmpty) {
        List<Map<String, dynamic>> drawer =
            await FirebaseRoutes.getSubSubRouteForDrawer(
              routeName: widget.mainDocumentId,
              subRoute: widget.subRoutesDocumentId,
            );

        searchDrawer = drawer.where((item) {
          int pos = (item['position'] is int)
              ? item['position']
              : int.tryParse(item['position'] ?? '0') ?? 0;

          return pos != -1;
        }).toList();
        for (var item in drawer) {
          if (item['buttonText'] != 'Null') {
            drawerItems.add(item);
          }
        }

        drawerItems = drawerItems
            .where(
              (item) =>
                  item['position'] != -1 &&
                  item['position'] != 99 &&
                  item['position'] != null,
            )
            .toList();

        drawerItems.sort((a, b) {
          int posA = a['position'] as int;
          int posB = b['position'] as int;
          return posA.compareTo(posB);
        });
      }
      if (widget.subSubRouteId.isNotEmpty && widget.subRoute3.isEmpty) {
        List<Map<String, dynamic>> drawer =
            await FirebaseRoutes.getSubRoute3ForDrawer(
              routeName: widget.mainDocumentId,
              subRoute: widget.subRoutesDocumentId,
              subsubRoute: widget.subSubRouteId,
            );

        searchDrawer = drawer.where((item) {
          int pos = (item['position'] is int)
              ? item['position']
              : int.tryParse(item['position'] ?? '0') ?? 0;

          return pos != -1;
        }).toList();

        for (var item in drawer) {
          if (item['buttonText'] != 'Null') {
            drawerItems.add(item);
          }
        }

        drawerItems = drawerItems
            .where(
              (item) =>
                  item['position'] != -1 &&
                  item['position'] != 99 &&
                  item['position'] != null,
            )
            .toList();

        drawerItems.sort((a, b) {
          int posA = a['position'] as int;
          int posB = b['position'] as int;
          return posA.compareTo(posB);
        });
        // if (fetchedMenuItems.isNotEmpty) {
        //   }
      }

      if (widget.subRoute3.isNotEmpty && widget.subRoute4.isEmpty) {
        List<Map<String, dynamic>> drawer =
            await FirebaseRoutes.getSubRoute4ForDrawer(
              routeName: widget.mainDocumentId,
              subRoute: widget.subRoutesDocumentId,
              subsubRoute: widget.subSubRouteId,
              subRoute3: widget.subRoute3,
            );

        searchDrawer = drawer.where((item) {
          int pos = (item['position'] is int)
              ? item['position']
              : int.tryParse(item['position'] ?? '0') ?? 0;

          return pos != -1;
        }).toList();

        for (var item in drawer) {
          if (item['buttonText'] != 'Null') {
            drawerItems.add(item);
          }
        }

        drawerItems = drawerItems
            .where(
              (item) =>
                  item['position'] != -1 &&
                  item['position'] != 99 &&
                  item['position'] != null,
            )
            .toList();

        drawerItems.sort((a, b) {
          int posA = a['position'] as int;
          int posB = b['position'] as int;
          return posA.compareTo(posB);
        });
      }

      if (widget.subRoute4.isNotEmpty && widget.subRoute5.isEmpty) {
        List<Map<String, dynamic>> drawer =
            await FirebaseRoutes.getSubRoute5ForDrawer(
              routeName: widget.mainDocumentId,
              subRoute: widget.subRoutesDocumentId,
              subsubRoute: widget.subSubRouteId,
              subRoute3: widget.subRoute3,
              subRoute4: widget.subRoute4,
            );

        searchDrawer = drawer.where((item) {
          int pos = (item['position'] is int)
              ? item['position']
              : int.tryParse(item['position'] ?? '0') ?? 0;

          return pos != -1;
        }).toList();

        for (var item in drawer) {
          if (item['buttonText'] != 'Null') {
            drawerItems.add(item);
          }
        }

        drawerItems = drawerItems
            .where(
              (item) =>
                  item['position'] != -1 &&
                  item['position'] != 99 &&
                  item['position'] != null,
            )
            .toList();

        drawerItems.sort((a, b) {
          int posA = a['position'] as int;
          int posB = b['position'] as int;
          return posA.compareTo(posB);
        });
      }

      await fetchHomePageDetails(
        sectionName: selectedSection,
        sectionId: selectedSectionId,
        language: currentLanguage,
      );

      setState(() {
        isContentLoading = false;
      });
    } catch (e) {
      setState(() {
        isContentLoading = false;
      });
      print('Error fetching menu items: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    if (isLoadingPage) {
      return const Scaffold(
        resizeToAvoidBottomInset: false,
        body: Center(child: CircularProgressIndicator()),
      );
    } else {
      return Scaffold(
        appBar: RouteNavBar(
          screenWidth: screenWidth,
          menuItems: menuItems,
          selectedSection: selectedSection,
          onTapMenu: (selected) async {
            String getPageID(String pageName) {
              return menuItems
                      .firstWhere(
                        (page) => page['pageName'] == pageName,
                        orElse: () => {},
                      )
                      .containsKey('pageID')
                  ? menuItems.firstWhere(
                      (page) => page['pageName'] == pageName,
                    )['pageID']
                  : "";
            }

            String pageID = getPageID(selected);
            await fetchHomePageDetails(
              sectionName: selected,
              sectionId: pageID,
              language: currentLanguage,
            );

            setState(() {
              selectedSection = selected;
              selectedSectionId = pageID;
            });
          },
          onLanguageMenu: (String selectedLanguage) async {
            await fetchHomePageDetails(
              sectionName: selectedSection,
              sectionId: selectedSectionId,
              language: selectedLanguage,
            );

            currentLanguage = selectedLanguage;
            setState(() {});
          },
        ),
        endDrawer: RouteDrawer(
          agentsRoute: '/agentcentralhome',
          screenHeight: screenHeight,
          screenWidth: screenWidth,
          buttonData: drawerItems,
          showBlocks: widget.showBlocks,
          showCities: false,
          searchDrawer: searchDrawer,
          colonyName: showAppHome
              ? widget.subRoute3.isNotEmpty
                    ? widget.subRoute3
                    : widget.subRoutesDocumentId.isNotEmpty
                    ? widget.subRoutesDocumentId
                    : widget.mainDocumentId
              : widget.searchText,
        ),
        body: SizedBox(
          width: screenWidth,
          height: screenHeight,
          child: SingleChildScrollView(
            primary: true,
            child: Column(
              children: [
                SizedBox(height: screenWidth < 900 ? 20 : 60),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                      color: ColorManager.sourcingLight,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          offset: const Offset(0, 1),
                          blurRadius: 2,
                          color: Colors.black.withOpacity(0.5),
                          inset: true,
                        ),
                      ],
                    ),
                    width: screenWidth > 700 ? screenWidth / 1.3 : null,
                    child: Padding(
                      padding: const EdgeInsets.all(40.0),
                      child: Column(
                        children: [
                          SizedBox(
                            width: screenWidth < 900 ? 500 : 900,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  headline,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: ColorManager.vanillaPrimary,
                                      fontSize: screenWidth < 900 ? 24 : 32,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: screenWidth < 900 ? 500 : 900,
                            child: Center(
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Text(
                                  subheadline,
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.raleway(
                                    textStyle: TextStyle(
                                      color: ColorManager.vanillaTextColor,
                                      fontSize: screenWidth < 900 ? 14 : 20,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: LandingHeroSection(
                              headLine: headline,
                              subHeadLine: subheadline,
                              heroRoleId: heroRoleId,
                              screenWidth: screenWidth,
                              focusNode: _focusNode,
                              searchTextHint: searchHintText,
                              otherUserDataId: otherUserDataId,
                              anonymousUserDataId: anonymousUserDataId,
                              myUserData: myUserData,
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
                SizedBox(
                  width: screenWidth < 900 ? 500 : 900,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        featuredCardMainHeading,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.raleway(
                          textStyle: TextStyle(
                            color: ColorManager.vanillaPrimary,
                            fontSize: screenWidth < 900 ? 24 : 32,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  width: screenWidth < 900 ? 500 : 900,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        featuredCardMainSubheading,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.raleway(
                          textStyle: TextStyle(
                            color: ColorManager.vanillaTextColor,
                            fontSize: screenWidth < 900 ? 14 : 20,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: screenWidth < 900 ? 40 : 80),
                SizedBox(
                  width: screenWidth > 900 ? screenWidth / 1.21 : null,
                  child: ListView.builder(
                    itemCount: (homepageDetails?.allFeatured ?? []).length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (context, index) {
                      final SectionData? card =
                          homepageDetails?.allFeatured[index];
                      return Padding(
                        padding: const EdgeInsets.all(32.0),
                        child: Features(
                          heading: card?.cardTop ?? '',
                          subheading: card?.cardTitle ?? '',
                          text: card?.cardSubtitle ?? '',
                          linkText: card?.cardButtonText ?? '',
                          link: card?.cardButtonRoute ?? '',
                          isflip: index % 2 == 1,
                          imageLink: card?.cardImage ?? '',
                          screenWidth: screenWidth,
                          myUserData: myUserData,
                          roleId: card?.roleId ?? '',
                          startChatText: card?.startChatText ?? '',
                          anonymousUserDataId: anonymousUserDataId,
                          otherUserDataId: card!.userDataId.isEmpty
                              ? otherUserDataId
                              : card.userDataId,
                          myUserDataId: myUserDataId,
                          posts: posts,
                          otherUserName: otherUsername,
                          otherUserProfilePic: otherUserProfilePic,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 60),
              ],
            ),
          ),
        ),
        floatingActionButton: SizedBox(
          height: 140,
          width: 130,
          child: FloatingActionButton(
            hoverElevation: 0,
            hoverColor: Colors.transparent,
            elevation: 0,
            onPressed: () => showDialog(
              context: (context),
              builder: (context) => ChatDialog(
                otherUserDataId: otherUserDataId,
                myUserDataId: anonymousUserDataId,
                startText: chatStartText,
              ),
            ),
            backgroundColor: Colors.transparent,
            child: chatBoxImage.isEmpty
                ? const CircularProgressIndicator()
                : Container(
                    width: 160,
                    height: 160,
                    decoration: BoxDecoration(
                      shape: BoxShape.rectangle,
                      image: DecorationImage(
                        image: NetworkImage(chatBoxImage),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
          ),
        ),
      );
    }
  }

  Future<void> fetchHomePageDetails({
    required String sectionName,
    required String sectionId,
    required String language,
  }) async {
    if (sectionName == "Goods") {
      if (language == "en") {
        homepageDetails = await FirebaseGoodsPage.fetchGoodsPageData(
          pageID: sectionId,
        );
      }
      if (language == "hi") {
        homepageDetails = await FirebaseGoodsPage.fetchHindiGoodsPageData(
          pageID: sectionId,
        );
      }
    } else if (sectionName == "Sourcing") {
      if (language == "en") {
        homepageDetails = await FirebaseSourcingPage.fetchSourcingPageData(
          pageID: sectionId,
        );
      }
      if (language == "hi") {
        homepageDetails = await FirebaseSourcingPage.fetchHindiSourcingPageData(
          pageID: sectionId,
        );
      }
    } else if (sectionName == "Home") {
      if (language == "en") {
        homepageDetails = await FirebaseHomePage.fetchPageData(
          pageID: sectionId,
        );
      }
      if (language == "hi") {
        homepageDetails = await FirebaseHomePage.fetchHindiPageData(
          pageID: sectionId,
        );
      }
    } else if (sectionName == "Personal") {
      if (language == "en") {
        homepageDetails = await FirebasePersonalPage.fetchPersonalPageData(
          pageID: sectionId,
        );
      }
      if (language == "hi") {
        homepageDetails = await FirebasePersonalPage.fetchHindiPersonalPageData(
          pageID: sectionId,
        );
      }
    } else if (sectionName == "Professional") {
      if (language == "en") {
        homepageDetails =
            await FirebaseProfessionalPage.fetchProfessionalPageData(
              pageID: sectionId,
            );
      }
      if (language == "hi") {
        homepageDetails =
            await FirebaseProfessionalPage.fetchHindiProfessionalPageData(
              pageID: sectionId,
            );
      }
    } else if (sectionName == "Search") {
      if (language == "en") {
        homepageDetails = await FirebaseSearchPage.fetchSearchPageData(
          pageID: sectionId,
        );
      }
      if (language == "hi") {
        homepageDetails = await FirebaseSearchPage.fetchHindiSearchPageData(
          pageID: sectionId,
        );
      }
    } else if (sectionName == "Support") {
      if (language == "en") {
        homepageDetails = await FirebaseSupportPage.fetchSupportPageData(
          pageID: sectionId,
        );
      }
      if (language == "hi") {
        homepageDetails = await FirebaseSupportPage.fetchHindiSupportPageData(
          pageID: sectionId,
        );
      }
    } else if (sectionName == "Products") {
      if (language == "en") {
        homepageDetails = await FirebaseProductsPage.fetchPageData(
          pageID: sectionId,
        );
      }
      if (language == "hi") {
        homepageDetails = await FirebaseProductsPage.fetchHindiProductsPageData(
          pageID: sectionId,
        );
      }
    } else if (sectionName == "Categories") {
      if (language == "en") {
        homepageDetails = await FirebaseCategoriesPage.fetchCategoriesPageData(
          pageID: sectionId,
        );
      }
      if (language == "hi") {
        homepageDetails =
            await FirebaseCategoriesPage.fetchHindiCategoriesPageData(
              pageID: sectionId,
            );
      }
    } else if (widget.isLevel4) {
      if (language == "en") {
        homepageDetails = await FirebaseServicesL4Page.fetchServicesL4PageData(
          pageID: sectionId,
        );
      }
      if (language == "hi") {
        homepageDetails =
            await FirebaseServicesL4Page.fetchHindiServicesL4PageData(
              pageID: sectionId,
            );
      }
    } else if (sectionName == "Services") {
      if (language == "en") {
        homepageDetails = await FirebaseServicesPage.fetchServicesPageData(
          pageID: sectionId,
        );
      }
      if (language == "hi") {
        homepageDetails = await FirebaseServicesPage.fetchHindiServicesPageData(
          pageID: sectionId,
        );
      }
    } else if (sectionName == "Markets") {
      if (language == "en") {
        homepageDetails = await FirebaseMarketsPage.fetchGoodsPageData(
          pageID: sectionId,
        );
      }
      if (language == "hi") {
        homepageDetails = await FirebaseMarketsPage.fetchHindiMarketsPageData(
          pageID: sectionId,
        );
      }
    } else if (sectionName == "Stores") {
      if (language == "en") {
        homepageDetails = await FirebaseStoresPage.fetchStoresPageData(
          pageID: sectionId,
        );
      }
      if (language == "hi") {
        homepageDetails = await FirebaseStoresPage.fetchHindiStoresPageData(
          pageID: sectionId,
        );
      }
    } else if (sectionName == "Places") {
      if (language == "en") {
        homepageDetails = await FirebasePlacesPage.fetchPlacesPageData(
          pageID: sectionId,
        );
      }
      if (language == "hi") {
        homepageDetails = await FirebasePlacesPage.fetchHindiPlacesPageData(
          pageID: sectionId,
        );
      }
    } else {
      homepageDetails = await FirebaseHomePage.fetchPageData(pageID: sectionId);
    }

    if (homepageDetails != null) {
      chatBoxImage = homepageDetails!.chatBoxImage.isEmpty
          ? "https://firebasestorage.googleapis.com/v0/b/vanillainternet-e915e.appspot.com/o/assets%2F098ck_welcome.png?alt=media&token=7997802c-a04b-4bde-92a6-beae99807757"
          : homepageDetails!.chatBoxImage;
      if (homepageDetails!.chatStartText.isNotEmpty) {
        chatStartText = homepageDetails!.chatStartText;
      }
      headline = homepageDetails!.heroHeadline;
      subheadline = homepageDetails!.heroSubHeadline;
      otherUserDataId = homepageDetails!.heroUserDataId;
      anonymousUserDataId = homepageDetails!.anonymousUserDataId;
      searchHintText = homepageDetails!.heroSearchText;
      heroRoleId = homepageDetails!.heroRoleId;
      featuredCardMainHeading = homepageDetails!.featuredCardMainHeading;
      featuredCardMainSubheading = homepageDetails!.featuredCardMainSubheading;
    }
    posts = await ref.read(
      fetchPostsUserProvider(
        userDataId: otherUserDataId,
        language: language,
      ).future,
    );
    otherUserData = await FirebaseUserData.getUserDataUsingDataId(
      otherUserDataId,
    );
    if (otherUserData != null) {
      otherUserProfilePic = otherUserData!.userProfilePic;
      otherUsername = otherUserData!.userName;
    }
  }
}
