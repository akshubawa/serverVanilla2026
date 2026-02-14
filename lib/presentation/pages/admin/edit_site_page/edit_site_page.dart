import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/admin/settings/firebase_settings.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_prompts.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/functions/chat/default_chat.dart';

import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/models/user/users/user_model.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/domain/providers/user/users/firebase_users.dart';
import 'package:servervanilla2026/presentation/globalwidgets/drawer/route_drawer.dart';
import 'package:servervanilla2026/presentation/pages/admin/edit_site_page/edit_user_instance/add_instance.dart';
import 'package:servervanilla2026/presentation/pages/admin/edit_site_page/edit_user_instance/add_source_user_dialog.dart';
import 'package:servervanilla2026/presentation/pages/admin/edit_site_page/edit_user_instance/add_target_user_dialog.dart';

class EditSitePage extends ConsumerStatefulWidget {
  const EditSitePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _EditSitePageState();
}

class _EditSitePageState extends ConsumerState<EditSitePage> {
  bool isAdmin = false;
  List<String> sitePages = [
    "sitePageSourcing",
    "sitePageSupport",
    "sitePageSupplyHome",
    "sitePageSupplySupport",
    // "sitePageGoods",
    // "sitePageServices",
    // "sitePagePlaces",
    // "sitePageMarkets",
    // "sitePageStores",
    // "sitePageProducts",
    // "sitePageCategories",
    // "sitePageHome",
    // "sitePageServicesL4",
    // "sitePageSearch",
    // "sitePagePersonal",
    // "sitePageProfessional",
  ];

  String selectedSitePage = "Not Selected";
  List<String> siteDocuments = [];
  String selectedSitePageDocument = "Not Selected";

  String? anonymouseUserdataId;
  String? heroUserDataId;

  UserData? sourceUser;
  UserData? targetUser;

  bool checkSourceUser = false;
  String sourceUsername = "";
  String targetUsername = "";
  String targetCity = "";

