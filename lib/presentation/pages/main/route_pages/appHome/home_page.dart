import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/data/firebase/main/firebase_routes.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/user/posts/post_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/auth/auth_provider.dart';
import 'package:servervanilla2026/domain/providers/user/posts/posts_provider.dart';
import 'package:servervanilla2026/domain/providers/user/prompts/firebase_prompts.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/l10n/l1On.dart';
import 'package:servervanilla2026/main.dart';
import 'package:servervanilla2026/presentation/globalwidgets/drawer/profile_drawer.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/featured_widget.dart';

import 'package:servervanilla2026/presentation/pages/user/widgets/prompts_drawer.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  String userProfile = "";
  UserData? otherUserData;
  UserData? myUserData;
  bool isAnonymous = true;

  List<Map<String, dynamic>> promptsData = [];
  List<String> homePrompts = [];
  List<PostModel> posts = [];

  bool isFollowed = false;
  bool adminCheck = false;
  List<String> filteredPrompts = [];

  String userTagline = "";
  String otherPageId = "", homeUserName = "";
  String myUserDataId = "";
  String otherUserDataId = "";

  String myUserName = "";
  String myUserTagline = "";
  String myUserProfile = "";

  String languageCode = "En";
  String currentLanguage = "en";
  List<String> usersDataIds = [];
  bool isLoading = false;

  Future<void> _fetchUser() async {
    setState(() {
      isLoading = true;
    });

    usersDataIds = await FirebaseRoutes.fetchRoutesUsersIds("appHome");

    print("This are the users data ids $usersDataIds");

    currentLanguage = await ref.read(getLanguageCodeProvider.future);
    if (FirebaseAuth.instance.currentUser == null) {
      ref.read(signUpAnonymouslyProvider);
      ref.read(clearUserProvider);
      setState(() {});
    }
    if (usersDataIds.isNotEmpty) {
      try {
        otherUserData = await FirebaseUserData.getUserDataUsingDataId(
          usersDataIds.first,
        );

        if (otherUserData != null) {
          userProfile = otherUserData!.userProfilePic;
          otherUserDataId = otherUserData!.userDataId;
          userTagline = otherUserData!.tagLine;
          otherPageId = otherUserData!.userDataId;
          homeUserName = otherUserData!.userName;
          promptsData = await ref.read(
            getUserPromptsProvider(
              userDataId: otherUserDataId,
              language: currentLanguage,
            ).future,
          );
          for (var data in promptsData) {
            if (data.containsKey('prompt')) {
              homePrompts.add(data['prompt']);
            }
          }
        }

        for (String userDataId in usersDataIds) {
          otherUserData = await FirebaseUserData.getUserDataUsingDataId(
            userDataId,
          );

          if (otherUserData != null) {
            List<dynamic> userPostsDynamic = await ref.read(
              fetchPostsUserProvider(
                userDataId: otherUserData!.userDataId,
                language: currentLanguage,
              ).future,
            );

            print("This are the user posts $userPostsDynamic");

            List<PostModel> userPosts = userPostsDynamic.map((post) {
              if (post is PostModel) {
                return post.copyWith(userData: otherUserData);
              } else {
                return PostModel.fromMap(
                  post,
                ).copyWith(userData: otherUserData);
              }
            }).toList();

            posts.addAll(userPosts);
          }
        }

        print("This are the posts $posts");
        setState(() {});
      } catch (e) {
        print("Failed home ${e.toString()}");
      }
    }

    if (FirebaseAuth.instance.currentUser!.isAnonymous == false &&
        FirebaseAuth.instance.currentUser != null) {
      String selectedUserDataId = ref.read(getCurrentUserDataIdProvider);
      if (selectedUserDataId.isNotEmpty) {
        myUserData = await ref.read(
          getUserDataUsingDataIdProvider(userDataId: selectedUserDataId).future,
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

      adminCheck = ref.read(getIsAdminProvider);
      isAnonymous = false;
      // setState(() {});
    }

    try {
      if (otherUserData != null && myUserData != null) {
        isFollowed = await ref.read(
          isFollowingProvider(
            followingUserDataId: otherUserData!.userDataId,
            userDataId: myUserData!.userDataId,
          ).future,
        );
      }
    } catch (e) {
      print("isFollowed check ${e.toString()}");
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    _fetchUser();
    super.initState();
  }

  String selectedSide = "";

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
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
                    userType: 'person',
                    userId: "",
                    userName: "",
                    userProfilePic: "",
                    tagLine: "",
                    description: "",
                    userDataId: "",
                    timeStamp: Timestamp.now(),
                  ),
              otherUserData: otherUserData!,
              promptsData: [],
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
              child: const Padding(
                padding: EdgeInsets.only(top: 20.0, left: 6),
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
            padding: const EdgeInsets.only(right: 20.0, top: 24),
            child: PopupMenuButton<String>(
              onSelected: (String newValue) {
                if (newValue == "Supply Side") {
                  context.go("/supply");
                } else if (newValue == "Demand Side") {
                  context.go("/demand");
                } else if (newValue == "Network Side") {
                  context.go("/network");
                }
                setState(() {
                  selectedSide = newValue;
                });
              },
              itemBuilder: (BuildContext context) => [
                PopupMenuItem(value: "Demand Side", child: Text("Demand Side")),
                PopupMenuItem(value: "Supply Side", child: Text("Supply Side")),
                PopupMenuItem(
                  value: "Network Side",
                  child: Text("Network Side"),
                ),
              ],
              child: Row(
                children: [
                  const Text(
                    "Side",
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  const Icon(Icons.arrow_drop_down, color: Colors.black),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 20.0, right: 0),
            child: Consumer(
              builder: (context, ref, child) {
                Locale currentLocale = ref.watch(localeProvider);

                String languageLabel = currentLocale.languageCode == 'en'
                    ? 'En'
                    : 'हिं';

                return Text(
                  languageLabel,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 12.0, right: 10),
            child: PopupMenuButton<Locale>(
              icon: const Icon(Icons.language),
              onSelected: (Locale selectedLocale) async {
                ref.read(localeProvider.notifier).state = selectedLocale;

                ref.read(saveLanguageProvider(selectedLocale));

                ref.read(saveLanguageCodeProvider(selectedLocale.languageCode));
                posts.clear();
                for (String userDataId in usersDataIds) {
                  otherUserData = await FirebaseUserData.getUserDataUsingDataId(
                    userDataId,
                  );

                  if (otherUserData != null) {
                    List<dynamic> userPostsDynamic = await ref.read(
                      fetchPostsUserProvider(
                        userDataId: otherUserData!.userDataId,
                        language: selectedLocale.languageCode,
                      ).future,
                    );

                    List<PostModel> userPosts = userPostsDynamic.map((post) {
                      if (post is PostModel) {
                        return post.copyWith(userData: otherUserData);
                      } else {
                        return PostModel.fromMap(
                          post,
                        ).copyWith(userData: otherUserData);
                      }
                    }).toList();

                    posts.addAll(userPosts);
                  }
                }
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

                print(
                  "This is current language ${selectedLocale.languageCode}",
                );
              },
              itemBuilder: (BuildContext context) {
                return [
                  const PopupMenuItem<Locale>(
                    value: Locale('en'),
                    child: Text('English'),
                  ),
                  const PopupMenuItem<Locale>(
                    value: Locale('hi'),
                    child: Text('हिंदी'),
                  ),
                ];
              },
            ),
          ),
          Builder(
            builder: (context) {
              return InkWell(
                onTap: () {
                  Scaffold.of(context).openEndDrawer();
                },
                child: const Padding(
                  padding: EdgeInsets.only(top: 20.0, right: 6),
                  child: Icon(Icons.menu_sharp),
                ),
              );
            },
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
                      physics: const NeverScrollableScrollPhysics(),
                      // controller: _scrollController,
                      shrinkWrap: true,
                      // physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithMaxCrossAxisExtent(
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
                            child: Featured(
                              userName: posts[index].userData!.userName,
                              userProfile:
                                  posts[index].userData!.userProfilePic,
                              imageUrl: posts[index].imageUrl,
                              isVideo: posts[index].isVideo,
                              position: index + 1,
                              text: getLocalizedPageName(
                                context,
                                posts[index].text,
                              ),
                              videoUrl: posts[index].videoUrl,
                              myUserDataId: myUserDataId,
                              otherUserDataId:
                                  posts[index].userData!.userDataId,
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
