import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/admin/routes/firebase_admin_supplyroutes.dart';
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
import 'package:servervanilla2026/presentation/globalwidgets/drawer/route_drawer.dart';

class AddAdmninSupplyRoutes extends ConsumerStatefulWidget {
  const AddAdmninSupplyRoutes({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddAdmninSupplyRoutesState();
}

class _AddAdmninSupplyRoutesState extends ConsumerState<AddAdmninSupplyRoutes> {
  final List<String> suggestions = ["supply"];
  List<String> filteredSuggestions = [];
  final LayerLink _layerLink = LayerLink();
  bool showPopover = false;
  final TextEditingController _textEditingController = TextEditingController();
  final TextEditingController _routeEditingController = TextEditingController();
  String selectedOption = "Not Selected";
  String selectedSitePage1 = "Not Selected";
  String subPageId1 = "";
  String selectedSitePage2 = "Not Selected";
  String subPageId2 = "";
  String topRoute = "";
  String placesName = "";
  String lastSitePage1 = "";
  String lastSitePage2 = "";
  bool isAddingRoute = false;
  List<String> sitePages = [
    "sitePageSourcing",
    "sitePageSupport",
    "sitePageGoods",
    // "sitePageColonies",
    "sitePageServices",
    "sitePagePlaces",
    "sitePageMarkets",
    "sitePageStores",
    // "sitePageBlocks",
    "sitePageSupplyHome",
    "sitePageSupplySupport",
    // "sitePageFeatured",
    // "sitePageBrands",
    "sitePageProducts",

    // "sitePageTrending",
    // "sitePageFollowing",
    "sitePageCategories",
    "sitePageHome",
    "sitePageServicesL4",
    "sitePageSearch",

    "sitePagePersonal",
    "sitePageProfessional",
  ];

  @override
  void initState() {
    super.initState();
    filteredSuggestions = suggestions;
    _textEditingController.addListener(() {
      setState(() {
        filteredSuggestions = suggestions
            .where(
              (item) => item.toLowerCase().contains(
                _textEditingController.text.toLowerCase(),
              ),
            )
            .toList();
        showPopover =
            _textEditingController.text.isNotEmpty &&
            filteredSuggestions.isNotEmpty;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        title: const Text("Admin Add Supply Routes"),
        backgroundColor: ColorManager.primaryColor,
      ),
      body: SizedBox(
        height: screenHeight,
        width: screenWidth,
        child: Column(
          children: [
            // Main layout
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 300,
                      child: CompositedTransformTarget(
                        link: _layerLink,
                        child: TextField(
                          controller: _textEditingController,
                          onChanged: (text) {
                            selectedOption = "Not Selected";
                            _routeEditingController.text = "";
                            selectedOption = "Not Selected";
                            selectedSitePage1 = "Not Selected";
                            subPageId1 = "";
                            selectedSitePage2 = "Not Selected";
                            subPageId2 = "";
                            topRoute = "";
                            placesName = "";
                            lastSitePage1 = "";
                            lastSitePage2 = "";
                            setState(() {
                              topRoute = "/$text";
                              _routeEditingController.text = topRoute;
                            });
                          },
                          decoration: InputDecoration(
                            labelText: "Parent Route",
                            hintText: "Type to search...",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Popover suggestion list
            if (showPopover)
              SizedBox(
                width: 300,
                child: CompositedTransformFollower(
                  link: _layerLink,
                  showWhenUnlinked: false,
                  offset: const Offset(0, 56), // Position below TextField
                  child: Material(
                    elevation: 4,
                    borderRadius: BorderRadius.circular(8),
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: filteredSuggestions.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          title: Text(filteredSuggestions[index]),
                          onTap: () {
                            topRoute = "/${filteredSuggestions[index]}";
                            _routeEditingController.text =
                                "/${filteredSuggestions[index]}";
                            _textEditingController.text =
                                filteredSuggestions[index];
                            setState(() {
                              showPopover = false; // Hide popover
                            });
                          },
                        );
                      },
                    ),
                  ),
                ),
              ),

            if (_textEditingController.text == "places")
              Column(
                children: [
                  const Text(
                    "Select Category",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  DropdownButton<String>(
                    value: selectedOption,
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedOption = newValue!;
                        placesName = selectedOption.toLowerCase();
                        _routeEditingController.text =
                            "$topRoute/${selectedOption.toLowerCase()}";
                      });
                    },
                    items: <String>["Not Selected", "Cities", "Colonies"]
                        .map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        })
                        .toList(),
                  ),
                ],
              ),

            SizedBox(height: 20),

            if (_textEditingController.text.isNotEmpty)
              SizedBox(
                width: 300,
                child: Padding(
                  padding: const EdgeInsets.all(0.0),
                  child: TextField(
                    controller: _routeEditingController,
                    onChanged: (typed) {
                      // _routeEditingController.text = typed;
                      setState(() {
                        String lastPart = typed.split('/').last;
                        placesName = lastPart;
                        updateSubPage();
                      });
                    },
                    decoration: InputDecoration(
                      labelText: "Enter Route",
                      hintText: "Type route...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ),

            SizedBox(height: 40),

            if (_textEditingController.text.isNotEmpty)
              Center(child: Text("Route:")),

            if (_textEditingController.text.isNotEmpty)
              Center(child: Text(_routeEditingController.text)),

            SizedBox(height: 40),

            if (_routeEditingController.text.isNotEmpty &&
                (placesName != 'cities' &&
                    placesName != 'colonies' &&
                    placesName != 'people' &&
                    placesName != 'places' &&
                    placesName != 'products' &&
                    placesName != 'services'))
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      SizedBox(
                        width: 300,
                        child: DropdownSearch<String>(
                          popupProps: const PopupProps.menu(
                            showSearchBox: true,
                            searchFieldProps: TextFieldProps(),
                            showSelectedItems: true,
                          ),
                          items: sitePages,
                          dropdownDecoratorProps: const DropDownDecoratorProps(
                            baseStyle: TextStyle(color: Colors.black),
                            dropdownSearchDecoration: InputDecoration(
                              labelText: "Select SubPage 1",
                              labelStyle: TextStyle(color: Colors.black),
                              hintText: "Search SubPage 1",
                              hintStyle: TextStyle(color: Colors.black),
                              floatingLabelStyle: TextStyle(
                                color: Colors.black,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.black),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.black),
                              ),
                            ),
                          ),
                          onChanged: (String? newValue) async {
                            if (placesName == 'cities' ||
                                placesName == 'colonies' ||
                                placesName == 'people' ||
                                placesName == 'places' ||
                                placesName == 'products' ||
                                placesName == 'services' ||
                                placesName.isEmpty) {
                              CustomToast.failureToast(
                                context,
                                "Route looks incorrect check",
                                "Check and select subpage again!",
                              );
                            } else {
                              lastSitePage1 = newValue!.replaceAll(
                                'sitePage',
                                '',
                              );

                              List<String> segments = _routeEditingController
                                  .text
                                  .split('/')
                                  .where((segment) => segment.isNotEmpty)
                                  .toList();
                              if (selectedOption != "Not Selected") {
                                if (segments.length > 3) {
                                  subPageId1 =
                                      "${capitalizeFirstLetter(lastSitePage1)}_${capitalizeFirstLetter(selectedOption)}_${capitalizeFirstLetter(segments[2])}_${capitalizeFirstLetter(segments[3])}";
                                } else {
                                  subPageId1 =
                                      "${capitalizeFirstLetter(lastSitePage1)}_${capitalizeFirstLetter(selectedOption)}_${capitalizeFirstLetter(placesName)}";
                                }
                              } else {
                                if (segments.length > 2) {
                                  subPageId1 =
                                      "${capitalizeFirstLetter(lastSitePage1)}_${capitalizeFirstLetter(segments[1])}_${capitalizeFirstLetter(placesName)}";
                                } else {
                                  subPageId1 =
                                      "${capitalizeFirstLetter(lastSitePage1)}_${capitalizeFirstLetter(placesName)}";
                                }
                              }
                            }

                            setState(() {
                              selectedSitePage1 = newValue!;
                            });
                          },
                          selectedItem: selectedSitePage1,
                        ),
                      ),
                      SizedBox(height: 10),
                      Center(child: Text("SubPage 1:")),
                      if (selectedSitePage1 != "Not Selected")
                        Center(child: Text(subPageId1)),
                    ],
                  ),
                  Column(
                    children: [
                      SizedBox(
                        width: 300,
                        child: DropdownSearch<String>(
                          popupProps: const PopupProps.menu(
                            showSearchBox: true,
                            searchFieldProps: TextFieldProps(),
                            showSelectedItems: true,
                          ),
                          items: sitePages,
                          dropdownDecoratorProps: const DropDownDecoratorProps(
                            baseStyle: TextStyle(color: Colors.black),
                            dropdownSearchDecoration: InputDecoration(
                              labelText: "Select SubPage 2",
                              labelStyle: TextStyle(color: Colors.black),
                              hintText: "Search SubPage 2",
                              hintStyle: TextStyle(color: Colors.black),
                              floatingLabelStyle: TextStyle(
                                color: Colors.black,
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.black),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: Colors.black),
                              ),
                            ),
                          ),
                          onChanged: (String? newValue) async {
                            if (placesName == 'cities' ||
                                placesName == 'colonies' ||
                                placesName == 'people' ||
                                placesName == 'places' ||
                                placesName == 'products' ||
                                placesName == 'services' ||
                                placesName.isEmpty) {
                              CustomToast.failureToast(
                                context,
                                "Route looks incorrect check",
                                "Check and select subpage again!",
                              );
                            } else {
                              lastSitePage2 = newValue!.replaceAll(
                                'sitePage',
                                '',
                              );

                              List<String> segments = _routeEditingController
                                  .text
                                  .split('/')
                                  .where((segment) => segment.isNotEmpty)
                                  .toList();
                              if (selectedOption != "Not Selected") {
                                if (segments.length > 3) {
                                  subPageId2 =
                                      "${capitalizeFirstLetter(lastSitePage2)}_${capitalizeFirstLetter(selectedOption)}_${capitalizeFirstLetter(segments[2])}_${capitalizeFirstLetter(segments[3])}";
                                } else {
                                  subPageId2 =
                                      "${capitalizeFirstLetter(lastSitePage2)}_${capitalizeFirstLetter(selectedOption)}_${capitalizeFirstLetter(placesName)}";
                                }
                              } else {
                                if (segments.length > 2) {
                                  subPageId2 =
                                      "${capitalizeFirstLetter(lastSitePage2)}_${capitalizeFirstLetter(segments[1])}_${capitalizeFirstLetter(placesName)}";
                                } else {
                                  subPageId2 =
                                      "${capitalizeFirstLetter(lastSitePage2)}_${capitalizeFirstLetter(placesName)}";
                                }
                              }
                            }
                            setState(() {
                              selectedSitePage2 = newValue!;
                            });
                          },
                          selectedItem: selectedSitePage2,
                        ),
                      ),
                      SizedBox(height: 10),
                      Center(child: Text("SubPage 2:")),
                      if (selectedSitePage2 != "Not Selected")
                        Center(child: Text(subPageId2)),
                    ],
                  ),
                ],
              ),

            SizedBox(height: 40),
            if (lastSitePage1.isNotEmpty && lastSitePage2.isNotEmpty)
              isAddingRoute
                  ? CircularProgressIndicator()
                  : CustomButton(
                      text: "Add Route",
                      height: 60,
                      width: 100,
                      bgColor: ColorManager.vanillaPrimary,
                      borderRadius: 16,
                      onPressed: () async {
                        setState(() {
                          isAddingRoute = true;
                        });
                        List<String> segments = _routeEditingController.text
                            .split('/')
                            .where((segment) => segment.isNotEmpty)
                            .toList();
                        if (segments.length > 3) {
                          await FirebaseAdminSupplyRoutes.addSubRoute3(
                            pageName: segments[0],
                            subRouteName: segments[1],
                            subRoute2: segments[2],
                            subRoute3Name: segments[3],
                            url: _routeEditingController.text,
                            buttonText: capitalizeFirstLetter(placesName),
                          );
                        } else if (segments.length == 3) {
                          await FirebaseAdminSupplyRoutes.addSubSubRoute(
                            pageName: segments[0],
                            subRouteName: segments[1],
                            subSubRouteName: segments[2],
                            url: _routeEditingController.text,
                            buttonText: capitalizeFirstLetter(placesName),
                          );
                        } else {
                          await FirebaseAdminSupplyRoutes.addSubRoute(
                            pageName: segments[0],
                            subRouteName: segments[1],
                            url: _routeEditingController.text,
                            buttonText: capitalizeFirstLetter(placesName),
                          );
                        }

                        if (lastSitePage1.isNotEmpty) {
                          if (segments.length > 3) {
                            await FirebaseAdminSupplyRoutes.addSubRouteSubPage3(
                              pageName: segments[0],
                              selectedSubRoute: segments[1],
                              selectedSubRoute2: segments[2],
                              selectedSubRoute3: segments[3],
                              pageId: subPageId1,
                              subPageName: lastSitePage1,
                              isUpdate: true,
                            );
                          } else if (segments.length == 3) {
                            await FirebaseAdminSupplyRoutes.addSubSubPage(
                              isUpdate: true,
                              pageName: segments[0],
                              selectedSubRoute: segments[1],
                              selectedSubSubRoute: segments[2],
                              subPageName: lastSitePage1,
                              pageId: subPageId1,
                            );
                          } else {
                            await FirebaseAdminSupplyRoutes.addSubRoutePage(
                              isUpdate: true,
                              routeName: segments[0],
                              subRouteName: segments[1],
                              subPageId: lastSitePage1,
                              pageData: {'pageID': subPageId1},
                            );
                          }
                          await createDefaultPage(
                            pageId: subPageId1,
                            pageName: lastSitePage1,
                            isEnglish: true,
                            isHindi: true,
                          );
                        }
                        if (lastSitePage2.isNotEmpty) {
                          if (segments.length > 3) {
                            await FirebaseAdminSupplyRoutes.addSubRouteSubPage3(
                              pageName: segments[0],
                              selectedSubRoute: segments[1],
                              selectedSubRoute2: segments[2],
                              selectedSubRoute3: segments[3],
                              pageId: subPageId2,
                              subPageName: lastSitePage2,
                              isUpdate: true,
                            );
                          } else if (segments.length == 3) {
                            await FirebaseAdminSupplyRoutes.addSubSubPage(
                              isUpdate: true,
                              pageName: segments[0],
                              selectedSubRoute: segments[1],
                              selectedSubSubRoute: segments[2],
                              subPageName: lastSitePage2,
                              pageId: subPageId2,
                            );
                          } else {
                            await FirebaseAdminSupplyRoutes.addSubRoutePage(
                              isUpdate: true,
                              routeName: segments[0],
                              subRouteName: segments[1],
                              subPageId: lastSitePage2,
                              pageData: {'pageID': subPageId2},
                            );
                          }
                          await createDefaultPage(
                            pageId: subPageId2,
                            pageName: lastSitePage2,
                            isEnglish: true,
                            isHindi: true,
                          );
                        }
                        CustomToast.successToast(
                          context,
                          "Added the route",
                          "",
                        );
                        setState(() {
                          isAddingRoute = false;
                        });
                      },
                      textColor: Colors.white,
                    ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _textEditingController.text = "";
          _routeEditingController.text = "";
          selectedOption = "Not Selected";
          selectedSitePage1 = "Not Selected";
          subPageId1 = "";
          selectedSitePage2 = "Not Selected";
          subPageId2 = "";
          topRoute = "";
          placesName = "";
          lastSitePage1 = "";
          lastSitePage2 = "";
          setState(() {});
        },
        tooltip: 'Refresh',
        child: const Icon(Icons.refresh),
      ),
    );
  }

  void updateSubPage() {
    List<String> segments = _routeEditingController.text
        .split('/')
        .where((segment) => segment.isNotEmpty)
        .toList();
    if (selectedOption != "Not Selected") {
      if (segments.length > 3) {
        subPageId2 =
            "${capitalizeFirstLetter(lastSitePage2)}_${capitalizeFirstLetter(selectedOption)}_${capitalizeFirstLetter(segments[2])}_${capitalizeFirstLetter(segments[3])}";
      } else {
        subPageId2 =
            "${capitalizeFirstLetter(lastSitePage2)}_${capitalizeFirstLetter(selectedOption)}_${capitalizeFirstLetter(placesName)}";
      }
    } else {
      if (segments.length > 2) {
        subPageId2 =
            "${capitalizeFirstLetter(lastSitePage2)}_${capitalizeFirstLetter(segments[1])}_${capitalizeFirstLetter(placesName)}";
      } else {
        subPageId2 =
            "${capitalizeFirstLetter(lastSitePage2)}_${capitalizeFirstLetter(placesName)}";
      }
    }

    if (selectedOption != "Not Selected") {
      if (segments.length > 3) {
        subPageId1 =
            "${capitalizeFirstLetter(lastSitePage1)}_${capitalizeFirstLetter(selectedOption)}_${capitalizeFirstLetter(segments[2])}_${capitalizeFirstLetter(segments[3])}";
      } else {
        subPageId1 =
            "${capitalizeFirstLetter(lastSitePage1)}_${capitalizeFirstLetter(selectedOption)}_${capitalizeFirstLetter(placesName)}";
      }
    } else {
      if (segments.length > 2) {
        subPageId1 =
            "${capitalizeFirstLetter(lastSitePage1)}_${capitalizeFirstLetter(segments[1])}_${capitalizeFirstLetter(placesName)}";
      } else {
        subPageId1 =
            "${capitalizeFirstLetter(lastSitePage1)}_${capitalizeFirstLetter(placesName)}";
      }
    }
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
    if (pageName == "Sourcing") {
      if (isEnglish) {
        await FirebaseSourcingPage.createDefaultPage(newPageName: pageId);
      }
      if (isHindi) {
        await FirebaseSourcingPage.createHindiDefaultPage(newPageName: pageId);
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
}
