import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/data/firebase/admin/settings/firebase_settings.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_categories_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_customer_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_electrician_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_goods_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_home_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_markets_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_places_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_products_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_retailer_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_services_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_sourcing_page.dart';
import 'package:servervanilla2026/data/firebase/main/cms/firebase_support_page.dart';
import 'package:servervanilla2026/data/firebase/main/firebase_routes.dart';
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

class SectionHomePage extends ConsumerStatefulWidget {
  const SectionHomePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _SectionHomePageState();
}

class _SectionHomePageState extends ConsumerState<SectionHomePage> {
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
      String currentPage = "appHome";

      currentLanguage = await ref.read(getLanguageCodeProvider.future);
      bool showAppHome = await FirebaseSettings.checkAppHomeShow();

      // if (currentUrl.contains('local')) {
      //   currentPage = "appHomeSutras";
      // }

      List<Map<String, dynamic>> fetchedMenuItems =
          await FirebaseRoutes.getMenuSubPages(page: currentPage);
      List<Map<String, dynamic>> drawer = [];
      if (showAppHome) {
        drawer = await FirebaseRoutes.getRouteForDrawer(routeName: currentPage);
      } else {
        drawer = await FirebaseRoutes.getAllRoutesForDrawer();
      }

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

      if (selectedSection == "Customer") {
        if (currentLanguage == "en") {
          homepageDetails = await FirebaseCustomerPage.fetchCustomerPageData(
            pageID: selectedSectionId,
          );
        }
        if (currentLanguage == "hi") {
          homepageDetails =
              await FirebaseCustomerPage.fetchHindiCustomerPageData(
                pageID: selectedSectionId,
              );
        }
      } else if (selectedSection == "Retailer") {
        if (currentLanguage == "en") {
          homepageDetails = await FirebaseRetailerPage.fetchRetailerPageData(
            pageID: selectedSectionId,
          );
        }
        if (currentLanguage == "hi") {
          homepageDetails =
              await FirebaseRetailerPage.fetchHindiRetailerPageData(
                pageID: selectedSectionId,
              );
        }
      } else if (selectedSection == "Electrician") {
        if (currentLanguage == "en") {
          homepageDetails = await FirebaseElectricianPage.fetchElectricianPageData(
            pageID: selectedSectionId,
          );
        }
        if (currentLanguage == "hi") {
          homepageDetails =
              await FirebaseElectricianPage.fetchHindiElectricianPageData(
                pageID: selectedSectionId,
              );
        }
      } else if (selectedSection == "Support") {
        if (currentLanguage == "en") {
          homepageDetails = await FirebaseSupportPage.fetchSupportPageData(
            pageID: selectedSectionId,
          );
        }
        if (currentLanguage == "hi") {
          homepageDetails = await FirebaseSupportPage.fetchHindiSupportPageData(
            pageID: selectedSectionId,
          );
        }
      } 
      else {
        homepageDetails = await FirebaseHomePage.fetchPageData(
          pageID: selectedSectionId,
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
        heroRoleId = homepageDetails!.heroRoleId;
        otherUserDataId = homepageDetails!.heroUserDataId;
        anonymousUserDataId = homepageDetails!.anonymousUserDataId;
        searchHintText = homepageDetails!.heroSearchText;
        featuredCardMainHeading = homepageDetails!.featuredCardMainHeading;
        featuredCardMainSubheading =
            homepageDetails!.featuredCardMainSubheading;
        setState(() {});
      }

      // posts = await ref.read(
      //   fetchPostsUserProvider(
      //     userDataId: otherUserDataId,
      //     language: currentLanguage,
      //   ).future,
      // );
      otherUserData = await FirebaseUserData.getUserDataUsingDataId(
        otherUserDataId,
      );
      if (otherUserData != null) {
        otherUserProfilePic = otherUserData!.userProfilePic;
        otherUsername = otherUserData!.userName;
      }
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
          print("This is selected $selected");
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
          print("This is pageId $pageID");

          if (selectedSection == "Customer") {
        if (currentLanguage == "en") {
          homepageDetails = await FirebaseCustomerPage.fetchCustomerPageData(
            pageID: selectedSectionId,
          );
        }
        if (currentLanguage == "hi") {
          homepageDetails =
              await FirebaseCustomerPage.fetchHindiCustomerPageData(
                pageID: selectedSectionId,
              );
        }
      } else if (selectedSection == "Retailer") {
        if (currentLanguage == "en") {
          homepageDetails = await FirebaseRetailerPage.fetchRetailerPageData(
            pageID: selectedSectionId,
          );
        }
        if (currentLanguage == "hi") {
          homepageDetails =
              await FirebaseRetailerPage.fetchHindiRetailerPageData(
                pageID: selectedSectionId,
              );
        }
      } else if (selectedSection == "Electrician") {
        if (currentLanguage == "en") {
          homepageDetails = await FirebaseElectricianPage.fetchElectricianPageData(
            pageID: selectedSectionId,
          );
        }
        if (currentLanguage == "hi") {
          homepageDetails =
              await FirebaseElectricianPage.fetchHindiElectricianPageData(
                pageID: selectedSectionId,
              );
        }
      } else if (selected == "Goods") {
            if (currentLanguage == "en") {
              homepageDetails = await FirebaseGoodsPage.fetchGoodsPageData(
                pageID: pageID,
              );
            }
            if (currentLanguage == "hi") {
              homepageDetails = await FirebaseGoodsPage.fetchHindiGoodsPageData(
                pageID: pageID,
              );
            }
          } else if (selected == "Services") {
            if (currentLanguage == "en") {
              homepageDetails =
                  await FirebaseServicesPage.fetchServicesPageData(
                    pageID: pageID,
                  );
            }
            if (currentLanguage == "hi") {
              homepageDetails =
                  await FirebaseServicesPage.fetchHindiServicesPageData(
                    pageID: pageID,
                  );
            }
          } else if (selected == "Sourcing") {
            if (currentLanguage == "en") {
              homepageDetails =
                  await FirebaseSourcingPage.fetchSourcingPageData(
                    pageID: pageID,
                  );
            }
            if (currentLanguage == "hi") {
              homepageDetails =
                  await FirebaseSourcingPage.fetchHindiSourcingPageData(
                    pageID: pageID,
                  );
            }
          } else if (selected == "Support") {
            if (currentLanguage == "en") {
              homepageDetails = await FirebaseSupportPage.fetchSupportPageData(
                pageID: pageID,
              );
            }
            if (currentLanguage == "hi") {
              homepageDetails =
                  await FirebaseSupportPage.fetchHindiSupportPageData(
                    pageID: pageID,
                  );
            }
          } else if (selected == "Markets") {
            if (currentLanguage == "en") {
              homepageDetails = await FirebaseMarketsPage.fetchGoodsPageData(
                pageID: pageID,
              );
            }
            if (currentLanguage == "hi") {
              homepageDetails =
                  await FirebaseMarketsPage.fetchHindiMarketsPageData(
                    pageID: pageID,
                  );
            }
          } else if (selected == "Places") {
            if (currentLanguage == "en") {
              homepageDetails = await FirebasePlacesPage.fetchPlacesPageData(
                pageID: pageID,
              );
            }
            if (currentLanguage == "hi") {
              homepageDetails =
                  await FirebasePlacesPage.fetchHindiPlacesPageData(
                    pageID: pageID,
                  );
            }
          } else if (selected == "Products") {
            if (currentLanguage == "en") {
              homepageDetails = await FirebaseProductsPage.fetchPageData(
                pageID: pageID,
              );
            }
            if (currentLanguage == "hi") {
              homepageDetails =
                  await FirebaseProductsPage.fetchHindiProductsPageData(
                    pageID: pageID,
                  );
            }
          } else if (selected == "Categories") {
            if (currentLanguage == "en") {
              homepageDetails =
                  await FirebaseCategoriesPage.fetchCategoriesPageData(
                    pageID: pageID,
                  );
            }
            if (currentLanguage == "hi") {
              homepageDetails =
                  await FirebaseCategoriesPage.fetchHindiCategoriesPageData(
                    pageID: pageID,
                  );
            }
          } else {
            homepageDetails = await FirebaseHomePage.fetchPageData(
              pageID: pageID,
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
            heroRoleId = homepageDetails!.heroRoleId;
            otherUserDataId = homepageDetails!.heroUserDataId;
            anonymousUserDataId = homepageDetails!.anonymousUserDataId;
            searchHintText = homepageDetails!.heroSearchText;
            featuredCardMainHeading = homepageDetails!.featuredCardMainHeading;
            featuredCardMainSubheading =
                homepageDetails!.featuredCardMainSubheading;
            setState(() {});
          }
          // posts = await ref.read(
          //   fetchPostsUserProvider(
          //     userDataId: otherUserDataId,
          //     language: currentLanguage,
          //   ).future,
          // );
          otherUserData = await FirebaseUserData.getUserDataUsingDataId(
            otherUserDataId,
          );
          if (otherUserData != null) {
            otherUserProfilePic = otherUserData!.userProfilePic;
            otherUsername = otherUserData!.userName;
          }
          setState(() {
            selectedSection = selected;
            selectedSectionId = pageID;
          });
        },
        onLanguageMenu: (String selectedLanguage) async {
          if (selectedSection == "Customer") {
        if (currentLanguage == "en") {
          homepageDetails = await FirebaseCustomerPage.fetchCustomerPageData(
            pageID: selectedSectionId,
          );
        }
        if (currentLanguage == "hi") {
          homepageDetails =
              await FirebaseCustomerPage.fetchHindiCustomerPageData(
                pageID: selectedSectionId,
              );
        }
      } else if (selectedSection == "Retailer") {
        if (currentLanguage == "en") {
          homepageDetails = await FirebaseRetailerPage.fetchRetailerPageData(
            pageID: selectedSectionId,
          );
        }
        if (currentLanguage == "hi") {
          homepageDetails =
              await FirebaseRetailerPage.fetchHindiRetailerPageData(
                pageID: selectedSectionId,
              );
        }
      } else if (selectedSection == "Electrician") {
        if (currentLanguage == "en") {
          homepageDetails = await FirebaseElectricianPage.fetchElectricianPageData(
            pageID: selectedSectionId,
          );
        }
        if (currentLanguage == "hi") {
          homepageDetails =
              await FirebaseElectricianPage.fetchHindiElectricianPageData(
                pageID: selectedSectionId,
              );
        }
      } else
          if (selectedSection == "Goods") {
            if (selectedLanguage == "hi") {
              homepageDetails = await FirebaseGoodsPage.fetchHindiGoodsPageData(
                pageID: selectedSectionId,
              );
            } else {
              homepageDetails = await FirebaseGoodsPage.fetchGoodsPageData(
                pageID: selectedSectionId,
              );
            }
          } else if (selectedSection == "Sourcing") {
            if (selectedLanguage == "en") {
              homepageDetails =
                  await FirebaseSourcingPage.fetchSourcingPageData(
                    pageID: selectedSectionId,
                  );
            }
            if (selectedLanguage == "hi") {
              homepageDetails =
                  await FirebaseSourcingPage.fetchHindiSourcingPageData(
                    pageID: selectedSectionId,
                  );
            }
          } else if (selectedSection == "Support") {
            if (selectedLanguage == "en") {
              homepageDetails = await FirebaseSupportPage.fetchSupportPageData(
                pageID: selectedSectionId,
              );
            }
            if (selectedLanguage == "hi") {
              homepageDetails =
                  await FirebaseSupportPage.fetchHindiSupportPageData(
                    pageID: selectedSectionId,
                  );
            }
          } else if (selectedSection == "Services") {
            if (selectedLanguage == "en") {
              homepageDetails =
                  await FirebaseServicesPage.fetchServicesPageData(
                    pageID: selectedSectionId,
                  );
            }
            if (selectedLanguage == "hi") {
              homepageDetails =
                  await FirebaseServicesPage.fetchHindiServicesPageData(
                    pageID: selectedSectionId,
                  );
            }
          } else if (selectedSection == "Markets") {
            if (selectedLanguage == "en") {
              homepageDetails = await FirebaseMarketsPage.fetchGoodsPageData(
                pageID: selectedSectionId,
              );
            }
            if (selectedLanguage == "hi") {
              homepageDetails =
                  await FirebaseMarketsPage.fetchHindiMarketsPageData(
                    pageID: selectedSectionId,
                  );
            }
          } else if (selectedSection == "Places") {
            if (selectedLanguage == "en") {
              homepageDetails = await FirebasePlacesPage.fetchPlacesPageData(
                pageID: selectedSectionId,
              );
            }
            if (selectedLanguage == "hi") {
              homepageDetails =
                  await FirebasePlacesPage.fetchHindiPlacesPageData(
                    pageID: selectedSectionId,
                  );
            }
          } else if (selectedSection == "Products") {
            if (selectedLanguage == "en") {
              homepageDetails = await FirebaseProductsPage.fetchPageData(
                pageID: selectedSectionId,
              );
            }
            if (selectedLanguage == "hi") {
              homepageDetails =
                  await FirebaseProductsPage.fetchHindiProductsPageData(
                    pageID: selectedSectionId,
                  );
            }
          } else if (selectedSection == "Categories") {
            if (selectedLanguage == "en") {
              homepageDetails =
                  await FirebaseCategoriesPage.fetchCategoriesPageData(
                    pageID: selectedSectionId,
                  );
            }
            if (selectedLanguage == "hi") {
              homepageDetails =
                  await FirebaseCategoriesPage.fetchHindiCategoriesPageData(
                    pageID: selectedSectionId,
                  );
            }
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
            heroRoleId = homepageDetails!.heroRoleId;
            otherUserDataId = homepageDetails!.heroUserDataId;
            anonymousUserDataId = homepageDetails!.anonymousUserDataId;
            searchHintText = homepageDetails!.heroSearchText;
            featuredCardMainHeading = homepageDetails!.featuredCardMainHeading;
            featuredCardMainSubheading =
                homepageDetails!.featuredCardMainSubheading;
          }
          setState(() {});
          currentLanguage = selectedLanguage;
          // posts = await ref.read(
          //   fetchPostsUserProvider(
          //     userDataId: otherUserDataId,
          //     language: currentLanguage,
          //   ).future,
          // );
          otherUserData = await FirebaseUserData.getUserDataUsingDataId(
            otherUserDataId,
          );
          if (otherUserData != null) {
            otherUserProfilePic = otherUserData!.userProfilePic;
            otherUsername = otherUserData!.userName;
          }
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
}
