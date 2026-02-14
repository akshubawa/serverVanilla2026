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
import 'package:servervanilla2026/data/firebase/main/cms/firebase_home_supply.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_markets_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_places_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_products_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_services_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_sourcing_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_support_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_support_supply.dart';
import 'package:servervanilla2026/data/firebase/main/firebase_routes.dart';
import 'package:servervanilla2026/data/firebase/main/firebase_supply_routes.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/main/page/page_model.dart';
import 'package:servervanilla2026/domain/models/user/posts/post_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/user/posts/posts_provider.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/presentation/globalwidgets/app_menu/route_nav_bar.dart';
import 'package:servervanilla2026/presentation/globalwidgets/chat_dialog/chat_dialog.dart';
import 'package:servervanilla2026/presentation/globalwidgets/drawer/route_drawer.dart';
import 'package:servervanilla2026/presentation/globalwidgets/featured/feature.dart';
import 'package:servervanilla2026/presentation/pages/main/route_pages/widgets/landing_hero_section.dart';

class SupplyHomePage extends ConsumerStatefulWidget {
  const SupplyHomePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SupplyHomePageState();
}

class _SupplyHomePageState extends ConsumerState<SupplyHomePage> {
  final FocusNode _focusNode = FocusNode();
  PageData? homepageDetails;
  String headline = "";
  String subheadline = "";
  String heroRoleId = "";
  String otherUserDataId = "";
  String searchHintText = "";
  String featuredCardMainHeading = "";
  String featuredCardMainSubheading = "";
  UserData? myUserData;
  bool isAnonymous = true;
  bool isLoadingPage = false;
  List<Map<String, dynamic>> menuItems = [];
  List<Map<String, dynamic>> drawerItems = [];
  String currentLanguage = "en";

  String myUserDataId = "";
  String selectedSection = "";
  String selectedSectionId = "";
  String anonymousUserDataId = "";
  String chatBoxImage = "";
  String chatStartText = "What can we help you with ?";
  List<Map<String, dynamic>> searchDrawer = [];
  List<PostModel> posts = [];
  String otherUserProfilePic = "";
  String otherUsername = "";
  UserData? otherUserData;

  @override
  void initState() {
    fetchHero();
    getMyUserData();
    super.initState();
  }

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
    setState(() {});
  }

  void fetchHero() async {
    try {
      String currentPage = "supplyHome";

      currentLanguage = await ref.read(getLanguageCodeProvider.future);
      // bool showAppHome = await FirebaseSettings.checkAppHomeShow();

      // if (currentUrl.contains('local')) {
      //   currentPage = "appHomeSutras";
      // }

      List<Map<String, dynamic>> fetchedMenuItems =
          await FirebaseSupplyRoutes.getMenuSubPages(page: currentPage);
      List<Map<String, dynamic>> drawer = [];
      // if (showAppHome) {
      //   drawer = await FirebaseSupplyRoutes.getRouteForDrawer(routeName: currentPage);
      // } else {
      // }
      drawer = await FirebaseSupplyRoutes.getAllRoutesForDrawer();

      searchDrawer = drawer.where((item) {
        int pos = (item['position'] is int)
            ? item['position']
            : int.tryParse(item['position'] ?? '0') ?? 0;

        return pos != -1;
      }).toList();

      drawer = drawer.where((item) {
        int pos = (item['position'] is int)
            ? item['position']
            : int.tryParse(item['position'] ?? '0') ?? 0;

        return pos != -1 && pos != 99;
      }).toList();

      if (fetchedMenuItems.isNotEmpty) {
        setState(() {
          selectedSection = fetchedMenuItems.first['pageName'];
          selectedSectionId = fetchedMenuItems.first['pageID'];
          menuItems = fetchedMenuItems;
        });
      }

      drawer.sort((a, b) {
        int posA = (a['position'] is int)
            ? a['position']
            : int.tryParse(a['position'] ?? '0') ?? 0;
        int posB = (b['position'] is int)
            ? b['position']
            : int.tryParse(b['position'] ?? '0') ?? 0;
        return posA.compareTo(posB);
      });

      for (var item in drawer) {
        if (item['buttonText'] != 'Null') {
          drawerItems.add(item);
        }
      }

      await fetchHomePageDetails(
        sectionName: selectedSection,
        sectionId: selectedSectionId,
        language: currentLanguage,
      );
      setState(() {});
    } catch (e) {
      print("Error when fetching ${e.toString()}");
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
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
            language: currentLanguage,
            sectionId: pageID,
            sectionName: selected,
          );

          setState(() {
            selectedSection = selected;
            selectedSectionId = pageID;
          });
        },
        onLanguageMenu: (String selectedLanguage) async {
          await fetchHomePageDetails(
            language: selectedLanguage,
            sectionId: selectedSectionId,
            sectionName: selectedSection,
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
        showBlocks: false,
        showCities: true,
        searchDrawer: searchDrawer,
      ),
      resizeToAvoidBottomInset: false,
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
              SizedBox(height: screenWidth < 900 ? 40 : 40),
              SizedBox(
                width: screenWidth > 900 ? screenWidth / 1.21 : null,
                child: ListView.builder(
                  itemCount: (homepageDetails?.allFeatured ?? []).length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    final card = homepageDetails?.allFeatured[index];
                    return Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Features(
                        heading: card?.cardTop ?? '',
                        subheading: card?.cardTitle ?? '',
                        text: card?.cardSubtitle ?? '',
                        linkText: card?.cardButtonText ?? '',
                        link: card?.cardButtonRoute ?? '',
                        isflip: index % 2 == 1,
                        startChatText: card?.startChatText ?? '',
                        imageLink: card?.cardImage ?? '',
                        screenWidth: screenWidth,
                        roleId: card?.roleId ?? '',
                        anonymousUserDataId: anonymousUserDataId,
                        myUserData: myUserData,
                        posts: posts,
                        otherUserDataId: card!.userDataId.isEmpty
                            ? otherUserDataId
                            : card.userDataId,
                        myUserDataId: myUserDataId,
                        otherUserProfilePic: otherUserProfilePic,
                        otherUserName: otherUsername,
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

  Future<void> fetchHomePageDetails({
    required String sectionName,
    required String sectionId,
    required String language,
  }) async {
    if (sectionName == "Home") {
      if (language == "en") {
        homepageDetails = await FirebaseHomeSupplyPage.fetchPageData(
          pageID: sectionId,
        );
      }
      if (language == "hi") {
        homepageDetails = await FirebaseHomeSupplyPage.fetchHindiPageData(
          pageID: sectionId,
        );
      }
    } else if (sectionName == "Support") {
      if (language == "en") {
        homepageDetails = await FirebaseSupportSupplyPage.fetchPageData(
          pageID: sectionId,
        );
      }
      if (language == "hi") {
        homepageDetails = await FirebaseSupportSupplyPage.fetchPageData(
          pageID: sectionId,
        );
      }
    } else {
      homepageDetails = await FirebaseHomeSupplyPage.fetchPageData(
        pageID: sectionId,
      );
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
