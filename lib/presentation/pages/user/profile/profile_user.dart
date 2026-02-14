// ignore_for_file: avoid_print, prefer_const_constructors

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
// import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter/services.dart';
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker_web/image_picker_web.dart';
import 'package:intl/intl.dart';
import 'package:servervanilla2026/data/firebase/admin/settings/firebase_settings.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_post.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_prompts.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/firebase/user/details/firebase_userdetails.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_usertimeslots.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/chats/systemprompts/system_prompt_model.dart';
import 'package:servervanilla2026/domain/models/user/prompts/prompts_qs_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/user/prompts/firebase_prompts.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/domain/models/user/posts/post_model.dart';
import 'package:servervanilla2026/domain/models/user/users/user_model.dart';
import 'package:servervanilla2026/domain/providers/user/posts/posts_provider.dart';
import 'package:servervanilla2026/presentation/globalwidgets/drawer/profile_drawer.dart';
import 'package:servervanilla2026/presentation/globalwidgets/drawer/route_drawer.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/update_username_dialog.dart';
import 'package:servervanilla2026/presentation/pages/user/widgets/add_username.dart';
import 'package:servervanilla2026/presentation/pages/user/widgets/custom_post_dialog.dart';
import 'package:servervanilla2026/presentation/pages/user/widgets/delete_post.dart';
import 'package:servervanilla2026/presentation/pages/user/widgets/edit_posts.dart';
import 'package:servervanilla2026/presentation/pages/user/widgets/profile_switch_drawer.dart';
import 'package:servervanilla2026/presentation/pages/user/widgets/add_prompts.dart';
import 'package:servervanilla2026/presentation/pages/user/widgets/add_response.dart';
import 'package:servervanilla2026/presentation/pages/user/widgets/delete_dialog.dart';
import 'package:servervanilla2026/presentation/pages/user/widgets/prompts_dialog.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/featured_widget.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/input_box.dart';
import 'package:servervanilla2026/presentation/pages/user/widgets/time_slots.dart';

class ProfileUser extends ConsumerStatefulWidget {
  const ProfileUser({super.key});

  @override
  ConsumerState<ProfileUser> createState() => _ProfileUserState();
}

