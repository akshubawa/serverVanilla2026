// ignore_for_file: prefer_const_constructors

import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/domain/providers/auth/auth_provider.dart';
import 'package:servervanilla2026/domain/providers/user/prompts/firebase_prompts.dart';
import 'package:servervanilla2026/domain/models/user/posts/post_model.dart';
import 'package:servervanilla2026/domain/providers/user/posts/posts_provider.dart';
import 'package:servervanilla2026/l10n/l1On.dart';
import 'package:servervanilla2026/main.dart';
import 'package:servervanilla2026/presentation/globalwidgets/drawer/profile_drawer.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/featured_widget.dart';
import 'package:servervanilla2026/presentation/pages/user/widgets/prompts_drawer.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key, required this.profileUserName});

  final String profileUserName;
  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  final TextEditingController leftSectionContoller = TextEditingController();
  final TextEditingController bioController = TextEditingController();
  final TextEditingController backStoryController = TextEditingController();
  final TextEditingController personaController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();

  String userProfile = "";
  UserData? otherUserData;
  UserData? myUserData;
  bool isAnonymous = true;
  bool isFollowed = false;
  bool adminCheck = false;
  bool isLoading = false;

  List<Map<String, dynamic>> promptsData = [];
  List<String> homePrompts = [];
  List<PostModel> posts = [];
  List<String> filteredPrompts = [];
  int currentPromptIndex = 0;
  String userTagline = "";
  String otherPageId = "", homeUserName = "";
  String myUserDataId = "";
  String otherUserDataId = "";

  String myUserName = "";
  String myUserTagline = "";
  String myUserProfile = "";

  String languageCode = "En";

  String currentLanguage = "en";
  @override
  void initState() {
    _fetchUser();
    filteredPrompts = homePrompts;
    super.initState();
  }

  void filterPrompts(String query) {
    List<String> results = [];
    if (query.isEmpty) {
      results = homePrompts;
    } else {
      results = homePrompts
          .where((prompt) => prompt.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }

    // Update the state with the filtered prompts
    setState(() {
      filteredPrompts = results;
    });
  }

  Future<void> _fetchUser() async {
    setState(() {
      isLoading = true;
    });
    String username = widget.profileUserName;
    currentLanguage = await ref.read(getLanguageCodeProvider.future);
    try {
      if (FirebaseAuth.instance.currentUser == null) {
        ref.read(signUpAnonymouslyProvider);
        ref.read(clearUserProvider);
        setState(() {});
      }
      otherUserData = await FirebaseUserData.getUserNameData(username);

      if (otherUserData != null) {
        userProfile = otherUserData!.userProfilePic;

        otherUserDataId = otherUserData!.userDataId;
        userTagline = otherUserData!.tagLine;
        otherPageId = otherUserData!.userDataId;
        homeUserName = otherUserData!.userName;
        promptsData = await ref.read(
          getUserPromptsProvider(
            userDataId: otherUserData!.userDataId,
            language: currentLanguage,
          ).future,
        );

        for (var data in promptsData) {
          if (data.containsKey('prompt')) {
            homePrompts.add(data['prompt']);
          }
        }
        posts = await ref.read(
          fetchPostsUserProvider(
            userDataId: otherUserData!.userDataId,
            language: currentLanguage,
          ).future,
        );
        // setState(() {});
      }

      if (FirebaseAuth.instance.currentUser!.isAnonymous == false &&
          FirebaseAuth.instance.currentUser != null) {
        String selectedUserDataId = ref.read(getCurrentUserDataIdProvider);

        if (selectedUserDataId.isNotEmpty) {
          myUserData = await ref.read(
            getUserDataUsingDataIdProvider(
              userDataId: selectedUserDataId,
            ).future,
          );
          myUserDataId = myUserData!.userDataId;
        } else {
          myUserData = await ref.read(
            getUserDataUsingUserIdProvider(
              userId: FirebaseAuth.instance.currentUser!.uid,
            ).future,
          );
          myUserDataId = myUserData!.userDataId;
        }

        if (myUserData != null) {
          myUserName = myUserData!.userName;
          myUserTagline = myUserData!.tagLine;
          myUserProfile = myUserData!.userProfilePic;
        }

        isFollowed = await ref.read(
          isFollowingProvider(
            followingUserDataId: otherUserData!.userDataId,
            userDataId: myUserData!.userDataId,
          ).future,
        );
        adminCheck = ref.read(getIsAdminProvider);
        isAnonymous = false;
        // setState(() {});
      }
    } catch (e) {}

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width - 60;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      drawer: otherUserData != null
          ? PromptsDrawer(
              screenWidth: screenWidth,
              screenHeight: screenHeight,
              isAnonymous: isAnonymous,
              otherUserDataId: otherUserDataId,
              homePrompts: homePrompts,
              otherUserName: homeUserName,
              homeUserName: homeUserName,
              isFollowed: isFollowed,
              myUserDataId: myUserDataId,
              userProfile: userProfile,
              userTagline: userTagline,
              myUserData:
                  myUserData ??
                  UserData(
                    userId: "",
                    userName: "",
                    userProfilePic: "",
                    tagLine: "",
                    description: "",
                    userDataId: "",
                    timeStamp: Timestamp.now(),
                    userType: '',
                  ),
              otherUserData: otherUserData!,
              promptsData: promptsData,
            )
          : null,
      endDrawer: ProfileDrawer(
        updateProfile: () {},
        homeUserName: myUserName,
        myUserDataId: myUserDataId,
        userTagline: myUserTagline,
        userProfile: myUserProfile,
        otherUserDataId: otherUserDataId,
        isAdmin: adminCheck,
        isChat: false,
        isHome: true,
        isAnonymous: isAnonymous,
        onLogOut: () {
          isAnonymous = true;

          setState(() {});
        },
      ),
      appBar: AppBar(
        toolbarHeight: 60,
        leading: Builder(
          builder: (context) {
            return InkWell(
              onTap: () {
                Scaffold.of(context).openDrawer();
              },
              child: Padding(
                padding: const EdgeInsets.only(top: 20.0, left: 6),
                child: Icon(Icons.menu_sharp),
              ),
            );
          },
        ),
        centerTitle: true,
        title: GestureDetector(
          onTap: () {
            context.go("/");
          },
          child: SizedBox(
            width: 140,
            child: SvgPicture.asset(
              "./assets/icon/vanilla_logo.svg",
              height: 60,
            ),
          ),
        ),
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: EdgeInsets.only(top: 20.0, right: 0),
            child: Consumer(
              builder: (context, ref, child) {
                Locale currentLocale = ref.watch(localeProvider);

                String languageLabel = currentLocale.languageCode == 'en'
                    ? 'En'
                    : 'हिं';

                return Text(
                  languageLabel,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                );
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 12.0, right: 10),
            child: PopupMenuButton<Locale>(
              icon: Icon(Icons.language),
              onSelected: (Locale selectedLocale) async {
                ref.read(localeProvider.notifier).state = selectedLocale;

                ref.read(saveLanguageProvider(selectedLocale));

                ref.read(saveLanguageCodeProvider(selectedLocale.languageCode));

                posts = await ref.read(
                  fetchPostsUserProvider(
                    userDataId: otherUserData!.userDataId,
                    language: selectedLocale.languageCode,
                  ).future,
                );
                promptsData.clear();
                homePrompts.clear();
                promptsData = await ref.read(
                  getUserPromptsProvider(
                    userDataId: otherUserData!.userDataId,
                    language: selectedLocale.languageCode,
                  ).future,
                );

                for (var data in promptsData) {
                  if (data.containsKey('prompt')) {
                    homePrompts.add(data['prompt']);
                  }
                }

                setState(() {
                  currentLanguage = languageCode;
                });
              },
              itemBuilder: (BuildContext context) {
                return [
                  PopupMenuItem<Locale>(
                    value: Locale('en'),
                    child: Text('English'),
                  ),
                  PopupMenuItem<Locale>(
                    value: Locale('hi'),
                    child: Text('हिंदी'),
                  ),
                ];
              },
            ),
          ),
          Stack(
            alignment: Alignment.topCenter,
            children: [
              Builder(
                builder: (context) {
                  return InkWell(
                    onTap: () {
                      Scaffold.of(context).openEndDrawer();
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20.0),
                      child: Icon(Icons.menu_sharp),
                    ),
                  );
                },
              ),
            ],
          ),
        ],
      ),
      body: SafeArea(
        child: SizedBox(
          width: screenWidth,
          height: screenHeight,
          child: SingleChildScrollView(
            primary: true,
            child: SizedBox(
              width: screenWidth,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),
                  SizedBox(
                    // height: screenHeight,
                    width: screenWidth < 450 ? 300 : 500,
                    child: GridView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      // controller: _scrollController,
                      shrinkWrap: true,
                      // physics: const NeverScrollableScrollPhysics(),
                      gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                        mainAxisExtent: 320,
                        // crossAxisCount: 2, // 2 items per row
                        maxCrossAxisExtent: 400,
                        // childAspectRatio: 10,
                        // childAspectRatio: 60 / 5,
                        crossAxisSpacing: 60, // Space between columns
                        mainAxisSpacing: 20, // Space between rows
                      ),
                      itemCount: posts.length,
                      itemBuilder: (BuildContext context, int index) {
                        if (posts.isNotEmpty) {
                          return SizedBox(
                            // height: screenHeight,
                            // width: 300,
                            child: Featured(
                              userName: otherUserData!.userName,
                              userProfile: userProfile,
                              imageUrl: posts[index].imageUrl,
                              isVideo: posts[index].isVideo,
                              text: getLocalizedPageName(
                                context,
                                posts[index].text,
                              ),
                              videoUrl: posts[index].videoUrl,
                              position: index + 1,
                              myUserDataId: myUserData!.userDataId,
                              otherUserDataId: otherUserData!.userDataId,
                            ),
                          );
                        } else {
                          return const Center(child: Text("No posts"));
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
