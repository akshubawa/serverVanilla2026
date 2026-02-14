import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/main/page/page_model.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/presentation/globalwidgets/drawer/route_drawer.dart';

class EditSiteContent extends ConsumerStatefulWidget {
  const EditSiteContent({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _EditSiteContentState();
}

class _EditSiteContentState extends ConsumerState<EditSiteContent> {
  bool isAdmin = false;
  List<String> sitePages = [
    "sitePageCustomer",
    "sitePageCustomerHI",
    "sitePageRetailer",
    "sitePageRetailerHI",
    "sitePageElectrician",
    "sitePageElectricianHI",
    // "sitePageSupplyHome",
    // "sitePageSupplyHomeHI",
    // "sitePageSupplySupport",
    // "sitePageSupplySupportHI",
    // "sitePageGoods",
    // "sitePageGoodsHI",
    // "sitePageServices",
    // "sitePageServicesHI",
    // "sitePagePlaces",
    // "sitePagePlacesHI",
    // "sitePageMarkets",
    // "sitePageMarketsHI",
    // "sitePageStores",
    // "sitePageStoresHI",
    // "sitePageProducts",
    // "sitePageProductsHI",
    // "sitePageCategories",
    // "sitePageCategoriesHI",
    // "sitePageHome",
    // "sitePageHomeHI",
    // "sitePageServicesL4",
    // "sitePageServicesL4HI",
    // "sitePageSearch",
    // "sitePageSearchHI",
    // "sitePagePersonal",
    // "sitePagePersonalHI",
    // "sitePageProfessional"
    //     "sitePageProfessionalHI"
  ];
  List<String> siteDocuments = [];

  String selectedSitePage = "Not Selected";
  String selectedSitePageDocument = "Not Selected";

  // String targetCity = "";
  Uint8List? _fileBytes;
  String _fileName = '';
  String _fileUrl = '';
  String chatBoxImage = '';

  PageData? sitePageData;
  TextEditingController heroHeadlineController = TextEditingController();
  TextEditingController heroSearchTextController = TextEditingController();
  TextEditingController heroSubHeadlineController = TextEditingController();
  TextEditingController chatStartTextController = TextEditingController();
  TextEditingController featuredCardMainHeadingController =
      TextEditingController();
  TextEditingController featuredCardMainSubheadingController =
      TextEditingController();
  TextEditingController heroRoleIdController = TextEditingController();
  bool isHeroSectionVisible = true;
  List<Map<String, dynamic>> allFeatured = [];

  @override
  void initState() {
    checkAdmin();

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
          title: const Text(
            "Edit Site Page Content",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: ColorManager.primaryColor,
        ),
        body: SafeArea(
          child: SizedBox(
            height: screenHeight,
            width: screenWidth,
            child: SingleChildScrollView(
              primary: true,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),
                  SizedBox(
                    width: 400,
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
                          labelText: "Select SitePage",
                          labelStyle: TextStyle(color: Colors.black),
                          hintText: "Search SitePage",
                          hintStyle: TextStyle(color: Colors.black),
                          floatingLabelStyle: TextStyle(color: Colors.black),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: ColorManager.primaryColor,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: ColorManager.primaryColor,
                            ),
                          ),
                        ),
                      ),
                      onChanged: (String? newValue) async {
                        siteDocuments.clear();
                        heroHeadlineController.clear();
                        heroSearchTextController.clear();
                        heroSubHeadlineController.clear();
                        chatStartTextController.clear();
                        featuredCardMainHeadingController.clear();
                        featuredCardMainSubheadingController.clear();
                        chatBoxImage = '';
                        allFeatured.clear();
                        selectedSitePageDocument = "Not Selected";
                        siteDocuments = await fetchSitePageDocumentIds(
                          newValue!,
                        );

                        setState(() {
                          selectedSitePage = newValue;
                        });
                        // }
                      },
                      selectedItem: selectedSitePage,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (selectedSitePage != "Not Selected")
                    SizedBox(
                      width: 400,
                      child: DropdownSearch<String>(
                        popupProps: const PopupProps.menu(
                          showSearchBox: true,
                          searchFieldProps: TextFieldProps(),
                          showSelectedItems: true,
                        ),
                        items: siteDocuments,
                        dropdownDecoratorProps: const DropDownDecoratorProps(
                          baseStyle: TextStyle(color: Colors.black),
                          dropdownSearchDecoration: InputDecoration(
                            labelText: "Select Instance",
                            labelStyle: TextStyle(color: Colors.black),
                            hintText: "Search Instance",
                            hintStyle: TextStyle(color: Colors.black),
                            floatingLabelStyle: TextStyle(color: Colors.black),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: ColorManager.primaryColor,
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(
                                color: ColorManager.primaryColor,
                              ),
                            ),
                          ),
                        ),
                        onChanged: (String? newValue) async {
                          heroHeadlineController.clear();
                          heroSearchTextController.clear();
                          heroSubHeadlineController.clear();
                          chatStartTextController.clear();
                          featuredCardMainHeadingController.clear();
                          featuredCardMainSubheadingController.clear();
                          chatBoxImage = '';
                          allFeatured.clear();
                          sitePageData = await fetchSitePageContent(
                            collectionName: selectedSitePage,
                            pageID: newValue!,
                          );
                          heroHeadlineController.text =
                              sitePageData?.heroHeadline ?? "";
                          heroSearchTextController.text =
                              sitePageData?.heroSearchText ?? "";
                          heroSubHeadlineController.text =
                              sitePageData?.heroSubHeadline ?? "";
                          chatStartTextController.text =
                              sitePageData?.chatStartText ?? "";
                          featuredCardMainHeadingController.text =
                              sitePageData?.featuredCardMainHeading ?? "";
                          featuredCardMainSubheadingController.text =
                              sitePageData?.featuredCardMainSubheading ?? "";
                          heroRoleIdController.text =
                              sitePageData?.heroRoleId ?? "";

                          chatBoxImage = sitePageData?.chatBoxImage ?? '';

                          allFeatured =
                              (sitePageData?.allFeatured)
                                  ?.map((section) => section.toMap())
                                  .toList() ??
                              [];
                          setState(() {
                            selectedSitePageDocument = newValue;
                          });
                          // }
                        },
                        selectedItem: selectedSitePageDocument,
                      ),
                    ),
                  const SizedBox(height: 10),
                  if (selectedSitePageDocument != "Not Selected")
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text(
                            "Show Hero Section",
                            style: TextStyle(fontSize: 16),
                          ),
                          Switch(
                            value: isHeroSectionVisible,
                            onChanged: (value) {
                              setState(() {
                                isHeroSectionVisible = value;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  const SizedBox(height: 40),
                  if (isHeroSectionVisible && sitePageData != null)
                    SizedBox(
                      width: 500,
                      child: Column(
                        children: [
                          const Text(
                            "Hero section",
                            style: TextStyle(fontSize: 20),
                          ),
                          const SizedBox(height: 20),
                          buildTextField(
                            controller: heroHeadlineController,
                            label: "Hero Headline",
                          ),
                          buildTextField(
                            controller: heroSubHeadlineController,
                            label: "Hero Sub Headline",
                          ),
                          buildTextField(
                            controller: heroSearchTextController,
                            label: "Hero Search Text",
                          ),
                          buildTextField(
                            controller: featuredCardMainHeadingController,
                            label: "Featured Card Main Heading",
                          ),
                          buildTextField(
                            controller: featuredCardMainSubheadingController,
                            label: "Featured Card Main Subheading",
                          ),
                          buildTextField(
                            controller: heroRoleIdController,
                            label: "Hero Rold Id",
                          ),
                          buildTextField(
                            controller: chatStartTextController,
                            label: "Chat Start Text",
                          ),
                          const SizedBox(height: 20),
                          const Text('Chat Dialog Image'),
                          const SizedBox(height: 10),
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.blue, width: 3),
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                CircleAvatar(
                                  radius: 80,
                                  backgroundImage: chatBoxImage.isNotEmpty
                                      ? NetworkImage(chatBoxImage)
                                      : const NetworkImage(
                                          'https://cvhrma.org/wp-content/uploads/2015/07/default-profile-photo.jpg',
                                        ),
                                ),
                                Positioned(
                                  bottom: 5,
                                  right: 5,
                                  child: GestureDetector(
                                    onTap: () async {
                                      // Pick an image
                                      chatBoxImage = await uploadPic();
                                    },
                                    child: const CircleAvatar(
                                      radius: 15,
                                      backgroundColor: Colors.white,
                                      child: Icon(
                                        Icons.edit,
                                        size: 16,
                                        color: Colors.blue, // Change icon color
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          CustomButton(
                            text: "Save Changes",
                            height: 60,
                            width: 100,
                            bgColor: ColorManager.vanillaPrimary,
                            borderRadius: 20,
                            onPressed: updateSitePageContent,
                            textColor: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  if (!isHeroSectionVisible && sitePageData != null)
                    const Text(
                      "Featured Items",
                      style: TextStyle(fontSize: 20),
                    ),
                  if (!isHeroSectionVisible && sitePageData != null)
                    const SizedBox(height: 20),
                  if (!isHeroSectionVisible && sitePageData != null)
                    SizedBox(
                      width: 600,
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: allFeatured.length,
                        itemBuilder: (context, index) {
                          TextEditingController cardtitleController =
                              TextEditingController(
                                text: allFeatured[index]['card_title'],
                              );
                          TextEditingController cardSubtitleController =
                              TextEditingController(
                                text: allFeatured[index]['card_subtitle'],
                              );
                          TextEditingController cardImageController =
                              TextEditingController(
                                text: allFeatured[index]['card_image'],
                              );
                          TextEditingController cardTopController =
                              TextEditingController(
                                text: allFeatured[index]['card_top'],
                              );

                          TextEditingController cardRoleIdController =
                              TextEditingController(
                                text: allFeatured[index]['role_id'],
                              );

                          TextEditingController cardStartChatTextController =
                              TextEditingController(
                                text: allFeatured[index]['start_chat_text'],
                              );

                          return Card(
                            margin: const EdgeInsets.symmetric(
                              vertical: 15,
                              horizontal: 20,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            elevation: 2,
                            child: Padding(
                              padding: const EdgeInsets.all(20.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text("Featured Section ${index + 1}"),
                                  const SizedBox(height: 10),
                                  buildTextField(
                                    controller: cardTopController,
                                    label: "Card Top",
                                    // prefixIcon: Icons.arrow_upward,
                                    onChanged: (value) {
                                      allFeatured[index]['card_top'] = value;
                                      // setState(() {
                                      // });
                                    },
                                  ),
                                  const SizedBox(height: 15),
                                  // Card Title
                                  buildTextField(
                                    controller: cardtitleController,
                                    label: "Card Title",
                                    // prefixIcon: Icons.title,
                                    onChanged: (value) {
                                      allFeatured[index]['card_title'] = value;
                                    },
                                  ),
                                  const SizedBox(height: 15),
                                  // Card Subtitle
                                  buildTextField(
                                    controller: cardSubtitleController,
                                    label: "Card Subtitle",
                                    // prefixIcon: Icons.subtitles,
                                    onChanged: (value) {
                                      allFeatured[index]['card_subtitle'] =
                                          value;
                                    },
                                  ),

                                  buildTextField(
                                    controller: cardStartChatTextController,
                                    label: "Card Start Text",
                                    // prefixIcon: Icons.subtitles,
                                    onChanged: (value) {
                                      allFeatured[index]['start_chat_text'] =
                                          value;
                                    },
                                  ),
                                  const SizedBox(height: 15),

                                  buildTextField(
                                    controller: cardRoleIdController,
                                    label: "Card Role",
                                    // prefixIcon: Icons.subtitles,
                                    onChanged: (value) {
                                      allFeatured[index]['role_id'] = value;
                                    },
                                  ),

                                  // Card Subtitle
                                  const SizedBox(height: 15),

                                  // Card Image URL
                                  // buildTextField(
                                  //   controller: cardImageController,
                                  //   label: "Card Image URL",
                                  //   onChanged: (value) {
                                  //     allFeatured[index]['card_image'] = value;
                                  //   },
                                  // ),
                                  // if (allFeatured[index]['card_image'] !=
                                  //         null &&
                                  //     allFeatured[index]['card_image']
                                  //         .isNotEmpty)
                                  //   Column(
                                  //     children: [
                                  //       // Rectangle Image Display
                                  //       Container(
                                  //         width: double.infinity,
                                  //         height: 200,
                                  //         decoration: BoxDecoration(
                                  //           borderRadius:
                                  //               BorderRadius.circular(10),
                                  //           image: DecorationImage(
                                  //             image: NetworkImage(
                                  //                 allFeatured[index]
                                  //                     ['card_image']),
                                  //             fit: BoxFit.cover,
                                  //           ),
                                  //         ),
                                  //       ),
                                  //       SizedBox(height: 10),
                                  //     ],
                                  //   )
                                  // else
                                  //   SizedBox(height: 15),
                                  Column(
                                    children: [
                                      if (allFeatured[index]['card_image'] !=
                                              null &&
                                          allFeatured[index]['card_image']
                                              .isNotEmpty)
                                        Container(
                                          width: double.infinity,
                                          height: 200,
                                          decoration: BoxDecoration(
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                            image: DecorationImage(
                                              image: NetworkImage(
                                                allFeatured[index]['card_image'],
                                              ),
                                              fit: BoxFit.contain,
                                            ),
                                          ),
                                        )
                                      else
                                        Container(
                                          width: double.infinity,
                                          height: 200,
                                          color: Colors
                                              .grey[300], // Placeholder color
                                          child: const Center(
                                            child: Text(
                                              'No Image Available',
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                      const SizedBox(height: 10),
                                      ElevatedButton(
                                        onPressed: () async {
                                          String picUrl = await uploadPic();
                                          if (picUrl.isNotEmpty) {
                                            allFeatured[index]['card_image'] =
                                                picUrl;
                                          }
                                          setState(() {});
                                        },
                                        child: Text(
                                          allFeatured[index]['card_image'] !=
                                                      null &&
                                                  allFeatured[index]['card_image']
                                                      .isNotEmpty
                                              ? "Change Image"
                                              : "Upload Image",
                                        ), // If no image, show "Upload Image"
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 20),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          IconButton(
                                            icon: const Icon(
                                              Icons.arrow_upward,
                                              color: Colors.blue,
                                            ),
                                            onPressed: index > 0
                                                ? () => _moveFeaturedItem(
                                                    index,
                                                    index - 1,
                                                  )
                                                : null, // Disable for first item
                                          ),
                                          IconButton(
                                            icon: const Icon(
                                              Icons.arrow_downward,
                                              color: Colors.blue,
                                            ),
                                            onPressed:
                                                index < allFeatured.length - 1
                                                ? () => _moveFeaturedItem(
                                                    index,
                                                    index + 1,
                                                  )
                                                : null, // Disable for last item
                                          ),
                                        ],
                                      ),

                                      IconButton(
                                        icon: const Icon(
                                          Icons.delete,
                                          color: Colors.red,
                                        ),
                                        onPressed: () async {
                                          setState(() {
                                            allFeatured.removeAt(index);
                                          });
                                          await updateFeaturedItemInDB(
                                            allFeatured,
                                          );
                                        },
                                        splashRadius: 20,
                                        iconSize: 30,
                                      ),
                                      // Update Button
                                      CustomButton(
                                        text: "Update Card",
                                        height: 60,
                                        width: 100,
                                        bgColor: ColorManager.vanillaPrimary,
                                        borderRadius: 16,
                                        onPressed: () async {
                                          setState(() {
                                            allFeatured[index]['card_title'] =
                                                cardtitleController.text;
                                            allFeatured[index]['card_subtitle'] =
                                                cardSubtitleController.text;
                                            allFeatured[index]['card_top'] =
                                                cardTopController.text;
                                            allFeatured[index]['role_id'] =
                                                cardRoleIdController.text;
                                            allFeatured[index]['start_chat_text'] =
                                                cardStartChatTextController
                                                    .text;
                                            allFeatured[index]['card_image'] =
                                                cardImageController.text;
                                          });
                                          await updateFeaturedItemInDB(
                                            allFeatured,
                                          );
                                        },
                                        textColor: Colors.white,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  if (!isHeroSectionVisible && sitePageData != null)
                    CustomButton(
                      text: "Add Section",
                      height: 60,
                      width: 100,
                      bgColor: ColorManager.vanillaPrimary,
                      borderRadius: 16,
                      onPressed: () {
                        setState(() {
                          allFeatured.add({
                            'card_title': '',
                            'card_subtitle': '',
                            'card_top': '',
                            'card_image': '',
                            'role_id': '',
                            'start_chat_text': '',
                          });
                        });
                      },
                      textColor: Colors.white,
                    ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      );
    }
  }

  static Future<PageData> fetchSitePageContent({
    required String collectionName,
    required String pageID,
  }) async {
    try {
      final docSnapshot = await FirebaseFirestore.instance
          .collection(collectionName)
          .doc(pageID)
          .get();

      if (docSnapshot.exists) {
        final data = docSnapshot.data();
        if (data != null) {
          return PageData.fromMap(data);
        }
      }
    } catch (e) {
      print('Error fetching page data: $e');
    }
    return PageData();
  }

  Future<List<String>> fetchSitePageDocumentIds(String collectionName) async {
    try {
      final QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection(collectionName)
          .get();

      final List<String> documentIds = snapshot.docs
          .map((doc) => doc.id)
          .toList();

      return documentIds;
    } catch (e) {
      CustomToast.failureToast(context, "Collection doesn't exsist ", "");
      return [];
    }
  }

  Future<String?> fetchFieldValue(
    String collectionName,
    String documentId,
    String fieldName,
  ) async {
    try {
      final DocumentSnapshot document = await FirebaseFirestore.instance
          .collection(collectionName)
          .doc(documentId)
          .get();

      if (document.exists) {
        return document.get(fieldName) as String?;
      } else {
        print('Document does not exist');
        return null;
      }
    } catch (e) {
      print('Error fetching field value: $e');
      return null;
    }
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    void Function(String)? onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  Future<void> updateSitePageContent() async {
    if (sitePageData == null) return;

    try {
      await FirebaseFirestore.instance
          .collection(selectedSitePage)
          .doc(selectedSitePageDocument)
          .update({'chat_box_image': chatBoxImage});
      await FirebaseFirestore.instance
          .collection(selectedSitePage)
          .doc(selectedSitePageDocument)
          .set({
            'hero_headline': heroHeadlineController.text,
            'hero_search_text': heroSearchTextController.text,
            'hero_sub_headline': heroSubHeadlineController.text,
            'hero_role_id': heroRoleIdController.text,
            'chat_start_text': chatStartTextController.text,
            'featured_card_main_heading':
                featuredCardMainHeadingController.text,
            'featured_card_main_subheading':
                featuredCardMainSubheadingController.text,
          }, SetOptions(merge: true));
      CustomToast.successToast(
        context,
        "Page content updated successfully",
        "",
      );
    } catch (e) {
      CustomToast.failureToast(
        context,
        "Error updating page content",
        e.toString(),
      );
    }
  }

  void _moveFeaturedItem(int oldIndex, int newIndex) async {
    if (newIndex < 0 || newIndex >= allFeatured.length) return;

    setState(() {
      // Swap items locally
      final tempItem = allFeatured[oldIndex];
      allFeatured[oldIndex] = allFeatured[newIndex];
      allFeatured[newIndex] = tempItem;
    });

    await updateFeaturedItemInDB(allFeatured); // Update Firestore
  }

  Future<void> updateFeaturedItemInDB(
    List<Map<String, dynamic>> allFeatured,
  ) async {
    try {
      CollectionReference collectionRef = FirebaseFirestore.instance.collection(
        selectedSitePage,
      );
      DocumentReference docRef = collectionRef.doc(selectedSitePageDocument);
      Map<String, dynamic> updatedData = {
        'all_featured': allFeatured.map((featuredCard) {
          return {
            'type': 'featured_card',
            'value': {
              'card_image': featuredCard['card_image'],
              'card_subtitle': featuredCard['card_subtitle'],
              'card_title': featuredCard['card_title'],
              'card_top': featuredCard['card_top'],
              'role_id': featuredCard['role_id'],
              'start_chat_text': featuredCard['start_chat_text'],
            },
          };
        }).toList(),
      };

      await docRef.update(updatedData);

      print("Data updated successfully!");
    } catch (e) {
      print("Error updating document: $e");
    }
  }

  Future<String> uploadPic() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles();
      if (result != null) {
        _fileBytes = result.files.first.bytes;
        _fileName = result.files.first.name;
        _fileUrl = await _uploadFile(_fileBytes, _fileName);
        return _fileUrl;
      }
    } catch (e) {
      return "";
    }
    return "";
  }

  Future<String> _uploadFile(Uint8List? fileBytes, String fileName) async {
    if (fileBytes == null) {
      print('No file selected');
      return "";
    }

    try {
      FirebaseStorage storage = FirebaseStorage.instance;
      Reference ref = storage.ref().child('assets/$fileName');
      UploadTask uploadTask = ref.putData(fileBytes);
      TaskSnapshot snapshot = await uploadTask.whenComplete(() {});
      String downloadURL = await snapshot.ref.getDownloadURL();

      // chatBoxImage = downloadURL;
      setState(() {});
      return downloadURL;
    } catch (e) {
      CustomToast.failureToast(context, "File upload failed", e.toString());
      return "";
    }
  }
}