  bool checkTargetUser = false;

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
            "Edit Site Page",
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
                children: [
                  SizedBox(height: 40),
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
                  SizedBox(height: 40),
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
                          anonymouseUserdataId = await fetchFieldValue(
                            selectedSitePage,
                            newValue!,
                            "anonymous_userdataid",
                          );
                          heroUserDataId = await fetchFieldValue(
                            selectedSitePage,
                            newValue,
                            "hero_userdata_id",
                          );
                          List<String> parts = newValue.split('_');

                          print("This are parts $parts");

                          int underscoreCount = newValue
                              .split('')
                              .where((char) => char == '_')
                              .length;

                          print("This are underscore $underscoreCount");

                          String cityName = parts.length > 4
                              ? parts[4]
                              : parts.length == 4
                              ? parts[3]
                              : parts.length > 1
                              ? parts[1]
                              : "";
                          targetCity = cityName;
                          print("This are cityName $cityName");

                          sourceUsername = "anonymousHome$cityName";

                          targetUsername =
                              parts.length >= 3 && underscoreCount >= 3
                              ? "${cityName.toLowerCase()}${parts[0]}"
                              : parts.length >= 3 && underscoreCount < 3
                              ? "${cityName.toLowerCase()}${parts[0]}${parts[2]}"
                              : parts.length > 2
                              ? "${cityName.toLowerCase()}${parts[0]}${parts[2]}"
                              : cityName.toLowerCase() + parts[0];

                          print("This are target $targetUsername");

                          String anonymousCheck =
                              await FirebaseUserData.checkUserDataUseNameExists(
                                userName: sourceUsername,
                              );

                          print("This is anonymous check $anonymousCheck");

                          if (anonymousCheck.isNotEmpty) {
                            checkSourceUser = true;
                          } else {
                            checkSourceUser = false;
                          }

                          String targetCheck =
                              await FirebaseUserData.checkUserDataUseNameExists(
                                userName: targetUsername,
                              );

                          print("This is target check $targetCheck");

                          if (targetCheck.isNotEmpty) {
                            checkTargetUser = true;
                          } else {
                            checkTargetUser = false;
                          }

                          if (anonymouseUserdataId != null) {
                            sourceUser =
                                await FirebaseUserData.getUserDataUsingDataId(
                                  anonymouseUserdataId!,
                                );
                          }

                          if (heroUserDataId != null) {
                            targetUser =
                                await FirebaseUserData.getUserDataUsingDataId(
                                  heroUserDataId!,
                                );
                          }
                          setState(() {
                            selectedSitePageDocument = newValue;
                          });
                          // }
                        },
                        selectedItem: selectedSitePageDocument,
                      ),
                    ),
                  SizedBox(height: 40),
                  if (selectedSitePageDocument != "Not Selected")
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Column(
                          children: [
                            Text(
                              "Source User",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 30),
                            if (sourceUser == null)
                              Column(
                                children: [
                                  Text("No source user exsists"),
                                  SizedBox(height: 20),
                                  CustomButton(
                                    text: "Add Source User",
                                    height: 40,
                                    width: 100,
                                    bgColor: ColorManager.vanillaPrimary,
                                    borderRadius: 16,
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return EditUserInstance(
                                            onEdit: (userDataId, pageName) async {
                                              bool isUpdated =
                                                  await updateFieldValue(
                                                    collectionName:
                                                        selectedSitePage,
                                                    documentId:
                                                        selectedSitePageDocument,
                                                    fieldName:
                                                        "anonymous_userdataid",
                                                    newValue: userDataId,
                                                  );

                                              sourceUser =
                                                  await FirebaseUserData.getUserDataUsingDataId(
                                                    userDataId,
                                                  );
                                              setState(() {});
                                            },
                                          );
                                        },
                                      );
                                    },
                                    textColor: Colors.white,
                                  ),
                                ],
                              ),
                            if (sourceUser != null)
                              Column(
                                children: [
                                  Container(
                                    width: 80,
                                    height: 80,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: ColorManager.vanillaPrimary,
                                        width: 3,
                                      ),
                                    ),
                                    child: CircleAvatar(
                                      radius: 60,
                                      backgroundImage: NetworkImage(
                                        sourceUser!.userProfilePic,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Text(sourceUser!.userName),
                                  SizedBox(height: 10),
                                  Text(sourceUser!.userDataId),
                                  SizedBox(height: 20),
                                  CustomButton(
                                    text: "Edit Source User",
                                    height: 40,
                                    width: 100,
                                    bgColor: ColorManager.vanillaPrimary,
                                    borderRadius: 16,
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return EditUserInstance(
                                            onEdit: (userDataId, pageName) async {
                                              await updateFieldValue(
                                                collectionName:
                                                    selectedSitePage,
                                                documentId:
                                                    selectedSitePageDocument,
                                                fieldName:
                                                    "anonymous_userdataid",
                                                newValue: userDataId,
                                              );

                                              sourceUser =
                                                  await FirebaseUserData.getUserDataUsingDataId(
                                                    userDataId,
                                                  );
                                              setState(() {});
                                            },
                                          );
                                        },
                                      );
                                    },
                                    textColor: Colors.white,
                                  ),
                                  SizedBox(height: 10),
                                  if (checkSourceUser)
                                    SizedBox(
                                      width: 160,
                                      child: Text(
                                        "User has already been created with name : \n\n$sourceUsername",
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  if (!checkSourceUser)
                                    SizedBox(
                                      width: 160,
                                      child: Text(
                                        "No user has been created yet would you like to create one ?",
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  if (!checkSourceUser) SizedBox(height: 10),
                                  if (!checkSourceUser)
                                    CustomButton(
                                      text: "Auto Add Source User",
                                      height: 40,
                                      width: 100,
                                      bgColor: ColorManager.vanillaPrimary,
                                      borderRadius: 16,
                                      onPressed: () {
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AddSourceUserDialog(
                                              email:
                                                  "anonymousCities@vanillainternet.com",
                                              userName: sourceUsername,
                                              onAdd:
                                                  (
                                                    email,
                                                    username,
                                                    password,
                                                    isCities,
                                                    isPeople,
                                                  ) async {
                                                    try {
                                                      String defaultBackStory =
                                                          "";
                                                      String defaultProfilePic =
                                                          "";
                                                      String userId =
                                                          "5pVkrgr0j5X90PNn53dYmGlPMip1";
                                                      List<Map<String, dynamic>>
                                                      getDefaultPrompts = [];
                                                      defaultBackStory =
                                                          await FirebaseSettings.getDefaultBackstory();
                                                      defaultProfilePic =
                                                          await FirebaseSettings.getDefaultPersonProfile();
                                                      getDefaultPrompts =
                                                          await FirebaseSettings.fetchDefaultPersonPrompts();

                                                      if (!isCities) {
                                                        userId =
                                                            "NXvsKvRh0EOjhliGdogkpaOt6rb2";
                                                      }

                                                      if (isPeople) {
                                                        userId =
                                                            "iXmIgIuORBUIww4Dj4XGd0mjpSi2";
                                                      }

                                                      String
                                                      newUserDataId = await ref.read(
                                                        addUserDataProvider(
                                                          userInfo: UserData(
                                                            userId: userId,
                                                            userName: username,
                                                            userProfilePic:
                                                                defaultProfilePic,
                                                            tagLine: "",
                                                            description: "",
                                                            userDataId: "",
                                                            timeStamp:
                                                                Timestamp.now(),
                                                            userType: "person",
                                                          ),
                                                        ).future,
                                                      );
                                                      await FirebaseUserData.addSystemPrompt(
                                                        newUserDataId,
                                                        'backStory',
                                                        defaultBackStory,
                                                      );

                                                      await FirebasePrompts.addDefaultPrompts(
                                                        userDataId:
                                                            newUserDataId,
                                                        userName: username,
                                                        prompts:
                                                            getDefaultPrompts,
                                                      );

                                                      await DefaultChat.addDefaultPersonChat(
                                                        myUserDataId:
                                                            newUserDataId,
                                                        myUserName: username,
                                                        userType: "person",
                                                      );
                                                      await FirebaseUser.addUserName(
                                                        userId: userId,
                                                        userDataId:
                                                            newUserDataId,
                                                        userName: username,
                                                      );

                                                      await updateFieldValue(
                                                        collectionName:
                                                            selectedSitePage,
                                                        documentId:
                                                            selectedSitePageDocument,
                                                        fieldName:
                                                            "anonymous_userdataid",
                                                        newValue: newUserDataId,
                                                      );

                                                      sourceUser =
                                                          await FirebaseUserData.getUserDataUsingDataId(
                                                            newUserDataId,
                                                          );
                                                      checkSourceUser = true;
                                                      setState(() {});
                                                      Navigator.of(
                                                        context,
                                                      ).pop();
                                                      CustomToast.successToast(
                                                        context,
                                                        "Added the Source User",
                                                        "",
                                                      );
                                                    } catch (e) {
                                                      Navigator.of(
                                                        context,
                                                      ).pop();
                                                      CustomToast.successToast(
                                                        context,
                                                        "Failed to add the Source User",
                                                        e.toString(),
                                                      );
                                                    }
                                                  },
                                            );
                                          },
                                        );
                                      },
                                      textColor: Colors.white,
                                    ),
                                ],
                              ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              "Target User",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 30),
                            if (targetUser == null)
                              Column(
                                children: [
                                  Text("No target user exsists"),
                                  SizedBox(height: 20),
                                  CustomButton(
                                    text: "Add Target User",
                                    height: 40,
                                    width: 100,
                                    bgColor: ColorManager.vanillaPrimary,
                                    borderRadius: 16,
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return EditUserInstance(
                                            onEdit: (userDataId, pageName) async {
                                              bool isUpdated =
                                                  await updateFieldValue(
                                                    collectionName:
                                                        selectedSitePage,
                                                    documentId:
                                                        selectedSitePageDocument,
                                                    fieldName:
                                                        "hero_userdata_id",
                                                    newValue: userDataId,
                                                  );

                                              targetUser =
                                                  await FirebaseUserData.getUserDataUsingDataId(
                                                    userDataId,
                                                  );
                                              setState(() {});
                                            },
                                          );
                                        },
                                      );
                                    },
                                    textColor: Colors.white,
                                  ),
                                ],
                              ),
                            if (targetUser != null)
                              Column(
                                children: [
                                  Container(
                                    width: 80,
                                    height: 80,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: ColorManager.vanillaPrimary,
                                        width: 3,
                                      ),
                                    ),
                                    child: CircleAvatar(
                                      radius: 60,
                                      backgroundImage: NetworkImage(
                                        targetUser!.userProfilePic,
                                      ),
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Text(targetUser!.userName),
                                  SizedBox(height: 10),
                                  Text(targetUser!.userDataId),
                                  SizedBox(height: 20),
                                  CustomButton(
                                    text: "Edit Target User",
                                    height: 40,
                                    width: 100,
                                    bgColor: ColorManager.vanillaPrimary,
                                    borderRadius: 16,
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (BuildContext context) {
                                          return EditUserInstance(
                                            onEdit: (userDataId, pageName) async {
                                              bool isUpdated =
                                                  await updateFieldValue(
                                                    collectionName:
                                                        selectedSitePage,
                                                    documentId:
                                                        selectedSitePageDocument,
                                                    fieldName:
                                                        "hero_userdata_id",
                                                    newValue: userDataId,
                                                  );

                                              targetUser =
                                                  await FirebaseUserData.getUserDataUsingDataId(
                                                    userDataId,
                                                  );
                                              setState(() {});
                                            },
                                          );
                                        },
                                      );
                                    },
                                    textColor: Colors.white,
                                  ),
                                  if (checkTargetUser)
                                    SizedBox(
                                      width: 160,
                                      child: Text(
                                        "User has already been created with name : \n\n$targetUsername",
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  if (!checkTargetUser)
                                    SizedBox(
                                      width: 160,
                                      child: Text(
                                        "No user has been created yet would you like to create one ?",
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                  if (!checkTargetUser) SizedBox(height: 10),
                                  if (!checkTargetUser)
                                    CustomButton(
                                      text: "Auto Add Target User",
                                      height: 40,
                                      width: 100,
                                      bgColor: ColorManager.vanillaPrimary,
                                      borderRadius: 16,
                                      onPressed: () async {
                                        String getUserId =
                                            await FirebaseUser.getUserIdByEmail(
                                              "${targetCity.toLowerCase()}@vanillainternet.com",
                                            );
                                        showDialog(
                                          context: context,
                                          builder: (BuildContext context) {
                                            return AddTargetUserDialog(
                                              email:
                                                  "${targetCity.toLowerCase()}@vanillainternet.com",
                                              userEmailExsists:
                                                  getUserId.isEmpty,
                                              userName: targetUsername,
                                              onAdd: (email, username, password) async {
                                                try {
                                                  String defaultBackStory = "";
                                                  String defaultProfilePic = "";
                                                  String userId = getUserId;
                                                  List<Map<String, dynamic>>
                                                  getDefaultPrompts = [];
                                                  defaultBackStory =
                                                      await FirebaseSettings.getSystemBackStory();
                                                  defaultProfilePic =
                                                      await FirebaseSettings.getDefaultSystemProfile();
                                                  getDefaultPrompts =
                                                      await FirebaseSettings.fetchDefaultSystemPrompts();

                                                  if (userId.isEmpty) {
                                                    UserCredential
                                                    userCredential =
                                                        await FirebaseAuth
                                                            .instance
                                                            .createUserWithEmailAndPassword(
                                                              email: email,
                                                              password:
                                                                  password,
                                                            );

                                                    String? userUid =
                                                        userCredential
                                                            .user
                                                            ?.uid;
                                                    final userInfo = UserModel(
                                                      userId: userUid!,
                                                      email: email,
                                                      timeStamp:
                                                          Timestamp.now(),
                                                      phoneNumber: 0,
                                                    );
                                                    await ref.read(
                                                      addUserProvider(
                                                        userInfo: userInfo,
                                                      ).future,
                                                    );
                                                    userId = userUid;
                                                  }

                                                  String
                                                  newUserDataId = await ref.read(
                                                    addUserDataProvider(
                                                      userInfo: UserData(
                                                        userId: userId,
                                                        userName: username,
                                                        userProfilePic:
                                                            defaultProfilePic,
                                                        tagLine: "",
                                                        description: "",
                                                        userDataId: "",
                                                        timeStamp:
                                                            Timestamp.now(),
                                                        userType: "system",
                                                      ),
                                                    ).future,
                                                  );
                                                  await FirebaseUserData.addSystemPrompt(
                                                    newUserDataId,
                                                    'backStory',
                                                    defaultBackStory,
                                                  );

                                                  await FirebasePrompts.addDefaultPrompts(
                                                    userDataId: newUserDataId,
                                                    userName: username,
                                                    prompts: getDefaultPrompts,
                                                  );

                                                  await DefaultChat.addDefaultPersonChat(
                                                    myUserDataId: newUserDataId,
                                                    myUserName: username,
                                                    userType: "system",
                                                  );
                                                  await FirebaseUser.addUserName(
                                                    userId: userId,
                                                    userDataId: newUserDataId,
                                                    userName: username,
                                                  );

                                                  await updateFieldValue(
                                                    collectionName:
                                                        selectedSitePage,
                                                    documentId:
                                                        selectedSitePageDocument,
                                                    fieldName:
                                                        "hero_userdata_id",
                                                    newValue: newUserDataId,
                                                  );

                                                  targetUser =
                                                      await FirebaseUserData.getUserDataUsingDataId(
                                                        newUserDataId,
                                                      );
                                                  checkTargetUser = true;
                                                  setState(() {});
                                                  Navigator.of(context).pop();
                                                  CustomToast.successToast(
                                                    context,
                                                    "Successfully added the target User",
                                                    "",
                                                  );
                                                } catch (e) {
                                                  Navigator.of(context).pop();
                                                  CustomToast.successToast(
                                                    context,
                                                    "Failed to add target user",
                                                    e.toString(),
                                                  );
                                                }
                                              },
                                            );
                                          },
                                        );
                                      },
                                      textColor: Colors.white,
                                    ),
                                ],
                              ),
                          ],
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ),
      );
    }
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

  Future<bool> updateFieldValue({
    required String collectionName,
    required String documentId,
    required String fieldName,
    required String newValue,
  }) async {
    try {
      await FirebaseFirestore.instance
          .collection(collectionName)
          .doc(documentId)
          .update({fieldName: newValue});
      await FirebaseFirestore.instance
          .collection("${collectionName}HI")
          .doc(documentId)
          .update({fieldName: newValue});

      print('Field updated successfully');
      return true;
    } catch (e) {
      print('Error updating field value: $e');
      return false;
    }
  }
}