class _ProfileUserState extends ConsumerState<ProfileUser>
    with TickerProviderStateMixin {
  final TextEditingController promptsController = TextEditingController();
  final TextEditingController responseController = TextEditingController();
  UserModel? user;
  UserData? myUserData;

  Uint8List? imageFile;

  bool isAbout = true;
  bool isUserDetails = false;
  bool isBusiness = false;
  int _selectedIndex = 0;

  int totalUserLikes = 0;
  List<PostModel> posts = [];

  List<dynamic> responses = [];
  List<Map<String, dynamic>> promptsData = [];
  int selectedPromptIndex = -1;
  String selectedPromptId = "";

  String userProfile = "";
  String userTagline = "";
  String userName = "";
  String promptId = "";
  String userDataId = "";
  String userType = "";
  String selectedUserName = "";
  String currentSelectedUser = "Not selected";
  List<Map<String, dynamic>> usersDataList = [];
  List<Map<String, dynamic>> filteredUsers = [];

  bool adminCheck = false;
  List<Map<String, dynamic>> timeSlots = [];
  List<String> typeOfUser = [];
  String currentLanguage = "en";
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController personaController = TextEditingController();
  final TextEditingController knowledgeBaseController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController backStoryController = TextEditingController();
  final TextEditingController taglineController = TextEditingController();
  final TextEditingController serviceDescriptionController =
      TextEditingController();

  final TextEditingController productDescriptionController =
      TextEditingController();
  late final TabController _tabController;
  late final TabController _tabController2;
  late final TabController _tabController3;
  bool isAnonymous = true;

  List<Map<String, dynamic>> userRoles = [];

  List<TextEditingController> _roleNameControllers = [];
  List<TextEditingController> _roleDescriptionControllers = [];
  List<TextEditingController> _roleNumbersControllers = [];

  List<String> masterServices = [];
  List<String> selectedServices = [];
  List<Map<String, dynamic>> availableServices = [];
  String selectedService = "Not Selected";

  List<String> masterProductsCollections = [];
  String selectedProductsCollection = "Not Selected";
  Map<String, Map<String, dynamic>> categories = {};

  // List<String> selectedProductCategories = [];
  // List<String> selectedProductList = [];
  // List<String> selectedProductBrand = [];
  // List<Map<String, dynamic>> availableProductsCategories = [];
  // List<Map<String, dynamic>> availableProductsList = [];
  // List<Map<String, dynamic>> availableProductsBrands = [];
  // String selectedProductsCategories = "Not Selected";

  //userDetails
  final _jobTitleController = TextEditingController();
  final _companyNameController = TextEditingController();
  final _experienceController = TextEditingController();
  final _fatherNameController = TextEditingController();
  final _motherNameController = TextEditingController();
  final _siblingsController = TextEditingController();
  final _zodiacSignController = TextEditingController();
  final _dateOfBirthController = TextEditingController();
  final _timeOfBirthController = TextEditingController();
  final _placeOfBirthController = TextEditingController();

  List<Map<String, dynamic>> userRoutes = [];

  @override
  void initState() {
    super.initState();
    fetchLocal();
    _tabController = TabController(length: 4, vsync: this);
    _tabController2 = TabController(length: 3, vsync: this);
    _tabController3 = TabController(length: 2, vsync: this);
    _aboutMeScrollController.addListener(_scrollListener);
    _birthDetailsScrollController.addListener(_scrollListener);
    _rolesScrollController.addListener(_scrollListener);
    _promptsScrollController.addListener(_scrollListener);
    _postsScrollController.addListener(_scrollListener);
  }

  void _onItemTapped(int index) async {
    switch (index) {
      case 0:
        isAbout = true;
        isUserDetails = false;

        if (selectedUserName != "") {}

        break;
      case 1:
        isAbout = false;
        isUserDetails = true;
        if (selectedUserName != "") {
          userRoles.clear();
          userRoles = await FirebaseUserData.fetchUserRoles(
            userDataId: userDataId,
          );
          _initializeControllers();
        }
        break;
      case 2:
        isAbout = false;
        isUserDetails = false;
        isBusiness = true;

        break;
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  Future<void> fetchLocal() async {
    currentLanguage = await ref.read(getLanguageCodeProvider.future);
    usersDataList = await FirebaseUser.fetchUsernames(
      FirebaseAuth.instance.currentUser!.uid,
    );
    filteredUsers = List.from(usersDataList);
    setState(() {});

    String currentSelectedUserId = await ref.read(getCurrentUserDataIdProvider);

    if (currentSelectedUserId.isNotEmpty) {
      Map<String, dynamic> userData = usersDataList.firstWhere(
        (userData) => userData.containsKey(currentSelectedUserId),
      );
      myUserData = await ref.read(
        getUserDataUsingDataIdProvider(
          userDataId: currentSelectedUserId,
        ).future,
      );
      posts = await ref.read(
        fetchPostsUserProvider(
          userDataId: myUserData!.userDataId,
          language: currentLanguage,
        ).future,
      );
      timeSlots = await FirebaseUserTimeSlots.fetchUserTimeSlots(
        FirebaseAuth.instance.currentUser!.uid,
      );
      promptsData = await ref.read(
        getUserPromptsProvider(
          userDataId: myUserData!.userDataId,
          language: currentLanguage,
        ).future,
      );
      currentSelectedUser = userData.values.first;

      selectedUserName = userData.values.first;
    } else {
      selectedUserName = myUserData!.userName;
      myUserData = await ref.read(
        getUserDataUsingDataIdProvider(
          userDataId: usersDataList[0].keys.first,
        ).future,
      );

      posts = await ref.read(
        fetchPostsUserProvider(
          userDataId: myUserData!.userDataId,
          language: currentLanguage,
        ).future,
      );

      timeSlots = await FirebaseUserTimeSlots.fetchUserTimeSlots(
        FirebaseAuth.instance.currentUser!.uid,
      );
      promptsData = await ref.read(
        getUserPromptsProvider(
          userDataId: myUserData!.userDataId,
          language: currentLanguage,
        ).future,
      );
    }

    typeOfUser = await ref.read(getUserTypesFromSettingsProvider.future);

    if (myUserData != null) {
      SystemPrompt systemPrompt = await FirebaseUserData.fetchPromptsForUser(
        userDataId: myUserData!.userDataId,
      );
      userProfile = myUserData!.userProfilePic;
      userTagline = myUserData!.tagLine;
      userType = myUserData!.userType;
      userName = myUserData!.userName;
      userDataId = myUserData!.userDataId;
      personaController.text = systemPrompt.persona;
      knowledgeBaseController.text = systemPrompt.knowledgeBase;
      backStoryController.text = systemPrompt.backStory;
      descriptionController.text = myUserData!.description;
      taglineController.text = myUserData!.tagLine;
      setState(() {});

      if (userType == "system") {
        masterServices = await FirebaseSettings.getMasterServices();
        Map<String, dynamic>? userServiceData =
            await FirebaseUserData.fetchUserServicesCollection(
              myUserData!.userDataId,
            );
        if (userServiceData.isNotEmpty) {
          selectedService = userServiceData['services_collection'] ?? "";
          serviceDescriptionController.text =
              userServiceData['service_description'] ?? "";
          selectedServices = userServiceData['services_list'] ?? [];
        }
        if (selectedService.isNotEmpty) {
          availableServices = await FirebaseUserData.fetchMasterServices(
            selectedService,
          );
        }

        masterProductsCollections = await FirebaseSettings.getMasterProducts();

        Map<String, dynamic>? userProductData =
            await FirebaseUserData.fetchUserProductsCollection(
              myUserData!.userDataId,
            );
        if (userProductData.isNotEmpty) {
          selectedProductsCollection =
              userProductData['products_collection'] ?? "";
          productDescriptionController.text =
              userProductData['products_description'] ?? "";
          categories = await FirebaseUserData.fetchUserCategoriesWithProducts(
            myUserData!.userDataId,
            selectedProductsCollection,
          );
        }

        // if (selectedProductsCollection.isNotEmpty) {
        //   availableProductsList =
        //       await FirebaseUserData.fetchMasterProductsList(
        //           categoryName: selectedProductsCategories,
        //           masterCollection: selectedProductsCollection);
        // }
      }

      Map<String, dynamic> birthDetails =
          await FirebaseUserDetails.fetchBirthDetails(userDataId: userDataId);

      if (birthDetails.isNotEmpty) {
        _dateOfBirthController.text = birthDetails["dateOfBirth"] ?? "";
        _placeOfBirthController.text = birthDetails["placeOfBirth"] ?? "";
        _timeOfBirthController.text = birthDetails["timeOfBirth"] ?? "";
      } else {
        _dateOfBirthController.text = "";
        _placeOfBirthController.text = "";
        _timeOfBirthController.text = "";
      }

      Map<String, dynamic> workDetails =
          await FirebaseUserDetails.fetchWorkDetails(userDataId: userDataId);

      if (workDetails.isNotEmpty) {
        _jobTitleController.text = workDetails["jobTitle"] ?? "";
        _companyNameController.text = workDetails["companyName"] ?? "";
        _experienceController.text = workDetails["yearsOfExperience"] ?? "";
      } else {
        _experienceController.text = "";
        _companyNameController.text = "";
        _jobTitleController.text = "";
      }

      Map<String, dynamic> familyDetails =
          await FirebaseUserDetails.fetchFamilyDetails(userDataId: userDataId);

      if (familyDetails.isNotEmpty) {
        _fatherNameController.text = familyDetails["fatherName"] ?? "";
        _motherNameController.text = familyDetails["motherName"] ?? "";
        _siblingsController.text = familyDetails["numberOfSiblings"] ?? "";
      } else {
        _siblingsController.text = "";
        _motherNameController.text = "";
        _fatherNameController.text = "";
      }

      Map<String, dynamic> astroDetails =
          await FirebaseUserDetails.fetchAstroDetails(userDataId: userDataId);

      if (astroDetails.isNotEmpty) {
        _zodiacSignController.text = astroDetails["astroDetails"] ?? "";
      } else {
        _zodiacSignController.text = "";
      }
      try {
        List<Map<String, dynamic>>? tempUserRoutes =
            await FirebaseUserData.getUserRoutes(userDataId: userDataId);
        if (tempUserRoutes != null) {
          userRoutes = tempUserRoutes;
        }
        userRoles.clear();

        userRoles = await FirebaseUserData.fetchUserRoles(
          userDataId: userDataId,
        );
        _initializeControllers();
      } catch (e) {
        print("fetching userRoles failed");
      }
    }
    adminCheck = ref.read(getIsAdminProvider);
    isAnonymous = FirebaseAuth.instance.currentUser!.isAnonymous;
    setState(() {});
  }

  void filterUsers(String query) {
    List<Map<String, dynamic>> filtered = usersDataList.where((user) {
      String userName = user.values.first.toLowerCase();
      return userName.contains(query.toLowerCase());
    }).toList();

    setState(() {
      filteredUsers = filtered;
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _tabController2.dispose();
    _tabController3.dispose();
    _aboutMeScrollController.dispose();
    _birthDetailsScrollController.dispose();
    _postsScrollController.dispose();
    _rolesScrollController.dispose();
    for (var controller in _roleNameControllers) {
      controller.dispose();
    }
    for (var controller in _roleDescriptionControllers) {
      controller.dispose();
    }
    for (var controller in _roleNumbersControllers) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      endDrawer: ProfileDrawer(
        homeUserName: userName,
        myUserDataId: userDataId,
        userProfile: userProfile,
        userTagline: userTagline,
        updateProfile: () async {
          final image = await ImagePickerWeb.getImageAsBytes();
          String fileName = DateTime.now().millisecondsSinceEpoch.toString();
          setState(() {
            imageFile = image!;
          });
          String downLoadUrl = await _uploadFile(
            filename: fileName,
            userDataid: myUserData!.userDataId,
            userName: myUserData!.userName,
          );
          userProfile = downLoadUrl;
          setState(() {});
        },
        isUpdateProfile: true,
        onLogOut: () {
          isAnonymous = true;
          context.go("/");
          setState(() {});
        },
        isAdmin: adminCheck,
        isChat: false,
        isHome: true,
        isAnonymous: isAnonymous,
      ),
      drawer: ProfileSwitchDrawer(
        homeUserName: userName,
        myUserDataId: userDataId,
        userProfile: userProfile,
        userTagline: userTagline,
        filteredUsers: filteredUsers,
        isBusiness: isBusiness,
        filterUsers: filterUsers,
        isProfile: true,
        profileToggleSelect: [
          _selectedIndex == 0,
          _selectedIndex == 1,
          _selectedIndex == 2,
        ],
        profileToggleOnPress: (index) {
          _onItemTapped(index);
        },
        userClick: (tappedUser) async {
          setState(() {
            selectedUserName = tappedUser;
          });

          // Find the userData corresponding to the selected user name
          Map<String, dynamic> userData = usersDataList.firstWhere(
            (userData) => userData.containsValue(selectedUserName),
          );

          String userDataKey = userData.keys.first; // Get the key
          await ref.read(
            setCurrentUserDataIdProvider(currentUserId: userDataKey).future,
          );
          currentSelectedUser = selectedUserName;
          myUserData = await ref.read(
            getUserDataUsingDataIdProvider(userDataId: userDataKey).future,
          );

          knowledgeBaseController.clear();
          descriptionController.clear();
          backStoryController.clear();
          taglineController.clear();
          userRoutes.clear();
          posts = [];
          promptsData = [];
          posts = await ref.read(
            fetchPostsUserProvider(
              userDataId: myUserData!.userDataId,
              language: currentLanguage,
            ).future,
          );
          timeSlots = await FirebaseUserTimeSlots.fetchUserTimeSlots(
            FirebaseAuth.instance.currentUser!.uid,
          );
          promptsData = await ref.read(
            getUserPromptsProvider(
              userDataId: myUserData!.userDataId,
              language: currentLanguage,
            ).future,
          );

          if (myUserData != null) {
            SystemPrompt systemPrompt =
                await FirebaseUserData.fetchPromptsForUser(
                  userDataId: myUserData!.userDataId,
                );
            userProfile = myUserData!.userProfilePic;
            userType = myUserData!.userType;
            userTagline = myUserData!.tagLine;
            userName = myUserData!.userName;
            selectedUserName = myUserData!.userName;
            userDataId = myUserData!.userDataId;
            personaController.text = systemPrompt.persona;
            knowledgeBaseController.text = systemPrompt.knowledgeBase;
            backStoryController.text = systemPrompt.backStory;
            descriptionController.text = myUserData!.description;
            taglineController.text = myUserData!.tagLine;

            if (userType == "system") {
              masterServices = await FirebaseSettings.getMasterServices();
              Map<String, dynamic>? userServiceData =
                  await FirebaseUserData.fetchUserServicesCollection(
                    myUserData!.userDataId,
                  );
              if (userServiceData.isNotEmpty) {
                selectedService = userServiceData['services_collection'] ?? "";
                serviceDescriptionController.text =
                    userServiceData['service_description'] ?? "";
                selectedServices = userServiceData['services_list'] ?? "";
              }

              if (selectedService.isNotEmpty) {
                availableServices = await FirebaseUserData.fetchMasterServices(
                  selectedService,
                );
              }

              Map<String, dynamic>? userProductData =
                  await FirebaseUserData.fetchUserProductsCollection(
                    myUserData!.userDataId,
                  );
              if (userProductData.isNotEmpty) {
                selectedProductsCollection =
                    userProductData['products_collection'] ?? "";
                productDescriptionController.text =
                    userProductData['products_description'] ?? "";
                categories =
                    await FirebaseUserData.fetchUserCategoriesWithProducts(
                      myUserData!.userDataId,
                      selectedProductsCollection,
                    );
              }

              // if (selectedProductsCollection.isNotEmpty) {
              //   availableProductsList =
              //       await FirebaseUserData.fetchMasterProductsList(
              //           categoryName: selectedProductsCategories,
              //           masterCollection: selectedProductsCollection);
              // }
            }
            Map<String, dynamic> birthDetails =
                await FirebaseUserDetails.fetchBirthDetails(
                  userDataId: userDataId,
                );

            if (birthDetails.isNotEmpty) {
              _dateOfBirthController.text = birthDetails["dateOfBirth"] ?? "";
              _placeOfBirthController.text = birthDetails["placeOfBirth"] ?? "";
              _timeOfBirthController.text = birthDetails["timeOfBirth"] ?? "";
            } else {
              _dateOfBirthController.text = "";
              _placeOfBirthController.text = "";
              _timeOfBirthController.text = "";
            }

            Map<String, dynamic> workDetails =
                await FirebaseUserDetails.fetchWorkDetails(
                  userDataId: userDataId,
                );

            if (workDetails.isNotEmpty) {
              _jobTitleController.text = workDetails["jobTitle"] ?? "";
              _companyNameController.text = workDetails["companyName"] ?? "";
              _experienceController.text =
                  workDetails["yearsOfExperience"] ?? "";
            } else {
              _experienceController.text = "";
              _companyNameController.text = "";
              _jobTitleController.text = "";
            }

            Map<String, dynamic> familyDetails =
                await FirebaseUserDetails.fetchFamilyDetails(
                  userDataId: userDataId,
                );

            if (familyDetails.isNotEmpty) {
              _fatherNameController.text = familyDetails["fatherName"] ?? "";
              _motherNameController.text = familyDetails["motherName"] ?? "";
              _siblingsController.text =
                  familyDetails["numberOfSiblings"] ?? "";
            } else {
              _siblingsController.text = "";
              _motherNameController.text = "";
              _fatherNameController.text = "";
            }

            Map<String, dynamic> astroDetails =
                await FirebaseUserDetails.fetchAstroDetails(
                  userDataId: userDataId,
                );

            if (astroDetails.isNotEmpty) {
              _zodiacSignController.text = astroDetails["astroDetails"] ?? "";
            } else {
              _zodiacSignController.text = "";
            }
            try {
              List<Map<String, dynamic>>? tempUserRoutes =
                  await FirebaseUserData.getUserRoutes(userDataId: userDataId);
              if (tempUserRoutes != null) {
                userRoutes = tempUserRoutes;
              }
              userRoles.clear();
              userRoles = await FirebaseUserData.fetchUserRoles(
                userDataId: userDataId,
              );
              _initializeControllers();
            } catch (e) {
              print("fetching userRoles failed");
            }
          }
          responses.clear();
          setState(() {});
        },
        screenHeight: screenHeight,
        screenWidth: screenWidth,
        selectedUserName: selectedUserName,
        currentSelectedUser: currentSelectedUser,
        myUserData: myUserData,
        personaController: personaController,
        knowledgeBaseController: knowledgeBaseController,
        backStoryController: backStoryController,
        descriptionController: descriptionController,
        taglineController: taglineController,
      ),
      body: SafeArea(
        child: SizedBox(
          height: screenHeight,
          // width: screenWidth,
          child: GestureDetector(
            child: Row(
              children: [
                if (screenWidth < 600)
                  SizedBox(
                    height: screenHeight,
                    child: Stack(
                      alignment: Alignment.topLeft,
                      children: [
                        Builder(
                          builder: (context) {
                            return InkWell(
                              onTap: () {
                                Scaffold.of(context).openDrawer();
                              },
                              child: const Padding(
                                padding: EdgeInsets.only(top: 20.0, left: 5),
                                child: Icon(IconlyLight.profile),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                if (screenWidth > 600)
                  Container(
                    height: screenHeight,
                    width: screenWidth < 1000 ? 300 : 500,
                    // color: const Color(0xffFFF4F4),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(40),
                        bottomRight: Radius.circular(40),
                      ),
                      shape: BoxShape.rectangle,
                      color: ColorManager.sourcingLight,
                      boxShadow: [
                        BoxShadow(
                          offset: const Offset(2, -2),
                          blurRadius: 2,
                          spreadRadius: 6,
                          color: Colors.black.withOpacity(0.1),
                          inset: true,
                        ),
                        BoxShadow(
                          offset: const Offset(-2, -2),
                          blurRadius: 2,
                          spreadRadius: 1,
                          color: Colors.black.withOpacity(0.3),
                          inset: true,
                        ),
                        BoxShadow(
                          offset: const Offset(2, 2),
                          blurRadius: 2,
                          spreadRadius: 1,
                          color: Colors.black.withOpacity(0.3),
                          inset: true,
                        ),
                        BoxShadow(
                          offset: const Offset(2, -2),
                          blurRadius: 2,
                          spreadRadius: 1,
                          color: Colors.black.withOpacity(0.3),
                          inset: true,
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        SizedBox(height: 10),
                        ToggleButtons(
                          isSelected: [
                            _selectedIndex == 0,
                            _selectedIndex == 1,
                            if (userType == "system") _selectedIndex == 2,
                          ],
                          borderRadius: BorderRadius.circular(20),
                          selectedBorderColor: ColorManager.vanillaPrimary,
                          selectedColor: Colors.white,
                          fillColor: ColorManager.vanillaPrimary,
                          color: Colors.black,
                          onPressed: _onItemTapped,
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.0),
                              child: Text("About"),
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.0),
                              child: Text("Personality"),
                            ),
                            if (userType == "system")
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.0),
                                child: Text("Business"),
                              ),
                          ],
                        ),
                        Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: TextField(
                            style: GoogleFonts.raleway(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                            onChanged: (value) {
                              filterUsers(value);
                              // filterPrompts(value);
                              setState(() {});
                            },
                            decoration: InputDecoration(
                              hintText: "Search user",
                              prefixIcon: const Icon(Icons.search),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: BorderSide.none,
                              ),
                              filled: true,
                              fillColor: Colors.white.withOpacity(0.8),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: screenHeight - 155,
                          width: screenWidth < 1000 ? 290 : 462,
                          child: SingleChildScrollView(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment
                                  .start, // Adjust this based on your layout preference
                              children: List.generate(
                                filteredUsers.length.clamp(
                                  0,
                                  filteredUsers.length,
                                ), // Ensure the length is between 0 and 5
                                (index) => Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 4,
                                  ),
                                  child: GestureDetector(
                                    onTap: () async {
                                      knowledgeBaseController.clear();
                                      descriptionController.clear();
                                      backStoryController.clear();
                                      taglineController.clear();
                                      posts = [];
                                      promptsData = [];
                                      userRoutes.clear();
                                      setState(() {
                                        selectedUserName =
                                            filteredUsers[index].values.first;
                                      });

                                      // Find the userData corresponding to the selected user name
                                      Map<String, dynamic> userData =
                                          usersDataList.firstWhere(
                                            (userData) =>
                                                userData.containsValue(
                                                  selectedUserName,
                                                ),
                                          );

                                      String userDataKey =
                                          userData.keys.first; // Get the key
                                      await ref.read(
                                        setCurrentUserDataIdProvider(
                                          currentUserId: userDataKey,
                                        ).future,
                                      );
                                      currentSelectedUser = selectedUserName;
                                      myUserData = await ref.read(
                                        getUserDataUsingDataIdProvider(
                                          userDataId: userDataKey,
                                        ).future,
                                      );
                                      userType = myUserData!.userType;

                                      posts = await ref.read(
                                        fetchPostsUserProvider(
                                          userDataId: myUserData!.userDataId,
                                          language: currentLanguage,
                                        ).future,
                                      );
                                      timeSlots =
                                          await FirebaseUserTimeSlots.fetchUserTimeSlots(
                                            FirebaseAuth
                                                .instance
                                                .currentUser!
                                                .uid,
                                          );
                                      promptsData = await ref.read(
                                        getUserPromptsProvider(
                                          userDataId: myUserData!.userDataId,
                                          language: currentLanguage,
                                        ).future,
                                      );

                                      if (myUserData != null) {
                                        SystemPrompt systemPrompt =
                                            await FirebaseUserData.fetchPromptsForUser(
                                              userDataId:
                                                  myUserData!.userDataId,
                                            );
                                        userProfile =
                                            myUserData!.userProfilePic;
                                        userTagline = myUserData!.tagLine;
                                        userName = myUserData!.userName;
                                        selectedUserName = myUserData!.userName;
                                        // promptId = myUserData!.promptsId;
                                        userDataId = myUserData!.userDataId;
                                        personaController.text =
                                            systemPrompt.persona;
                                        knowledgeBaseController.text =
                                            systemPrompt.knowledgeBase;
                                        backStoryController.text =
                                            systemPrompt.backStory;
                                        descriptionController.text =
                                            myUserData!.description;
                                        taglineController.text =
                                            myUserData!.tagLine;
                                        if (userType == "system") {
                                          masterServices =
                                              await FirebaseSettings.getMasterServices();
                                          Map<String, dynamic>?
                                          userServiceData =
                                              await FirebaseUserData.fetchUserServicesCollection(
                                                myUserData!.userDataId,
                                              );
                                          if (userServiceData.isNotEmpty) {
                                            selectedService =
                                                userServiceData['services_collection'] ??
                                                "";
                                            serviceDescriptionController.text =
                                                userServiceData['service_description'] ??
                                                "";
                                            selectedServices =
                                                userServiceData['services_list'] ??
                                                "";
                                          }
                                          if (selectedService.isNotEmpty) {
                                            availableServices =
                                                await FirebaseUserData.fetchMasterServices(
                                                  selectedService,
                                                );
                                          }

                                          Map<String, dynamic>?
                                          userProductData =
                                              await FirebaseUserData.fetchUserProductsCollection(
                                                myUserData!.userDataId,
                                              );
                                          if (userProductData.isNotEmpty) {
                                            selectedProductsCollection =
                                                userProductData['products_collection'] ??
                                                "";
                                            productDescriptionController.text =
                                                userProductData['products_description'] ??
                                                "";
                                            categories =
                                                await FirebaseUserData.fetchUserCategoriesWithProducts(
                                                  myUserData!.userDataId,
                                                  selectedProductsCollection,
                                                );
                                          }

                                          // if (selectedProductsCollection
                                          //     .isNotEmpty) {
                                          //   availableProductsList =
                                          //       await FirebaseUserData
                                          //           .fetchMasterProductsList(
                                          //               categoryName:
                                          //                   selectedProductsCategories,
                                          //               masterCollection:
                                          //                   selectedProductsCollection);
                                          // }
                                        }
                                        Map<String, dynamic> birthDetails =
                                            await FirebaseUserDetails.fetchBirthDetails(
                                              userDataId: userDataId,
                                            );

                                        if (birthDetails.isNotEmpty) {
                                          _dateOfBirthController.text =
                                              birthDetails["dateOfBirth"] ?? "";
                                          _placeOfBirthController.text =
                                              birthDetails["placeOfBirth"] ??
                                              "";
                                          _timeOfBirthController.text =
                                              birthDetails["timeOfBirth"] ?? "";
                                        } else {
                                          _dateOfBirthController.text = "";
                                          _placeOfBirthController.text = "";
                                          _timeOfBirthController.text = "";
                                        }

                                        Map<String, dynamic> workDetails =
                                            await FirebaseUserDetails.fetchWorkDetails(
                                              userDataId: userDataId,
                                            );

                                        if (workDetails.isNotEmpty) {
                                          _jobTitleController.text =
                                              workDetails["jobTitle"] ?? "";
                                          _companyNameController.text =
                                              workDetails["companyName"] ?? "";
                                          _experienceController.text =
                                              workDetails["yearsOfExperience"] ??
                                              "";
                                        } else {
                                          _experienceController.text = "";
                                          _companyNameController.text = "";
                                          _jobTitleController.text = "";
                                        }

                                        Map<String, dynamic> familyDetails =
                                            await FirebaseUserDetails.fetchFamilyDetails(
                                              userDataId: userDataId,
                                            );

                                        if (familyDetails.isNotEmpty) {
                                          _fatherNameController.text =
                                              familyDetails["fatherName"] ?? "";
                                          _motherNameController.text =
                                              familyDetails["motherName"] ?? "";
                                          _siblingsController.text =
                                              familyDetails["numberOfSiblings"] ??
                                              "";
                                        } else {
                                          _siblingsController.text = "";
                                          _motherNameController.text = "";
                                          _fatherNameController.text = "";
                                        }

                                        Map<String, dynamic> astroDetails =
                                            await FirebaseUserDetails.fetchAstroDetails(
                                              userDataId: userDataId,
                                            );

                                        if (astroDetails.isNotEmpty) {
                                          _zodiacSignController.text =
                                              astroDetails["astroDetails"] ??
                                              "";
                                        } else {
                                          _zodiacSignController.text = "";
                                        }
                                        try {
                                          List<Map<String, dynamic>>?
                                          tempUserRoutes =
                                              await FirebaseUserData.getUserRoutes(
                                                userDataId: userDataId,
                                              );
                                          if (tempUserRoutes != null) {
                                            userRoutes = tempUserRoutes;
                                          }
                                          userRoles.clear();
                                          userRoles =
                                              await FirebaseUserData.fetchUserRoles(
                                                userDataId: userDataId,
                                              );

                                          _initializeControllers();
                                        } catch (e) {
                                          print("fetching userRoles failed");
                                        }
                                      }

                                      responses.clear();
                                      setState(() {});
                                    },
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 4.0,
                                      ),
                                      child: HoverContainer(
                                        text: filteredUsers[index].values.first,
                                        screenWidth: screenWidth,
                                        selectedUserName: selectedUserName,
                                        onUpdateUsername: () async {
                                          typeOfUser = await ref.read(
                                            getUserTypesFromSettingsProvider
                                                .future,
                                          );
                                          showDialog(
                                            context: context,
                                            builder: (context) => UpdateUserNameDialog(
                                              selectedUsername:
                                                  selectedUserName,
                                              selectedUserId:
                                                  myUserData!.userId,
                                              selectedUserDataId: userDataId,
                                              onUpdateUsername: (newUserName) async {
                                                await fetchLocal();

                                                List<Map<String, dynamic>>
                                                filterPrompts(
                                                  List<Map<String, dynamic>>
                                                  prompts,
                                                ) {
                                                  return prompts.map((prompt) {
                                                    Map<String, dynamic>
                                                    filteredPrompt = Map.from(
                                                      prompt,
                                                    );
                                                    filteredPrompt.remove(
                                                      'promptsId',
                                                    );
                                                    filteredPrompt.remove(
                                                      'timeStamp',
                                                    );
                                                    return filteredPrompt;
                                                  }).toList();
                                                }

                                                List<Map<String, dynamic>>
                                                filteredPromptsData =
                                                    filterPrompts(promptsData);

                                                print(
                                                  "This are default filteredPrompt $filteredPromptsData",
                                                );

                                                List<Map<String, dynamic>>
                                                getDefaultPersonPrompts =
                                                    await FirebaseSettings.fetchDefaultPersonPrompts();

                                                print(
                                                  "This are default person $getDefaultPersonPrompts",
                                                );
                                                List<Map<String, dynamic>>
                                                filteredDefaultPersonPrompts =
                                                    filterPrompts(
                                                      getDefaultPersonPrompts,
                                                    );
                                                List<Map<String, dynamic>>
                                                getDefaultSystemPrompts =
                                                    await FirebaseSettings.fetchDefaultSystemPrompts();

                                                print(
                                                  "This are default system $getDefaultSystemPrompts",
                                                );
                                                List<Map<String, dynamic>>
                                                filteredDefaultSystemPrompts =
                                                    filterPrompts(
                                                      getDefaultSystemPrompts,
                                                    );

                                                // Sort the filtered lists to ensure consistent order
                                                filteredPromptsData.sort(
                                                  (a, b) => a['prompt']
                                                      .compareTo(b['prompt']),
                                                );
                                                filteredDefaultPersonPrompts
                                                    .sort(
                                                      (a, b) =>
                                                          a['prompt'].compareTo(
                                                            b['prompt'],
                                                          ),
                                                    );
                                                filteredDefaultSystemPrompts
                                                    .sort(
                                                      (a, b) =>
                                                          a['prompt'].compareTo(
                                                            b['prompt'],
                                                          ),
                                                    );

                                                // Compare filtered data to their corresponding default data
                                                bool isPersonTypeChanged =
                                                    myUserData!.userType ==
                                                        "person" &&
                                                    filteredPromptsData !=
                                                        filteredDefaultSystemPrompts;
                                                bool isSystemTypeChanged =
                                                    myUserData!.userType ==
                                                        "system" &&
                                                    filteredPromptsData !=
                                                        filteredDefaultPersonPrompts;

                                                // Delete prompts if they are different
                                                if (isPersonTypeChanged) {
                                                  await FirebasePrompts.deleteUserTypePagePrompts(
                                                    userDataId:
                                                        myUserData!.userDataId,
                                                    newPrompts:
                                                        getDefaultPersonPrompts,
                                                  );
                                                }

                                                if (isSystemTypeChanged) {
                                                  await FirebasePrompts.deleteUserTypePagePrompts(
                                                    userDataId:
                                                        myUserData!.userDataId,
                                                    newPrompts:
                                                        getDefaultSystemPrompts,
                                                  );
                                                }

                                                promptsData = await ref.read(
                                                  getUserPromptsProvider(
                                                    userDataId:
                                                        myUserData!.userDataId,
                                                    language: currentLanguage,
                                                  ).future,
                                                );
                                                setState(() {
                                                  selectedUserName =
                                                      newUserName;
                                                });
                                              },
                                              typeOfUser: typeOfUser,
                                              currentUserType:
                                                  myUserData!.userType,
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                if (isUserDetails)
                  SizedBox(
                    height: screenHeight,
                    width: screenWidth > 1000
                        ? screenWidth - 530
                        : screenWidth < 600
                        ? screenWidth - 58
                        : screenWidth - 420,
                    child: SingleChildScrollView(
                      // controller: _postsScrollController,
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          Center(
                            child: GestureDetector(
                              onTap: () {
                                context.go("/");
                              },
                              child: SvgPicture.asset(
                                "./assets/icon/vanilla_logo.svg",
                                height: 70,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: screenWidth > 1000
                                ? 800
                                : screenWidth < 600
                                ? screenWidth - 30
                                : 320,
                            height: 80,
                            child: TabBar(
                              controller: _tabController2,
                              labelColor: ColorManager.vanillaPrimary,
                              unselectedLabelColor: ColorManager.vanillaPrimary
                                  .withOpacity(0.4),
                              tabs: const [
                                // Tab(
                                //   text: "UserDetails",
                                //   icon: Icon(Icons.person),
                                // ),
                                Tab(text: "Details", icon: Icon(Icons.feed)),
                                Tab(text: "Posts", icon: Icon(Icons.feed)),
                                Tab(
                                  text: "Prompts",
                                  icon: Icon(Icons.question_answer),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: screenHeight - 190,
                            width: screenWidth > 1000
                                ? screenWidth - 530
                                : screenWidth < 600
                                ? screenWidth - 58
                                : screenWidth - 420,
                            child: TabBarView(
                              controller: _tabController2,
                              children: [
                                SingleChildScrollView(
                                  controller: _birthDetailsScrollController,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      const SizedBox(height: 30),

                                      _buildSection(
                                        title: "Birth Details",
                                        formFields: [
                                          _buildTextField(
                                            _dateOfBirthController,
                                            "Date of Birth",
                                          ),
                                          _buildTextField(
                                            _placeOfBirthController,
                                            "Place of Birth",
                                          ),
                                          _buildTextField(
                                            _timeOfBirthController,
                                            "Time of Birth",
                                          ),
                                        ],
                                        onUpdate: () async {
                                          if (_dateOfBirthController
                                                  .text
                                                  .isNotEmpty &&
                                              _placeOfBirthController
                                                  .text
                                                  .isNotEmpty &&
                                              _timeOfBirthController
                                                  .text
                                                  .isNotEmpty) {
                                            await FirebaseUserDetails.checkUserDetails(
                                              userDataId:
                                                  myUserData!.userDataId,
                                              userName: myUserData!.userName,
                                            );

                                            await FirebaseUserDetails.addBirthDetails(
                                              userDataId:
                                                  myUserData!.userDataId,
                                              dateOfBirth:
                                                  _dateOfBirthController.text,
                                              placeOfBirth:
                                                  _placeOfBirthController.text,
                                              timeOfBirth:
                                                  _timeOfBirthController.text,
                                            );

                                            CustomToast.successToast(
                                              context,
                                              "Successfully updated birth details",
                                              "",
                                            );
                                          } else {
                                            CustomToast.failureToast(
                                              context,
                                              "Failed to update birth details",
                                              "Fill all the field to update the birth details",
                                            );
                                          }
                                        },
                                      ),
                                      const SizedBox(height: 30),

                                      _buildSection(
                                        title: "Work Details",
                                        formFields: [
                                          _buildTextField(
                                            _jobTitleController,
                                            "Job Title",
                                          ),
                                          _buildTextField(
                                            _companyNameController,
                                            "Company Name",
                                          ),
                                          _buildTextField(
                                            _experienceController,
                                            "Years of Experience",
                                          ),
                                        ],
                                        onUpdate: () async {
                                          if (_jobTitleController
                                                  .text
                                                  .isNotEmpty &&
                                              _companyNameController
                                                  .text
                                                  .isNotEmpty &&
                                              _experienceController
                                                  .text
                                                  .isNotEmpty) {
                                            await FirebaseUserDetails.checkUserDetails(
                                              userDataId:
                                                  myUserData!.userDataId,
                                              userName: myUserData!.userName,
                                            );

                                            await FirebaseUserDetails.updateWorkDetails(
                                              userDataId:
                                                  myUserData!.userDataId,
                                              companyName:
                                                  _companyNameController.text,
                                              jobTitle:
                                                  _jobTitleController.text,
                                              yearsOfExperience:
                                                  _experienceController.text,
                                            );

                                            CustomToast.successToast(
                                              context,
                                              "Successfully updated Work details",
                                              "",
                                            );
                                          } else {
                                            CustomToast.failureToast(
                                              context,
                                              "Failed to update Work details",
                                              "Fill all the field to update the Work details",
                                            );
                                          }
                                        },
                                      ),
                                      const SizedBox(height: 30),
                                      // Family Details Section
                                      _buildSection(
                                        title: "Family Details",
                                        formFields: [
                                          _buildTextField(
                                            _fatherNameController,
                                            "Father's Name",
                                          ),
                                          _buildTextField(
                                            _motherNameController,
                                            "Mother's Name",
                                          ),
                                          _buildTextField(
                                            _siblingsController,
                                            "Number of Siblings",
                                          ),
                                        ],
                                        onUpdate: () async {
                                          if (_fatherNameController
                                                  .text
                                                  .isNotEmpty &&
                                              _motherNameController
                                                  .text
                                                  .isNotEmpty &&
                                              _siblingsController
                                                  .text
                                                  .isNotEmpty) {
                                            await FirebaseUserDetails.checkUserDetails(
                                              userDataId:
                                                  myUserData!.userDataId,
                                              userName: myUserData!.userName,
                                            );

                                            await FirebaseUserDetails.updateFamilyDetails(
                                              userDataId:
                                                  myUserData!.userDataId,
                                              fatherName:
                                                  _fatherNameController.text,
                                              motherName:
                                                  _motherNameController.text,
                                              numberOfSiblings:
                                                  _siblingsController.text,
                                            );

                                            CustomToast.successToast(
                                              context,
                                              "Successfully updated Family details",
                                              "",
                                            );
                                          } else {
                                            CustomToast.failureToast(
                                              context,
                                              "Failed to update Family details",
                                              "Fill all the field to update the Family details",
                                            );
                                          }
                                        },
                                      ),
                                      const SizedBox(height: 30),

                                      _buildSection(
                                        title: "Astro Details",
                                        formFields: [
                                          _buildTextField(
                                            _zodiacSignController,
                                            "Astro details",
                                          ),
                                        ],
                                        onUpdate: () async {
                                          if (_zodiacSignController
                                              .text
                                              .isNotEmpty) {
                                            await FirebaseUserDetails.checkUserDetails(
                                              userDataId:
                                                  myUserData!.userDataId,
                                              userName: myUserData!.userName,
                                            );

                                            await FirebaseUserDetails.updateAstroDetails(
                                              userDataId:
                                                  myUserData!.userDataId,
                                              astroDetails:
                                                  _zodiacSignController.text,
                                            );

                                            CustomToast.successToast(
                                              context,
                                              "Successfully updated Astro details",
                                              "",
                                            );
                                          } else {
                                            CustomToast.failureToast(
                                              context,
                                              "Failed to update Astro details",
                                              "Fill all the field to update the Astro details",
                                            );
                                          }
                                        },
                                      ),

                                      SizedBox(height: 40),
                                    ],
                                  ),
                                ),
                                Center(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8.0,
                                    ),
                                    child: SizedBox(
                                      height: screenHeight,
                                      width: 500,
                                      child: GridView.builder(
                                        shrinkWrap: true,
                                        controller: _postsScrollController,
                                        gridDelegate:
                                            SliverGridDelegateWithFixedCrossAxisCount(
                                              crossAxisCount:
                                                  2, // 2 items per row
                                              // childAspectRatio: 60 / 5,
                                              crossAxisSpacing:
                                                  10, // Space between columns
                                              mainAxisSpacing:
                                                  20, // Space between rows
                                            ),
                                        itemCount: posts.length,
                                        itemBuilder: (BuildContext context, int index) {
                                          if (posts.isNotEmpty) {
                                            return SizedBox(
                                              height: 100,
                                              child: Featured(
                                                userName: myUserData!.userName,
                                                userProfile: userProfile,
                                                imageUrl: posts[index].imageUrl,
                                                isVideo: posts[index].isVideo,
                                                text: posts[index].text,
                                                videoUrl: posts[index].videoUrl,
                                                showEdit: true,
                                                otherUserDataId: "",
                                                myUserDataId:
                                                    myUserData!.userDataId,
                                                onPressDelete: () async {
                                                  showDialog(
                                                    context: context,
                                                    builder: (context) => DeletePost(
                                                      postId:
                                                          posts[index].postId,
                                                      deletePost: () async {
                                                        try {
                                                          await ref.read(
                                                            deletePostProvider(
                                                              postId:
                                                                  posts[index]
                                                                      .postId,
                                                              userDataId:
                                                                  userDataId,
                                                            ).future,
                                                          );

                                                          String url =
                                                              posts[index]
                                                                  .imageUrl
                                                                  .isEmpty
                                                              ? posts[index]
                                                                    .videoUrl
                                                              : posts[index]
                                                                    .imageUrl;

                                                          String fileName =
                                                              extractFileName(
                                                                url,
                                                              );
                                                          String fileType =
                                                              getFileType(
                                                                fileName,
                                                              );

                                                          if (fileType ==
                                                              "image") {
                                                            FirebaseStorage
                                                            storage =
                                                                FirebaseStorage
                                                                    .instance;
                                                            Reference
                                                            reference = storage
                                                                .ref()
                                                                .child(
                                                                  'userDataPosts/$userName/image/$fileName',
                                                                );
                                                            await reference
                                                                .delete();
                                                          }

                                                          posts = await ref.read(
                                                            fetchPostsUserProvider(
                                                              userDataId:
                                                                  myUserData!
                                                                      .userDataId,
                                                              language:
                                                                  currentLanguage,
                                                            ).future,
                                                          );
                                                          promptsData = await ref.read(
                                                            getUserPromptsProvider(
                                                              userDataId:
                                                                  myUserData!
                                                                      .userDataId,
                                                              language:
                                                                  currentLanguage,
                                                            ).future,
                                                          );
                                                          Navigator.of(
                                                            context,
                                                          ).pop();
                                                          setState(() {});
                                                          CustomToast.successToast(
                                                            context,
                                                            "Post deleted",
                                                            "Feel free to add new posts!",
                                                          );
                                                        } catch (e) {
                                                          CustomToast.failureToast(
                                                            context,
                                                            "Fai deleted",
                                                            "Feel free to add new posts!",
                                                          );
                                                        }

                                                        Navigator.of(
                                                          context,
                                                        ).pop();
                                                      },
                                                    ),
                                                  );
                                                },
                                                onPressEdit: () {
                                                  showDialog(
                                                    context: context,
                                                    builder: (context) => EditPosts(
                                                      language:
                                                          posts[index].language,
                                                      position:
                                                          posts[index].position,
                                                      postId:
                                                          posts[index].postId,
                                                      onPressEdit: () async {
                                                        posts = await ref.read(
                                                          fetchPostsUserProvider(
                                                            userDataId:
                                                                myUserData!
                                                                    .userDataId,
                                                            language:
                                                                currentLanguage,
                                                          ).future,
                                                        );
                                                        setState(() {});
                                                        String url =
                                                            posts[index]
                                                                .imageUrl
                                                                .isEmpty
                                                            ? posts[index]
                                                                  .videoUrl
                                                            : posts[index]
                                                                  .imageUrl;

                                                        String fileName =
                                                            extractFileName(
                                                              url,
                                                            );
                                                        String fileType =
                                                            getFileType(
                                                              fileName,
                                                            );

                                                        if (fileType ==
                                                            "image") {
                                                          FirebaseStorage
                                                          storage =
                                                              FirebaseStorage
                                                                  .instance;
                                                          Reference
                                                          reference = storage
                                                              .ref()
                                                              .child(
                                                                'userDataPosts/$userName/image/$fileName',
                                                              );
                                                          await reference
                                                              .delete();
                                                        } else {
                                                          FirebaseStorage
                                                          storage =
                                                              FirebaseStorage
                                                                  .instance;
                                                          Reference
                                                          reference = storage
                                                              .ref()
                                                              .child(
                                                                'userDataPosts/$userName/video/$fileName',
                                                              );

                                                          await reference
                                                              .delete();
                                                        }

                                                        Navigator.of(
                                                          context,
                                                        ).pop();

                                                        setState(() {});
                                                      },
                                                      myUserData: myUserData,
                                                      postImageUrl:
                                                          posts[index].imageUrl,
                                                      postText:
                                                          posts[index].text,
                                                    ),
                                                  );
                                                },
                                                // myUserData: myUserData,
                                                // otherUserData: userData
                                              ),
                                            );
                                          } else {
                                            return const Center(
                                              child: Text("No posts"),
                                            );
                                          }
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                                Center(
                                  child: LayoutBuilder(
                                    builder: (context, constraints) {
                                      double screenWidth = constraints.maxWidth;

                                      // Define if the screen is mobile based on width
                                      bool isMobile = screenWidth < 600;

                                      return SizedBox(
                                        width: isMobile
                                            ? screenWidth * 0.9
                                            : 600, // Adjust width for mobile and larger screens
                                        child: Column(
                                          children: [
                                            SizedBox(height: 20),

                                            if (promptsData.isNotEmpty)
                                              isMobile
                                                  ? Column(
                                                      // Use Column for mobile view
                                                      children: [
                                                        _buildPromptList(
                                                          isMobile,
                                                        ),
                                                        SizedBox(height: 20),
                                                        _buildResponseList(
                                                          isMobile,
                                                        ),
                                                      ],
                                                    )
                                                  : Row(
                                                      // Use Row for larger screen view
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        _buildPromptList(
                                                          isMobile,
                                                        ),
                                                        _buildResponseList(
                                                          isMobile,
                                                        ),
                                                      ],
                                                    ),

                                            // Button Area (Add prompt and Add response)
                                            SizedBox(
                                              width: isMobile
                                                  ? screenWidth * 0.9
                                                  : 400, // Adjust button container width
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceAround,
                                                children: [
                                                  CustomButton(
                                                    text: "Add prompt",
                                                    bgColor: ColorManager
                                                        .vanillaPrimary,
                                                    onPressed: () {
                                                      showDialog(
                                                        context: context,
                                                        builder: (context) {
                                                          return AddPrompts(
                                                            promptsController:
                                                                promptsController,
                                                            onPress: (selectedLanguage) async {
                                                              print(
                                                                "Tapped on press",
                                                              );
                                                              promptsData = [];
                                                              try {
                                                                await ref.read(
                                                                  addPromptProvider(
                                                                    prompt: PromptsModel(
                                                                      language:
                                                                          selectedLanguage,
                                                                      promptsId:
                                                                          "",
                                                                      prompt: promptsController
                                                                          .text
                                                                          .toString(),
                                                                      responses:
                                                                          [],
                                                                      timeStamp:
                                                                          Timestamp.now(),
                                                                    ),
                                                                    userDataId:
                                                                        myUserData!
                                                                            .userDataId,
                                                                    userName:
                                                                        myUserData!
                                                                            .userName,
                                                                    // ),
                                                                  ).future,
                                                                );
                                                                promptsData = await ref.read(
                                                                  getUserPromptsProvider(
                                                                    userDataId:
                                                                        myUserData!
                                                                            .userDataId,
                                                                    language:
                                                                        currentLanguage,
                                                                  ).future,
                                                                );

                                                                print(
                                                                  "This is promptsData $promptsData",
                                                                );
                                                                setState(() {});
                                                              } catch (e) {
                                                                print(
                                                                  "This is the error ${e.toString()}",
                                                                );
                                                              }
                                                              promptsController
                                                                  .clear();
                                                              Navigator.of(
                                                                context,
                                                              ).pop();
                                                            },
                                                          );
                                                        },
                                                      );
                                                    },
                                                    textColor: Colors.white,
                                                    width: isMobile
                                                        ? 120
                                                        : 160, // Responsive button width
                                                    height: isMobile
                                                        ? 40
                                                        : 50, // Responsive button height
                                                    borderRadius: 20,
                                                  ),
                                                  if (selectedPromptId
                                                          .isNotEmpty &&
                                                      promptsData.isNotEmpty)
                                                    CustomButton(
                                                      text: "Add response",
                                                      bgColor: ColorManager
                                                          .vanillaPrimary,
                                                      onPressed: () {
                                                        showDialog(
                                                          context: context,
                                                          builder: (context) {
                                                            return AddResponse(
                                                              onPress: () async {
                                                                await ref.read(
                                                                  addResponseProvider(
                                                                    userDataId:
                                                                        myUserData!
                                                                            .userDataId,
                                                                    promptId:
                                                                        selectedPromptId,
                                                                    responses:
                                                                        responseController
                                                                            .text,
                                                                  ).future,
                                                                );
                                                                responses.add(
                                                                  responseController
                                                                      .text,
                                                                );
                                                                responseController
                                                                    .clear();
                                                                setState(() {});
                                                                Navigator.of(
                                                                  context,
                                                                ).pop();
                                                              },
                                                              responseController:
                                                                  responseController,
                                                            );
                                                          },
                                                        );
                                                      },
                                                      textColor: Colors.white,
                                                      width: isMobile
                                                          ? 120
                                                          : 160,
                                                      height: isMobile
                                                          ? 40
                                                          : 50,
                                                      borderRadius: 20,
                                                    ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (isAbout)
                  SizedBox(
                    height: screenHeight,
                    width: screenWidth > 1000
                        ? screenWidth - 530
                        : screenWidth < 600
                        ? screenWidth - 58
                        : screenWidth - 420,
                    child: SingleChildScrollView(
                      controller: _aboutMeScrollController,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20),
                          Center(
                            child: GestureDetector(
                              onTap: () {
                                context.go("/");
                              },
                              child:
                                  // Image.asset(
                                  //   'assets/icon/vanilla_logo.png',
                                  //   height: 100, // Adjust height as needed
                                  //   width: 120, // Adjust width as needed
                                  // ),
                                  SvgPicture.asset(
                                    "./assets/icon/vanilla_logo.svg",
                                    height: 70,
                                  ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: screenWidth > 1000
                                ? 800
                                : screenWidth < 600
                                ? screenWidth - 30
                                : 320,
                            height: 80,
                            child: TabBar(
                              controller: _tabController,
                              labelColor: ColorManager.vanillaPrimary,
                              unselectedLabelColor: ColorManager.vanillaPrimary
                                  .withOpacity(0.4),
                              tabs: const [
                                Tab(text: "About Me", icon: Icon(Icons.person)),
                                Tab(text: "Roles", icon: Icon(Icons.person)),

                                Tab(text: "Routes", icon: Icon(Icons.map)),

                                Tab(text: "TimeSlots", icon: Icon(Icons.map)),
                                // Tab(
                                //   text: "Prompts",
                                //   icon: Icon(Icons.question_answer),
                                // ),
                              ],
                            ),
                          ),
                          SizedBox(
                            width:
                                // 400,
                                screenWidth < 600
                                ? screenWidth - 30
                                : screenWidth < 1000
                                ? screenWidth - 300
                                : screenWidth - 500,
                            height: screenHeight + 136,
                            child: TabBarView(
                              controller: _tabController,
                              // physics: AlwaysScrollableScrollPhysics(),
                              children: <Widget>[
                                Center(
                                  child: Column(
                                    children: [
                                      SizedBox(height: 40),
                                      const SizedBox(
                                        width: 400,
                                        child: Row(
                                          children: [
                                            Text(
                                              "Tagline : ",
                                              textAlign: TextAlign.left,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      SizedBox(
                                        height: 100,
                                        child: InputText(
                                          title: "",
                                          onPressed: () {},
                                          icon: Icons.abc,
                                          showIcon: false,
                                          titleOff: true,
                                          hintText: "Enter your tagline here",
                                          maxLines: 4,
                                          height: 100,
                                          width: 400,
                                          textEditingController:
                                              taglineController,
                                          heightMain: 100,
                                          textWidth: 399,
                                          widthMain: 400,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      // const SizedBox(
                                      //   width: 400,
                                      //   child: Row(
                                      //     children: [
                                      //       Text(
                                      //         "Persona : ",
                                      //         textAlign: TextAlign.left,
                                      //       ),
                                      //     ],
                                      //   ),
                                      // ),
                                      const SizedBox(
                                        width: 400,
                                        child: Row(
                                          children: [
                                            Text(
                                              "KnowledgeBase : ",
                                              textAlign: TextAlign.left,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      // SizedBox(
                                      //   height: 100,
                                      //   child: InputText(
                                      //     title: "",
                                      //     onPressed: () {},
                                      //     icon: Icons.abc,
                                      //     showIcon: false,
                                      //     titleOff: true,
                                      //     hintText: "Enter your Persona here",
                                      //     maxLines: 4,
                                      //     height: 100,
                                      //     width: 400,
                                      //     textEditingController: personaController,
                                      //     heightMain: 100,
                                      //     textWidth: 399,
                                      //     widthMain: 400,
                                      //   ),
                                      // ),
                                      SizedBox(
                                        height: 180,
                                        child: InputText(
                                          title: "",
                                          onPressed: () {},
                                          icon: Icons.abc,
                                          showIcon: false,
                                          titleOff: true,
                                          hintText:
                                              "Enter your knowledgeBase here",
                                          maxLines: 6,
                                          height: 160,
                                          width: 400,
                                          textEditingController:
                                              knowledgeBaseController,
                                          heightMain: 160,
                                          textWidth: 399,
                                          widthMain: 400,
                                        ),
                                      ),

                                      const SizedBox(height: 0),
                                      const SizedBox(
                                        width: 400,
                                        child: Row(
                                          children: [
                                            Text(
                                              "BackStory : ",
                                              textAlign: TextAlign.left,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      SizedBox(
                                        height: 180,
                                        child: InputText(
                                          title: "",
                                          onPressed: () {},
                                          icon: Icons.abc,
                                          showIcon: false,
                                          titleOff: true,
                                          hintText: "Enter your backStory here",
                                          maxLines: 6,
                                          height: 160,
                                          width: 400,
                                          textEditingController:
                                              backStoryController,
                                          heightMain: 160,
                                          textWidth: 399,
                                          widthMain: 400,
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 400,
                                        child: Row(
                                          children: [
                                            Text(
                                              "Description : ",
                                              textAlign: TextAlign.left,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      SizedBox(
                                        height: 180,
                                        child: InputText(
                                          title: "",
                                          onPressed: () {},
                                          icon: Icons.abc,
                                          showIcon: false,
                                          titleOff: true,
                                          hintText:
                                              "Enter your description here",
                                          maxLines: 6,
                                          height: 160,
                                          width: 400,
                                          textEditingController:
                                              descriptionController,
                                          heightMain: 160,
                                          textWidth: 399,
                                          widthMain: 400,
                                        ),
                                      ),

                                      CustomButton(
                                        width: 200,
                                        text: "Update",
                                        bgColor: ColorManager.vanillaPrimary,
                                        onPressed: () async {
                                          try {
                                            if (taglineController
                                                .text
                                                .isNotEmpty) {
                                              await ref.read(
                                                updateTaglineProvider(
                                                  userId: userDataId,
                                                  tagLine:
                                                      taglineController.text,
                                                ).future,
                                              );
                                            }

                                            // if (personaController.text.isNotEmpty) {
                                            //   await ref.read(updatePersonaProvider(
                                            //           userId: userDataId,
                                            //           persona: personaController.text)
                                            //       .future);
                                            // }

                                            if (knowledgeBaseController
                                                .text
                                                .isNotEmpty) {
                                              await FirebaseUserData.updateSystemPromptByType(
                                                newPrompt:
                                                    knowledgeBaseController
                                                        .text,
                                                type: 'knowledgebase',
                                                userDataId: userDataId,
                                              );
                                            }
                                            if (backStoryController
                                                .text
                                                .isNotEmpty) {
                                              await FirebaseUserData.updateSystemPromptByType(
                                                newPrompt:
                                                    backStoryController.text,
                                                type: 'backStory',
                                                userDataId: userDataId,
                                              );
                                            }

                                            if (descriptionController
                                                .text
                                                .isNotEmpty) {
                                              await ref.read(
                                                updateDescriptionProvider(
                                                  userId: userDataId,
                                                  description:
                                                      descriptionController
                                                          .text,
                                                ).future,
                                              );
                                            }
                                            CustomToast.successToast(
                                              context,
                                              "Updated aboutme",
                                              "Updated Successfully",
                                            );
                                          } catch (e) {
                                            CustomToast.failureToast(
                                              context,
                                              "Error updating aboutme",
                                              e.toString(),
                                            );
                                          }
                                        },
                                        textColor: Colors.white,
                                        height: 50,
                                        borderRadius: 20,
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  child: SingleChildScrollView(
                                    controller: _rolesScrollController,
                                    child: Column(
                                      children: [
                                        SizedBox(height: 10),
                                        userRoles.isEmpty
                                            ? Center(
                                                child: Text('No roles found.'),
                                              )
                                            : ListView.builder(
                                                shrinkWrap: true,
                                                itemCount: userRoles.length,
                                                itemBuilder: (context, index) {
                                                  return _buildRoleSection(
                                                    index,
                                                    true,
                                                  );
                                                },
                                              ),
                                        Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: ElevatedButton(
                                            onPressed: _addRole,
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: const [
                                                Icon(Icons.add),
                                                SizedBox(width: 8),
                                                Text('Add User Role'),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SingleChildScrollView(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      SizedBox(height: 20),
                                      Text("Routes associated with user"),
                                      SizedBox(height: 20),
                                      SizedBox(
                                        width: 400,
                                        child: ListView.builder(
                                          shrinkWrap: true,
                                          physics:
                                              NeverScrollableScrollPhysics(),
                                          itemCount: userRoutes.length,
                                          itemBuilder: (context, index) {
                                            final route = userRoutes[index];
                                            return Card(
                                              margin: EdgeInsets.all(8),
                                              child: ListTile(
                                                title: Text(
                                                  route['page_id'] ?? 'Unknown',
                                                ),
                                                subtitle: Text(
                                                  route['route'] ?? '',
                                                ),
                                                onTap: () {},
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                if (timeSlots.isEmpty)
                                  Center(
                                    child: Column(
                                      children: [
                                        Text("No Timeslots for the user"),
                                      ],
                                    ),
                                  ),
                                if (timeSlots.isNotEmpty)
                                  TimeSlotsList(timeSlots: timeSlots),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                if (isBusiness)
                  SizedBox(
                    height: screenHeight,
                    width: screenWidth > 1000
                        ? screenWidth - 530
                        : screenWidth < 600
                        ? screenWidth - 58
                        : screenWidth - 420,
                    child: SingleChildScrollView(
                      controller: _aboutMeScrollController,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          const SizedBox(height: 20),
                          Center(
                            child: GestureDetector(
                              onTap: () {
                                context.go("/");
                              },
                              child:
                                  // Image.asset(
                                  //   'assets/icon/vanilla_logo.png',
                                  //   height: 100, // Adjust height as needed
                                  //   width: 120, // Adjust width as needed
                                  // ),
                                  SvgPicture.asset(
                                    "./assets/icon/vanilla_logo.svg",
                                    height: 70,
                                  ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            width: screenWidth > 1000
                                ? 800
                                : screenWidth < 600
                                ? screenWidth - 30
                                : 320,
                            height: 80,
                            child: TabBar(
                              controller: _tabController3,
                              labelColor: ColorManager.vanillaPrimary,
                              unselectedLabelColor: ColorManager.vanillaPrimary
                                  .withOpacity(0.4),
                              tabs: const [
                                Tab(text: "Service", icon: Icon(Icons.person)),
                                Tab(text: "Products", icon: Icon(Icons.person)),
                              ],
                            ),
                          ),
                          SizedBox(
                            width:
                                // 400,
                                screenWidth < 600
                                ? screenWidth - 30
                                : screenWidth < 1000
                                ? screenWidth - 300
                                : screenWidth - 500,
                            height: screenHeight + 136,
                            child: TabBarView(
                              controller: _tabController3,
                              // physics: AlwaysScrollableScrollPhysics(),
                              children: <Widget>[
                                Center(
                                  child: Column(
                                    children: [
                                      SizedBox(height: 40),
                                      const SizedBox(
                                        width: 400,
                                        child: Row(
                                          children: [
                                            Text(
                                              "Service Collection : ",
                                              textAlign: TextAlign.left,
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 20),
                                      SizedBox(
                                        width: 400,
                                        child: DropdownButton<String>(
                                          hint: Text('Select Service'),
                                          value: selectedService,
                                          isExpanded: true,
                                          items: masterServices.map((
                                            String service,
                                          ) {
                                            return DropdownMenuItem<String>(
                                              value: service,
                                              child: Text(service),
                                            );
                                          }).toList(),
                                          onChanged: (String? newValue) async {
                                            Map<String, dynamic>?
                                            userServiceData =
                                                await FirebaseUserData.fetchUserServicesCollection(
                                                  myUserData!.userDataId,
                                                );
                                            if (userServiceData.isNotEmpty) {
                                              String tempselectedService =
                                                  userServiceData['services_collection'] ??
                                                  "";

                                              if (tempselectedService ==
                                                  newValue) {
                                                selectedService =
                                                    tempselectedService;
                                                selectedServices =
                                                    userServiceData['services_list'];
                                                serviceDescriptionController
                                                        .text =
                                                    userServiceData['service_description'];
                                                availableServices =
                                                    await FirebaseUserData.fetchMasterServices(
                                                      selectedService,
                                                    );
                                              }

                                              if (newValue! != "Not Selected" &&
                                                  tempselectedService !=
                                                      newValue) {
                                                availableServices =
                                                    await FirebaseUserData.fetchMasterServices(
                                                      newValue,
                                                    );
                                                serviceDescriptionController
                                                        .text =
                                                    "";
                                                selectedServices.clear();
                                              }
                                            }
                                            setState(() {
                                              selectedService = newValue!;
                                            });
                                          },
                                        ),
                                      ),
                                      SizedBox(height: 40),
                                      const SizedBox(
                                        width: 400,
                                        child: Row(
                                          children: [
                                            Text(
                                              "Service Description : ",
                                              textAlign: TextAlign.left,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      SizedBox(
                                        height: 100,
                                        child: InputText(
                                          title: "",
                                          onPressed: () {},
                                          icon: Icons.abc,
                                          showIcon: false,
                                          titleOff: true,
                                          hintText:
                                              "Enter your service Description here",
                                          maxLines: 4,
                                          height: 100,
                                          width: 400,
                                          textEditingController:
                                              serviceDescriptionController,
                                          heightMain: 100,
                                          textWidth: 399,
                                          widthMain: 400,
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Text("Selected Services:"),
                                      SizedBox(height: 20),
                                      Text("Services:"),
                                      selectedServices.isEmpty
                                          ? Text("No services added yet.")
                                          : SizedBox(
                                              width: 400,
                                              child: Column(
                                                children: selectedServices.map((
                                                  serviceId,
                                                ) {
                                                  Map<String, dynamic>?
                                                  service = availableServices
                                                      .firstWhere(
                                                        (s) =>
                                                            s['service_id'] ==
                                                            serviceId,
                                                        orElse: () => {},
                                                      );

                                                  return service.isNotEmpty
                                                      ? ListTile(
                                                          title: Text(
                                                            service['service_name']!,
                                                          ),
                                                          trailing: IconButton(
                                                            icon: Icon(
                                                              Icons.delete,
                                                              color: Colors.red,
                                                            ),
                                                            onPressed: () =>
                                                                deleteService(
                                                                  serviceId,
                                                                ),
                                                          ),
                                                        )
                                                      : SizedBox();
                                                }).toList(),
                                              ),
                                            ),
                                      SizedBox(height: 20),
                                      Center(
                                        child: ElevatedButton(
                                          onPressed: showAddServiceDialog,
                                          child: Text("Add Service"),
                                        ),
                                      ),
                                      SizedBox(height: 20),
                                      CustomButton(
                                        width: 200,
                                        text: "Update",
                                        bgColor: ColorManager.vanillaPrimary,
                                        onPressed: () async {
                                          await FirebaseFirestore.instance
                                              .collection("userData")
                                              .doc(myUserData!.userDataId)
                                              .collection("userServices")
                                              .doc("user_services")
                                              .set({
                                                'services_list':
                                                    selectedServices,
                                                'service_description':
                                                    serviceDescriptionController
                                                        .text,
                                                'services_collection':
                                                    selectedService,
                                              }, SetOptions(merge: true));
                                        },
                                        textColor: Colors.white,
                                        height: 50,
                                        borderRadius: 20,
                                      ),
                                    ],
                                  ),
                                ),
                                Center(
                                  child: Column(
                                    children: [
                                      SizedBox(height: 40),
                                      const SizedBox(
                                        width: 400,
                                        child: Row(
                                          children: [
                                            Text(
                                              "Products Collection : ",
                                              textAlign: TextAlign.left,
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(height: 20),
                                      SizedBox(
                                        width: 400,
                                        child: DropdownButton<String>(
                                          hint: Text('Select Product'),
                                          value: selectedProductsCollection,
                                          isExpanded: true,
                                          items: masterProductsCollections.map((
                                            String products,
                                          ) {
                                            return DropdownMenuItem<String>(
                                              value: products,
                                              child: Text(products),
                                            );
                                          }).toList(),
                                          onChanged: (String? newValue) async {
                                            Map<String, dynamic>?
                                            userProductsData =
                                                await FirebaseUserData.fetchUserProductsCollection(
                                                  myUserData!.userDataId,
                                                );
                                            if (userProductsData.isNotEmpty) {
                                              String
                                              tempselectedProductCollection =
                                                  userProductsData['products_collection'] ??
                                                  "";

                                              if (tempselectedProductCollection ==
                                                  newValue) {
                                                selectedProductsCollection =
                                                    tempselectedProductCollection;

                                                productDescriptionController
                                                        .text =
                                                    userProductsData['products_description'];
                                              }

                                              if (newValue! != "Not Selected" &&
                                                  selectedProductsCollection !=
                                                      newValue) {
                                                productDescriptionController
                                                        .text =
                                                    "";
                                              }
                                            }

                                            setState(() {
                                              selectedProductsCollection =
                                                  newValue!;
                                            });
                                          },
                                        ),
                                      ),
                                      SizedBox(height: 40),
                                      const SizedBox(
                                        width: 400,
                                        child: Row(
                                          children: [
                                            Text(
                                              "Product Description : ",
                                              textAlign: TextAlign.left,
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      SizedBox(
                                        height: 100,
                                        child: InputText(
                                          title: "",
                                          onPressed: () {},
                                          icon: Icons.abc,
                                          showIcon: false,
                                          titleOff: true,
                                          hintText:
                                              "Enter your product Description here",
                                          maxLines: 4,
                                          height: 100,
                                          width: 400,
                                          textEditingController:
                                              productDescriptionController,
                                          heightMain: 100,
                                          textWidth: 399,
                                          widthMain: 400,
                                        ),
                                      ),
                                      SizedBox(height: 20),
                                      CustomButton(
                                        width: 200,
                                        text: "Update",
                                        bgColor: ColorManager.vanillaPrimary,
                                        onPressed: () async {
                                          await FirebaseFirestore.instance
                                              .collection("userData")
                                              .doc(myUserData!.userDataId)
                                              .collection("userProducts")
                                              .doc("user_products")
                                              .set({
                                                'products_description':
                                                    productDescriptionController
                                                        .text,
                                                'products_collection':
                                                    selectedProductsCollection,
                                              }, SetOptions(merge: true));
                                        },
                                        textColor: Colors.white,
                                        height: 50,
                                        borderRadius: 20,
                                      ),
                                      SizedBox(height: 20),
                                      const SizedBox(
                                        width: 400,
                                        child: Row(
                                          children: [
                                            Text(
                                              "Product Category : ",
                                              textAlign: TextAlign.left,
                                            ),
                                          ],
                                        ),
                                      ),
                                      SizedBox(
                                        width: 500,
                                        child: ListView.builder(
                                          itemCount: categories.length,
                                          shrinkWrap: true,
                                          itemBuilder: (context, categoryIndex) {
                                            String categoryId = categories.keys
                                                .elementAt(categoryIndex);
                                            var category =
                                                categories[categoryId];

                                            return Card(
                                              elevation: 4,
                                              margin: EdgeInsets.symmetric(
                                                vertical: 8,
                                              ),
                                              child: ExpansionTile(
                                                title: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      category!['category_name'],
                                                      style: TextStyle(
                                                        fontSize: 18,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                    IconButton(
                                                      icon: Icon(
                                                        Icons.delete,
                                                        color: Colors.red,
                                                      ),
                                                      // onPressed: () =>
                                                      //     deleteCategory(
                                                      //         categoryId),
                                                      onPressed: () {
                                                        deleteCategory(
                                                          context,
                                                          categoryId,
                                                          category['category_name'],
                                                        );
                                                      },
                                                    ),
                                                  ],
                                                ),
                                                children: [
                                                  Column(
                                                    children: category['products'].map<Widget>((
                                                      product,
                                                    ) {
                                                      return ListTile(
                                                        leading:
                                                            product['product_image']
                                                                .isNotEmpty
                                                            ? Image.network(
                                                                product['product_image'],
                                                                width: 40,
                                                                height: 40,
                                                                fit: BoxFit
                                                                    .cover,
                                                              )
                                                            : Icon(
                                                                Icons
                                                                    .image_not_supported,
                                                              ),
                                                        title: Text(
                                                          product['product_name'],
                                                        ),
                                                        trailing: IconButton(
                                                          icon: Icon(
                                                            Icons.delete,
                                                            color: Colors.red,
                                                          ),
                                                          // onPressed: () =>
                                                          //     deleteProduct(
                                                          //         categoryId,
                                                          //         product[
                                                          //             'product_id']),
                                                          onPressed: () {
                                                            deleteProductLocally(
                                                              context,
                                                              categoryId,
                                                              product['product_id'],
                                                              product['product_name'],
                                                            );
                                                          },
                                                        ),
                                                      );
                                                    }).toList(),
                                                  ),
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                          10.0,
                                                        ),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        SizedBox(width: 10),
                                                        ElevatedButton(
                                                          // onPressed: () =>
                                                          //     addProduct(
                                                          //         categoryId),
                                                          onPressed: () {
                                                            addProductToCategory(
                                                              context,
                                                              selectedProductsCollection,
                                                              categoryId,
                                                            );
                                                          },
                                                          style: ElevatedButton.styleFrom(
                                                            backgroundColor:
                                                                ColorManager
                                                                    .primaryColor,
                                                          ),
                                                          child: Text(
                                                            "Add Product",
                                                            style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      IconButton(
                                        onPressed: () {
                                          addCategoryLocally(
                                            context,
                                            selectedProductsCollection,
                                          );
                                        },
                                        icon: Icon(IconlyLight.plus),
                                      ),
                                      const SizedBox(height: 10),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                SizedBox(
                  height: screenHeight,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      Builder(
                        builder: (context) {
                          return InkWell(
                            onTap: () {
                              Scaffold.of(context).openEndDrawer();
                            },
                            child: const Padding(
                              padding: EdgeInsets.only(top: 20.0, right: 5),
                              child: Icon(Icons.menu_sharp),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (_showUpArrow)
            FloatingActionButton(
              heroTag: "scrollUp",
              onPressed: _scrollUp,
              backgroundColor: ColorManager.vanillaSecondry,
              child: const Icon(Icons.arrow_upward),
            ),
          const SizedBox(height: 8),
          if (_showDownArrow)
            FloatingActionButton(
              heroTag: "scrollDown",
              onPressed: _scrollDown,
              backgroundColor: ColorManager.vanillaSecondry,
              child: const Icon(Icons.arrow_downward),
            ),
          const SizedBox(height: 16),
          SpeedDial(
            animatedIcon: AnimatedIcons.menu_close,
            animatedIconTheme: const IconThemeData(size: 22),
            backgroundColor: ColorManager.vanillaPrimary,
            foregroundColor: Colors.white,
            visible: true,
            children: [
              SpeedDialChild(
                label: 'Add Welcome Post',
                child: Icon(IconlyLight.plus, color: Colors.white),
                labelBackgroundColor: ColorManager.vanillaPrimary,
                backgroundColor: ColorManager.vanillaPrimary,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  fontSize: 16.0,
                ),
                onTap: () async {
                  try {
                    String defaultBackText =
                        await FirebaseSettings.getSystemPostBackText();
                    var fileBytes = await _downloadFile(userProfile);
                    String fileName = DateTime.now().millisecondsSinceEpoch
                        .toString();

                    String newLink = await _uploadPost(
                      fileBytes,
                      fileName,
                      'image',
                      myUserData!.userName,
                    );
                    int highestPosition =
                        await FirebasePosts.getHighestPositionForPostLanguage(
                          userDataId: myUserData!.userDataId,
                          language: currentLanguage,
                        );
                    PostModel newPost = PostModel(
                      imageUrl: newLink,
                      videoUrl: '',
                      isVideo: false,
                      language: currentLanguage,
                      isVisible: true,
                      position: highestPosition + 1,
                      postId: '',
                      text: defaultBackText,
                      timeStamp: Timestamp.now(),
                    );

                    // Upload post to Firestore
                    await ref.read(
                      addPostCollectionProvider(
                        userDataId: myUserData!.userDataId,
                        userName: myUserData!.userName,
                        postCollection: newPost,
                      ).future,
                    );
                    CustomToast.successToast(
                      context,
                      "Successfully added welcome post",
                      "",
                    );

                    posts = await ref.read(
                      fetchPostsUserProvider(
                        userDataId: myUserData!.userDataId,
                        language: currentLanguage,
                      ).future,
                    );
                    setState(() {});
                  } catch (e) {
                    CustomToast.failureToast(
                      context,
                      "Failed to add welcome post",
                      "",
                    );
                  }
                },
              ),
              SpeedDialChild(
                label: 'Add Post',
                child: Icon(IconlyLight.plus, color: Colors.white),
                labelBackgroundColor: ColorManager.vanillaPrimary,
                backgroundColor: ColorManager.vanillaPrimary,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  fontSize: 16.0,
                ),
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (context) {
                      return CustomPostDialog(
                        userName: selectedUserName,
                        userDataId: myUserData!.userDataId,
                        fetchPosts: () async {
                          posts = await ref.read(
                            fetchPostsUserProvider(
                              userDataId: myUserData!.userDataId,
                              language: currentLanguage,
                            ).future,
                          );
                          setState(() {});
                        },
                      );
                    },
                  );
                },
              ),
              SpeedDialChild(
                child: const Icon(IconlyLight.addUser, color: Colors.white),
                backgroundColor: ColorManager.vanillaPrimary,
                onTap: () async {
                  print("Add user tapped");
                  typeOfUser = await ref.read(
                    getUserTypesFromSettingsProvider.future,
                  );
                  showDialog(
                    context: context,
                    builder: (context) => AddUserName(
                      onPress: (newUserDataId) async {
                        // filteredUsers
                        //     .add({newUserDataId: userNameController.text});
                        fetchLocal();
                        setState(() {});
                      },
                      userNameController: userNameController,
                      typeOfUser: typeOfUser,
                      usersDataList: usersDataList,
                    ),
                  );
                },
                label: 'Add username',
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  fontSize: 16.0,
                ),
                labelBackgroundColor: ColorManager.vanillaPrimary,
              ),
              SpeedDialChild(
                child: const Icon(IconlyLight.timeCircle, color: Colors.white),
                backgroundColor: ColorManager.vanillaPrimary,
                onTap: showAddTimeSlotDialog,
                label: 'Add TimeSlot',
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.w500,
                  color: Colors.white,
                  fontSize: 16.0,
                ),
                labelBackgroundColor: ColorManager.vanillaPrimary,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // Products
  void addCategoryLocally(BuildContext context, String collectionName) async {
    List<Map<String, dynamic>> availableCategories = [];

    QuerySnapshot categorySnapshot = await FirebaseFirestore.instance
        .collection(collectionName)
        .get();

    availableCategories = categorySnapshot.docs
        .map(
          (doc) => {
            "category_id": doc.id,
            "category_name": doc["category_name"],
          },
        )
        .toList();

    if (availableCategories.isEmpty) {
      CustomToast.failureToast(context, "No Categories", "");
      return;
    }

    String? selectedCategoryId;
    String? selectedCategoryName;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Select a Category"),
          content: StatefulBuilder(
            builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownButton<String>(
                    hint: Text("Choose Category"),
                    isExpanded: true,
                    value: selectedCategoryId,
                    items: availableCategories.map((category) {
                      return DropdownMenuItem<String>(
                        value: category["category_id"],
                        child: Text(category["category_name"]!),
                      );
                    }).toList(),
                    onChanged: (String? newValue) {
                      setState(() {
                        selectedCategoryId = newValue;
                        selectedCategoryName = availableCategories.firstWhere(
                          (c) => c["category_id"] == newValue,
                        )["category_name"];
                      });
                    },
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                if (selectedCategoryId != null &&
                    selectedCategoryName != null) {
                  await FirebaseFirestore.instance
                      .collection("userData")
                      .doc(myUserData!.userDataId)
                      .collection("userProducts")
                      .doc(selectedCategoryId)
                      .set({
                        "category_id": selectedCategoryId,
                        "category_name": selectedCategoryName,
                      });

                  setState(() {
                    categories[selectedCategoryId!] = {
                      "category_name": selectedCategoryName!,
                      "products": [],
                    };
                  });
                  Navigator.pop(context);
                } else {
                  CustomToast.failureToast(
                    context,
                    "Please select a category!",
                    "",
                  );
                }
              },
              child: Text("Add"),
            ),
          ],
        );
      },
    );
  }

  void addProductToCategory(
    BuildContext context,
    String collectionName,
    String categoryId,
  ) async {
    List<Map<String, String>> availableProducts = [];

    QuerySnapshot productSnapshot = await FirebaseFirestore.instance
        .collection(collectionName)
        .doc(categoryId)
        .collection("products")
        .get();

    List<String> existingProductIds = categories[categoryId]!["products"]
        .map<String>((product) => product["product_id"].toString())
        .toList();

    availableProducts = productSnapshot.docs
        .where((doc) => !existingProductIds.contains(doc.id))
        .map(
          (doc) => {
            "product_id": doc.id.toString(),
            "product_name": (doc["product_name"] ?? "").toString(),
            "product_image": (doc["product_image"] ?? "").toString(),
          },
        )
        .toList();

    if (availableProducts.isEmpty) {
      CustomToast.failureToast(context, "All Products Added", "");
      return;
    }

    String? selectedProductId;
    String? selectedProductName;
    String? selectedProductImage;

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Select a Product"),
          content: StatefulBuilder(
            builder: (context, setState) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownSearch<Map<String, String>>(
                    popupProps: PopupProps.menu(
                      showSearchBox: true,
                      searchFieldProps: TextFieldProps(
                        decoration: InputDecoration(
                          labelText: "Search Product",
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    items: availableProducts,
                    itemAsString: (Map<String, String>? item) =>
                        item?["product_name"] ?? "",
                    dropdownBuilder: (context, selectedItem) {
                      return selectedItem == null
                          ? Text("Choose Product")
                          : Row(
                              children: [
                                Image.network(
                                  selectedItem["product_image"]!.isNotEmpty
                                      ? selectedItem["product_image"]!
                                      : "",
                                  width: 40,
                                  height: 40,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) =>
                                      Icon(Icons.image_not_supported, size: 40),
                                ),
                                SizedBox(width: 10),
                                Text(selectedItem["product_name"]!),
                              ],
                            );
                    },
                    onChanged: (Map<String, String>? newValue) {
                      if (newValue != null) {
                        setState(() {
                          selectedProductId = newValue["product_id"];
                          selectedProductName = newValue["product_name"];
                          selectedProductImage = newValue["product_image"];
                        });
                      }
                    },
                  ),
                ],
              );
            },
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                if (selectedProductId != null && selectedProductName != null) {
                  DocumentReference productDocRef = FirebaseFirestore.instance
                      .collection("userData")
                      .doc(myUserData!.userDataId)
                      .collection("userProducts")
                      .doc(categoryId)
                      .collection("products")
                      .doc(selectedProductId);
                  DocumentSnapshot productSnapshot = await productDocRef.get();

                  if (!productSnapshot.exists) {
                    await productDocRef.set({"product_id": selectedProductId});
                  }

                  categories[categoryId]!["products"].add({
                    "product_id": selectedProductId!,
                    "product_name": selectedProductName!,
                    "product_image": selectedProductImage!,
                  });

                  CustomToast.successToast(
                    context,
                    "Successfully added a product",
                    "",
                  );
                  Navigator.pop(context);
                } else {
                  CustomToast.failureToast(
                    context,
                    "Please select a product",
                    "",
                  );
                }
                setState(() {});
              },
              child: Text("Add"),
            ),
          ],
        );
      },
    );
  }

  void deleteCategory(
    BuildContext context,
    String categoryId,
    String categoryName,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Delete Category"),
          content: Text(
            "Are you sure you want to delete \"$categoryName\"? This action cannot be undone.",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                try {
                  categories.remove(categoryId);
                  FirebaseFirestore firestore = FirebaseFirestore.instance;

                  CollectionReference productsRef = firestore
                      .collection("userData")
                      .doc(myUserData!.userDataId)
                      .collection("userProducts")
                      .doc(categoryId)
                      .collection("products");

                  QuerySnapshot productsSnapshot = await productsRef.get();

                  for (QueryDocumentSnapshot doc in productsSnapshot.docs) {
                    await doc.reference.delete();
                  }

                  DocumentReference categoryRef = firestore
                      .collection("userData")
                      .doc(myUserData!.userDataId)
                      .collection("userProducts")
                      .doc(categoryId);

                  await categoryRef.delete();
                  Navigator.pop(context);

                  CustomToast.successToast(
                    context,
                    "Category \"$categoryName\" deleted successfully!",
                    "",
                  );
                  setState(() {});
                } catch (e) {
                  CustomToast.failureToast(
                    context,
                    "Error deleting category: $e",
                    "",
                  );
                }
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text("Delete", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  void deleteProductLocally(
    BuildContext context,
    String categoryId,
    String productId,
    String productName,
  ) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Delete Product"),
          content: Text(
            "Are you sure you want to delete \"$productName\" from this category?",
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                categories[categoryId]!["products"].removeWhere(
                  (product) => product["product_id"] == productId,
                );
                DocumentReference productRef = FirebaseFirestore.instance
                    .collection("userData")
                    .doc(myUserData!.userDataId)
                    .collection("userProducts")
                    .doc(categoryId)
                    .collection("products")
                    .doc(productId);

                await productRef.delete();
                Navigator.pop(context);

                CustomToast.successToast(
                  context,
                  "Product \"$productName\" removed successfully!",
                  "",
                );

                setState(() {});
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: Text("Delete", style: TextStyle(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  // Services

  void showAddServiceDialog() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        String? selectedNewServiceId;

        // Filter services to exclude already selected ones
        List<Map<String, String>> filteredServices = availableServices
            .where(
              (service) =>
                  !selectedServices.contains(service['service_id'].toString()),
            )
            .map(
              (service) => {
                'service_id': service['service_id'].toString(),
                'service_name': service['service_name'].toString(),
              },
            )
            .toList();

        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: Text("Select a Service to Add"),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DropdownSearch<Map<String, String>>(
                    popupProps: PopupProps.menu(
                      showSearchBox: true,
                      searchFieldProps: TextFieldProps(
                        decoration: InputDecoration(
                          labelText: "Search Service",
                          prefixIcon: Icon(Icons.search),
                          border: OutlineInputBorder(),
                        ),
                      ),
                    ),
                    items: filteredServices,
                    itemAsString: (Map<String, String> item) =>
                        item['service_name']!,
                    onChanged: (Map<String, String>? selectedItem) {
                      setDialogState(() {
                        selectedNewServiceId = selectedItem?['service_id'];
                      });
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  child: Text("Cancel"),
                  onPressed: () => Navigator.of(context).pop(),
                ),
                ElevatedButton(
                  onPressed: selectedNewServiceId != null
                      ? () {
                          addService(selectedNewServiceId!);
                          Navigator.of(context).pop();
                        }
                      : null,
                  child: Text("Add"),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> addService(String serviceId) async {
    if (!selectedServices.contains(serviceId)) {
      setState(() {
        selectedServices.add(serviceId);
      });
    }
  }

  Future<void> deleteService(String serviceId) async {
    setState(() {
      selectedServices.remove(serviceId);
    });

    // Update Firestore (Remove service from user's selected list)
    FirebaseFirestore.instance
        .collection("userData")
        .doc(myUserData!.userDataId)
        .collection("userServices")
        .doc("user_services")
        .update({'services_list': selectedServices});
  }

  // Add timeslots

  DateTime? selectedStartTime;
  DateTime? selectedEndTime;

  // Format timestamps for display
  String formatTimestamp(DateTime? timestamp) {
    if (timestamp == null) return "N/A";
    return DateFormat('MMM d, yyyy - hh:mm a').format(timestamp);
  }

  // Show dialog for adding a time slot
  void showAddTimeSlotDialog() {
    showDialog(
      context: context,
      builder: (context) {
        DateTime? localStartTime = selectedStartTime;
        DateTime? localEndTime = selectedEndTime;

        return StatefulBuilder(
          builder: (context, setDialogState) => AlertDialog(
            title: const Text("Add Time Slot"),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  title: Text(
                    localStartTime == null
                        ? "Select Start Time"
                        : formatTimestamp(localStartTime),
                  ),
                  leading: const Icon(Icons.access_time),
                  onTap: () async {
                    DateTime? picked = await pickDateTime();
                    if (picked != null) {
                      setDialogState(() => localStartTime = picked);
                    }
                  },
                ),
                const Divider(),
                ListTile(
                  title: Text(
                    localEndTime == null
                        ? "Select End Time"
                        : formatTimestamp(localEndTime),
                  ),
                  leading: const Icon(Icons.timer_off),
                  onTap: () async {
                    DateTime? picked = await pickDateTime();
                    if (picked != null) {
                      setDialogState(() => localEndTime = picked);
                    }
                  },
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Cancel"),
              ),
              ElevatedButton(
                onPressed: () async {
                  if (localStartTime == null || localEndTime == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Please select both times."),
                      ),
                    );
                    return;
                  }
                  if (localEndTime!.isBefore(localStartTime!)) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("End time must be after start time."),
                      ),
                    );
                    return;
                  }

                  await FirebaseUserTimeSlots.addTimeSlot(
                    availableEndTime: localEndTime!,
                    availableStartTime: localStartTime!,
                    userId: FirebaseAuth.instance.currentUser!.uid,
                    email: FirebaseAuth.instance.currentUser!.email ?? "",
                  );

                  setState(() {
                    selectedStartTime = localStartTime;
                    selectedEndTime = localEndTime;
                  });

                  timeSlots = await FirebaseUserTimeSlots.fetchUserTimeSlots(
                    FirebaseAuth.instance.currentUser!.uid,
                  );
                  setState(() {});
                  Navigator.pop(context);
                },
                child: const Text("Add Slot"),
              ),
            ],
          ),
        );
      },
    );
  }

  // Pick date and time together
  Future<DateTime?> pickDateTime() async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2030),
    );

    if (pickedDate == null) return null;

    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (pickedTime == null) return null;

    return DateTime(
      pickedDate.year,
      pickedDate.month,
      pickedDate.day,
      pickedTime.hour,
      pickedTime.minute,
    );
  }

  void _addRole() {
    setState(() {
      userRoles.add({'roleName': '', 'roleDescription': '', 'posts': []});
      _roleNameControllers.add(TextEditingController());
      _roleDescriptionControllers.add(TextEditingController());
      _roleNumbersControllers.add(TextEditingController());
    });
  }

  void _initializeControllers() {
    _roleNameControllers = userRoles
        .map((role) => TextEditingController(text: role['roleName']))
        .toList();
    _roleDescriptionControllers = userRoles
        .map((role) => TextEditingController(text: role['roleDescription']))
        .toList();
    _roleNumbersControllers = userRoles
        .map(
          (role) =>
              TextEditingController(text: (role['posts'] as List).join(', ')),
        )
        .toList();
  }

  Future<void> _addRoleToFirestore({
    required int index,
    required String userDataId,
  }) async {
    try {
      await FirebaseFirestore.instance
          .collection('userData')
          .doc(userDataId)
          .collection('userRoles')
          .doc('role${index + 1}')
          .set({
            'roleName': userRoles[index]['roleName']!,
            'roleDescription': userRoles[index]['roleDescription']!,
            'posts': userRoles[index]['posts']!,
            'timeStamp': Timestamp.now(),
          }, SetOptions(merge: true));

      print('User role added to Firestore');
    } catch (e) {
      print('Error adding role to Firestore: $e');
    }
  }

  void _updateRole(int index) async {
    if (_roleNameControllers[index].text.isNotEmpty &&
        _roleDescriptionControllers[index].text.isNotEmpty) {
      final numbersText = _roleNumbersControllers[index].text.trim();
      final numbers = numbersText
          .split(',')
          .map((e) => e.trim())
          .where((e) => e.isNotEmpty)
          .map((e) => int.tryParse(e))
          .toList();
      if (numbers.contains(null)) {
        CustomToast.failureToast(context, "Please enter valid numbers", "");
        return;
      }

      setState(() {
        userRoles[index] = {
          'roleName': _roleNameControllers[index].text.trim(),
          'roleDescription': _roleDescriptionControllers[index].text.trim(),
          'posts': numbers,
        };
      });

      CustomToast.successToast(context, "User role updated successfully", "");

      await _addRoleToFirestore(
        index: index,
        userDataId: myUserData!.userDataId,
      );
    } else {
      CustomToast.failureToast(context, "Please fill out both fields", "");
    }
  }

  Future<void> _deleteRole(int index) async {
    try {
      await FirebaseFirestore.instance
          .collection('userData')
          .doc(myUserData!.userDataId)
          .collection('userRoles')
          .doc("role${index + 1}")
          .delete();

      setState(() {
        userRoles.removeAt(index);
      });

      CustomToast.successToast(context, "Role deleted successfully!", "");
    } catch (e) {
      print('Error deleting role: $e');

      CustomToast.failureToast(context, "Failed to delete role:", e.toString());
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to delete role: $e')));
    }
  }

  // Move role

  void _moveRole(int oldIndex, int newIndex) async {
    if (newIndex < 0 || newIndex >= userRoles.length) return;

    setState(() {
      isSwapLoading = true;

      List<Map<String, dynamic>> updatedRoles = List.from(userRoles);
      final tempRole = updatedRoles[oldIndex];
      updatedRoles[oldIndex] = updatedRoles[newIndex];
      updatedRoles[newIndex] = tempRole;

      final tempNameController = _roleNameControllers[oldIndex];
      _roleNameControllers[oldIndex] = _roleNameControllers[newIndex];
      _roleNameControllers[newIndex] = tempNameController;

      final tempDescController = _roleDescriptionControllers[oldIndex];
      _roleDescriptionControllers[oldIndex] =
          _roleDescriptionControllers[newIndex];
      _roleDescriptionControllers[newIndex] = tempDescController;

      final tempNumbersController = _roleNumbersControllers[oldIndex];
      _roleNumbersControllers[oldIndex] = _roleNumbersControllers[newIndex];
      _roleNumbersControllers[newIndex] = tempNumbersController;

      userRoles = updatedRoles;
    });

    String tempId = "role100";
    String oldRoleId = "role${oldIndex + 1}";
    String newRoleId = "role${newIndex + 1}";
    String userDataId = myUserData!.userDataId;

    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      CollectionReference rolesRef = firestore
          .collection('userData')
          .doc(userDataId)
          .collection('userRoles');

      DocumentSnapshot oldDoc = await rolesRef.doc(oldRoleId).get();
      Map<String, dynamic> oldData = oldDoc.data() as Map<String, dynamic>;
      await rolesRef.doc(tempId).set(oldData);
      await rolesRef.doc(oldRoleId).delete();

      DocumentSnapshot newDoc = await rolesRef.doc(newRoleId).get();
      Map<String, dynamic> newData = newDoc.data() as Map<String, dynamic>;
      await rolesRef.doc(oldRoleId).set(newData);
      await rolesRef.doc(newRoleId).delete();

      DocumentSnapshot tempDoc = await rolesRef.doc(tempId).get();
      Map<String, dynamic> tempData = tempDoc.data() as Map<String, dynamic>;
      await rolesRef.doc(newRoleId).set(tempData);
      await rolesRef.doc(tempId).delete();

      setState(() {
        isSwapLoading = false;
      });

      CustomToast.successToast(context, "Roles swapped successfully!", "");
    } catch (e) {
      print("Error swapping roles in Firestore: $e");
      CustomToast.failureToast(context, "Error swapping roles!", e.toString());

      setState(() {
        isSwapLoading = false;
      });
    }
  }

  bool isSwapLoading = false;

  // Function to build the role section
  Widget _buildRoleSection(int index, bool isDelete) {
    return SizedBox(
      width: 320,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0),
        child: SizedBox(
          width: 360,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('User Role ${index + 1}', style: TextStyle(fontSize: 18)),
              SizedBox(height: 10),
              _buildTextField(_roleNameControllers[index], "Role Name"),
              _buildTextField(
                _roleDescriptionControllers[index],
                "Role Description",
              ),
              _buildNumberListField(
                _roleNumbersControllers[index],
                "Enter a list of position (comma-separated)",
              ),
              if (!isSwapLoading)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      icon: Icon(Icons.arrow_upward),
                      onPressed: index > 0
                          ? () => _moveRole(index, index - 1)
                          : null,
                    ),
                    IconButton(
                      icon: Icon(Icons.arrow_downward),
                      onPressed: index < userRoles.length - 1
                          ? () => _moveRole(index, index + 1)
                          : null,
                    ),
                  ],
                ),
              if (isSwapLoading) CircularProgressIndicator(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomButton(
                    text: "Update",
                    height: 40,
                    width: 80,
                    bgColor: ColorManager.vanillaPrimary,
                    borderRadius: 16,
                    onPressed: () {
                      _updateRole(index);
                    },
                    textColor: Colors.white,
                  ),
                  SizedBox(width: 10),
                  if (isDelete)
                    CustomButton(
                      text: "Delete",
                      height: 40,
                      width: 80,
                      bgColor: ColorManager.alertColor,
                      borderRadius: 16,
                      onPressed: () {
                        _deleteRole(index);
                      },
                      textColor: Colors.white,
                    ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper widget for displaying the list of prompts
  Widget _buildPromptList(bool isMobile) {
    return SizedBox(
      height: promptsData.isNotEmpty
          ? (isMobile ? 300 : 380)
          : 0, // Adjust height for mobile
      width: isMobile
          ? MediaQuery.of(context).size.width * 0.9
          : 300, // Adjust width
      child: ListView.builder(
        itemCount: promptsData.length,
        itemBuilder: (context, index) {
          final prompt = promptsData[index]["prompt"];
          final promptId = promptsData[index]["promptsId"];

          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: const BorderRadius.all(Radius.circular(10)),
                border: Border.all(color: ColorManager.vanillaPrimary),
                color: selectedPromptIndex == index
                    ? ColorManager.vanillaPrimary
                    : Colors.transparent,
              ),
              child: ListTile(
                title: Text(
                  prompt,
                  style: TextStyle(
                    color: selectedPromptIndex == index
                        ? ColorManager.white
                        : Colors.black,
                  ),
                ),
                onTap: () {
                  setState(() {
                    selectedPromptIndex = index;
                    selectedPromptId = promptId;
                    responses = promptsData
                        .where(
                          (element) => element["promptsId"] == selectedPromptId,
                        )
                        .first["responses"];
                  });
                },
                trailing: SizedBox(
                  width: 60,
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () async {
                          promptsController.text = prompt;
                          showDialog(
                            context: context,
                            builder: (context) => PromptsDialog(
                              promptsController: promptsController,
                              promptsFunction: () async {
                                await ref.read(
                                  updatePromptProvider(
                                    prompt: promptsController.text,
                                    promptId: promptId,
                                    userDataId: myUserData!.userDataId,
                                  ).future,
                                );
                                promptsData = await ref.read(
                                  getUserPromptsProvider(
                                    userDataId: myUserData!.userDataId,
                                    language: currentLanguage,
                                  ).future,
                                );
                                setState(() {});
                                Navigator.of(context).pop();
                              },
                            ),
                          );
                        },
                        child: Icon(
                          IconlyLight.edit,
                          color: selectedPromptIndex == index
                              ? ColorManager.white
                              : Colors.black,
                        ),
                      ),
                      const SizedBox(width: 10),
                      GestureDetector(
                        onTap: () async {
                          showDialog(
                            context: context,
                            builder: (context) => DeleteDialog(
                              onPressDelete: () async {
                                await ref.read(
                                  deletePromptsProvider(
                                    userDataId: myUserData!.userDataId,
                                    promptId: promptId,
                                  ).future,
                                );
                                promptsData = await ref.read(
                                  getUserPromptsProvider(
                                    userDataId: myUserData!.userDataId,
                                    language: currentLanguage,
                                  ).future,
                                );
                                Navigator.of(context).pop();
                                CustomToast.successToast(
                                  context,
                                  "Deleted the prompt",
                                  "",
                                );
                              },
                            ),
                          );
                        },
                        child: Icon(
                          IconlyLight.delete,
                          color: selectedPromptIndex == index
                              ? ColorManager.white
                              : Colors.black,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // Helper widget for displaying the list of responses
  Widget _buildResponseList(bool isMobile) {
    return SizedBox(
      height: responses.isNotEmpty
          ? (isMobile ? 300 : 380)
          : 0, // Adjust height for mobile
      width: isMobile
          ? MediaQuery.of(context).size.width * 0.9
          : 300, // Adjust width
      child: ListView.builder(
        itemCount: responses.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(responses[index]),
            trailing: SizedBox(
              width: 60,
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () async {
                      responseController.text = responses[index];
                      showDialog(
                        context: context,
                        builder: (context) => PromptsDialog(
                          promptsController: responseController,
                          promptsFunction: () async {
                            await ref.read(
                              updateResponsesProvider(
                                response: responseController.text,
                                promptsId: selectedPromptId,
                                userDataId: myUserData!.userDataId,
                                index: index,
                              ).future,
                            );
                            setState(() {
                              responses[index] = responseController.text;
                            });
                            Navigator.of(context).pop();
                          },
                        ),
                      );
                    },
                    child: const Icon(IconlyLight.edit),
                  ),
                  const SizedBox(width: 10),
                  GestureDetector(
                    onTap: () async {
                      await ref.read(
                        deleteResponsesProvider(
                          index: index,
                          userDataId: myUserData!.userDataId,
                          promptId: selectedPromptId,
                        ).future,
                      );
                      setState(() {
                        responses.removeAt(index);
                      });
                      CustomToast.successToast(
                        context,
                        "Deleted the response",
                        "",
                      );
                    },
                    child: const Icon(IconlyLight.delete),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  final ScrollController _aboutMeScrollController = ScrollController();
  final ScrollController _birthDetailsScrollController = ScrollController();
  final ScrollController _rolesScrollController = ScrollController();
  final ScrollController _postsScrollController = ScrollController();
  final ScrollController _promptsScrollController = ScrollController();
  bool _showUpArrow = false;
  bool _showDownArrow = true;

  void _scrollUp() {
    if (isAbout && _tabController.index == 0) {
      _aboutMeScrollController.animateTo(
        _aboutMeScrollController.offset - 100,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
    if (isAbout && _tabController.index == 1) {
      _birthDetailsScrollController.animateTo(
        _birthDetailsScrollController.offset - 100,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
    if (isUserDetails && _tabController2.index == 0) {
      _rolesScrollController.animateTo(
        _rolesScrollController.offset - 100, // Scroll up by 100 pixels
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
    if (isUserDetails && _tabController2.index == 1) {
      print("post scroll ");
      _postsScrollController.animateTo(
        _postsScrollController.offset - 100, // Scroll up by 100 pixels
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
    if (isUserDetails && _tabController2.index == 2) {
      _promptsScrollController.animateTo(
        _promptsScrollController.offset - 100, // Scroll up by 100 pixels
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
    // _scrollController.animateTo(
    //   _scrollController.offset - 100, // Scroll up by 100 pixels
    //   duration: const Duration(milliseconds: 300),
    //   curve: Curves.easeOut,
    // );
  }

  void _scrollListener() {
    if (isAbout && _tabController.index == 0) {
      setState(() {
        // Show or hide the up arrow
        _showUpArrow = _aboutMeScrollController.offset > 0;

        // Show or hide the down arrow
        _showDownArrow =
            _aboutMeScrollController.offset <
            _aboutMeScrollController.position.maxScrollExtent;
      });
    }
    if (isAbout && _tabController.index == 1) {
      setState(() {
        // Show or hide the up arrow
        _showUpArrow = _birthDetailsScrollController.offset > 0;

        // Show or hide the down arrow
        _showDownArrow =
            _birthDetailsScrollController.offset <
            _birthDetailsScrollController.position.maxScrollExtent;
      });
    }
    if (isUserDetails && _tabController2.index == 0) {
      setState(() {
        // Show or hide the up arrow
        _showUpArrow = _rolesScrollController.offset > 0;

        // Show or hide the down arrow
        _showDownArrow =
            _rolesScrollController.offset <
            _rolesScrollController.position.maxScrollExtent;
      });
    }
    if (isUserDetails && _tabController2.index == 1) {
      setState(() {
        // Show or hide the up arrow
        _showUpArrow = _postsScrollController.offset > 0;

        // Show or hide the down arrow
        _showDownArrow =
            _postsScrollController.offset <
            _postsScrollController.position.maxScrollExtent;
      });
    }
    if (isUserDetails && _tabController2.index == 2) {
      setState(() {
        // Show or hide the up arrow
        _showUpArrow = _promptsScrollController.offset > 0;

        // Show or hide the down arrow
        _showDownArrow =
            _promptsScrollController.offset <
            _promptsScrollController.position.maxScrollExtent;
      });
    }
  }

  void _scrollDown() {
    if (isAbout && _tabController.index == 0) {
      _aboutMeScrollController.animateTo(
        _aboutMeScrollController.offset + 100, // Scroll down by 100 pixels
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
    if (isAbout && _tabController.index == 1) {
      _birthDetailsScrollController.animateTo(
        _birthDetailsScrollController.offset + 100, // Scroll down by 100 pixels
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
    if (isUserDetails && _tabController2.index == 0) {
      _rolesScrollController.animateTo(
        _rolesScrollController.offset + 100, // Scroll down by 100 pixels
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
    if (isUserDetails && _tabController2.index == 1) {
      print("post scroll down");
      _postsScrollController.animateTo(
        _postsScrollController.offset + 100, // Scroll down by 100 pixels
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
    if (isUserDetails && _tabController2.index == 2) {
      _promptsScrollController.animateTo(
        _promptsScrollController.offset + 100, // Scroll down by 100 pixels
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
    // _scrollController.animateTo(
    //   _scrollController.offset + 100, // Scroll down by 100 pixels
    //   duration: const Duration(milliseconds: 300),
    //   curve: Curves.easeOut,
    // );
  }

  void updateUserName(
    String oldUserName,
    String newUserName,
    String userDataId,
  ) {
    for (var user in filteredUsers) {
      if (user['userDataId'] == userDataId) {
        user['userName'] = newUserName;
        break;
      }
    }
    setState(() {});
  }

  Future<Uint8List?> _downloadFile(String fileUrl) async {
    try {
      Dio dio = Dio();
      Response response = await dio.get(
        fileUrl,
        options: Options(
          responseType:
              ResponseType.bytes, // This ensures we get the raw file bytes
        ),
      );

      if (response.statusCode == 200) {
        // Return the bytes of the downloaded file
        return Uint8List.fromList(response.data);
      } else {
        print('Failed to download file: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('Error downloading file: $e');
      return null;
    }
  }

  Future<String> _uploadPost(
    Uint8List? fileBytes,
    String fileName,
    String fileType,
    String userName,
  ) async {
    if (fileBytes == null) {
      print('No file selected');
      return "";
    }

    try {
      FirebaseStorage storage = FirebaseStorage.instance;
      Reference ref = storage.ref().child(
        'userDataPosts/$userName/$fileType/$fileName',
      );
      UploadTask uploadTask = ref.putData(fileBytes);
      TaskSnapshot snapshot = await uploadTask.whenComplete(() {});
      String downloadURL = await snapshot.ref.getDownloadURL();
      return downloadURL;
    } catch (e) {
      CustomToast.failureToast(context, "File upload failed", e.toString());
      return "";
    }
  }

  Future<String> _uploadFile({
    required String userDataid,
    required String filename,
    required String userName,
  }) async {
    if (imageFile == null) {
      print('No file selected');
      return "";
    }

    try {
      FirebaseStorage storage = FirebaseStorage.instance;
      Reference refe = storage.ref().child('profiles/$userName/$filename');
      UploadTask uploadTask = refe.putData(imageFile!);
      TaskSnapshot snapshot = await uploadTask.whenComplete(() {
        CustomToast.successToast(
          context,
          "Profile updated",
          "Refresh to show the profile",
        );
      });

      String downloadURL = await snapshot.ref.getDownloadURL();
      setState(() {
        userProfile = downloadURL;
      });

      await ref.read(
        updateUserDataProfileProvider(
          userProfileLink: downloadURL,
          userDataId: userDataid,
        ).future,
      );
      return downloadURL;
    } catch (e) {
      CustomToast.failureToast(context, "File uploading failed", e.toString());
      return "";
    }
  }

  Widget _buildSection({
    required String title,
    required List<Widget> formFields,
    required VoidCallback onUpdate,
  }) {
    return SizedBox(
      width: 500,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...formFields,
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: onUpdate,
                child: Text('Update $title'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label) {
    return SizedBox(
      width: 400,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: TextFormField(
          controller: controller,
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter $label';
            }
            return null;
          },
        ),
      ),
    );
  }

  Widget _buildNumberListField(TextEditingController controller, String label) {
    return SizedBox(
      width: 400,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: TextFormField(
          controller: controller,
          decoration: InputDecoration(
            labelText: label,
            border: const OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
          ),
          keyboardType: TextInputType.numberWithOptions(decimal: false),
          inputFormatters: [
            FilteringTextInputFormatter.allow(RegExp(r'^[0-9,]*$')),
          ],
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter $label';
            }
            final numbers = value.split(',').map((e) => e.trim());
            if (numbers.any((e) => int.tryParse(e) == null)) {
              return 'Enter only valid numbers separated by commas';
            }
            return null;
          },
        ),
      ),
    );
  }

  String extractFileName(String url) {
    // Split the URL by '/'
    List<String> parts = url.split('/');

    // Get the last part which contains the file name
    String lastPart = parts.last;

    // Decode the last part to handle special characters
    String decodedPart = Uri.decodeFull(lastPart);

    // Return the file name
    return decodedPart;
  }

  String getFileType(String fileName) {
    // Split the file name by '.'
    List<String> parts = fileName.split('.');

    // Get the last part which is the file extension
    String extension = parts.last;

    // Check if it's an image or a video
    if (extension.toLowerCase() == 'jpg' ||
        extension.toLowerCase() == 'jpeg' ||
        extension.toLowerCase() == 'png' ||
        extension.toLowerCase() == 'gif') {
      return 'image';
    } else if (extension.toLowerCase() == 'mp4' ||
        extension.toLowerCase() == 'mov' ||
        extension.toLowerCase() == 'avi' ||
        extension.toLowerCase() == 'wmv') {
      return 'video';
    } else {
      return 'unknown';
    }
  }
}

class HoverContainer extends StatefulWidget {
  final String selectedUserName;
  final String text;
  final double screenWidth;
  final Function onUpdateUsername;

  const HoverContainer({
    super.key,
    required this.text,
    required this.screenWidth,
    required this.selectedUserName,
    required this.onUpdateUsername,
  });

  @override
  _HoverContainerState createState() => _HoverContainerState();
}

class _HoverContainerState extends State<HoverContainer> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: widget.selectedUserName == widget.text
                ? ColorManager.vanillaPrimary
                : _isHovering
                ? ColorManager.vanillaPrimary
                : Colors.white,
            borderRadius: BorderRadius.circular(20),
            // border: Border.all(width: 0.6, color: Colors.black12),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: widget.screenWidth < 1000
                      ? widget.screenWidth < 600
                            ? widget.screenWidth - 100
                            : 250
                      : 299,
                  child: Text(
                    widget.text,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: TextStyle(
                      fontSize: 16,
                      color: widget.selectedUserName == widget.text
                          ? Colors.white
                          : Colors.grey,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    widget.onUpdateUsername();
                  },
                  child: Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: SizedBox(
                      child: Icon(
                        IconlyLight.edit,
                        color: widget.selectedUserName == widget.text
                            ? Colors.white
                            : Colors.grey,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
