import 'dart:html' as html;
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/admin/settings/firebase_settings.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/chats/systemprompts/system_prompt_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/domain/providers/admin/admin_provider/firebase_admin.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/domain/providers/user/users/firebase_users.dart';
import 'package:servervanilla2026/presentation/pages/admin/usersettings/drawers/admin_username_drawer.dart';
import 'package:servervanilla2026/presentation/pages/admin/usersettings/drawers/admin_username_enddrawer.dart';
import 'package:servervanilla2026/presentation/pages/admin/usersettings/widgets/admin_input.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/add_admin_dialog.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/delete_user_dialog.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/delete_username_dialog.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/update_admin_user.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/update_username_dialog.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/app_bar.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/custom_button.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/upload_dialog.dart';

class AdminUserName extends ConsumerStatefulWidget {
  const AdminUserName({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AdminUserNameState();
}

class _AdminUserNameState extends ConsumerState<AdminUserName> {
  List<Map<String, dynamic>> userNames = [];
  bool isAdmin = false;
  UserData? myUserData;
  @override
  void initState() {
    super.initState();
    checkAdmin();
    _scrollController.addListener(_scrollListener);
  }

  final TextEditingController personaController = TextEditingController();
  final TextEditingController knowledgeBaseController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController backStoryController = TextEditingController();
  final TextEditingController taglineController = TextEditingController();
  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  String selectedUserId = "";
  String selectedUserName = "Not selected";

  String currentUserId = "gI0dUtuPTfCYbYhN72qN";
  String currentUserDataId = "";
  String currentUserEmail = "";
  bool adminChecked = false;
  bool homeChecked = false;
  String userProfile = "";
  String userTagline = "";
  String userName = "";
  List<Map<String, dynamic>> userData = [
    {"": "Select a user"},
  ];
  List<String> userUsernameData = ["Select a user"];
  List<Map<String, dynamic>> sortedData = [];
  bool isSortEmailAsecdend = true;
  bool isSortTimeAsecdend = false;
  String currentSort = 'timestamp';
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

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
    final allUsers = ref.watch(streamAllUsersProvider);

    final mailUser = ref.watch(
      streamUserMailsProvider(email: currentUserEmail),
    );
    if (!isAdmin) {
      return const Scaffold(
        body: Center(child: Text("You don't have access to this page")),
      );
    } else {
      return Scaffold(
        drawer: AdminUserNameDrawer(
          screenHeight: screenHeight,
          allUsers: allUsers,
          onUserSelect: (userId, email) async {
            _selectUser(userId, email);

            bool isAdmin = await ref.read(
              checkAdminUserProvider(userId: userId).future,
            );

            bool isHomeCheck = await ref.read(
              checkHomeUserProvider(userId: currentUserDataId).future,
            );

            adminChecked = isAdmin;
            homeChecked = isHomeCheck;
          },
          onEmailSortTap: () {
            currentSort = 'email';
            isSortEmailAsecdend = !isSortEmailAsecdend;
            setState(() {});
          },
          onTimeSortTap: () {
            currentSort = 'timestamp';

            isSortTimeAsecdend = !isSortTimeAsecdend;
            setState(() {});
          },
          onEditUserTap: (email, userId) {
            showDialog(
              context: context,
              builder: (context) =>
                  UpdateAdminDialog(previousMail: email, oldUserId: userId),
            );
          },
          isSortEmailAsecdend: isSortEmailAsecdend,
          isSortTimeAsecdend: isSortTimeAsecdend,
          currentSort: currentSort,
          selectedUserId: selectedUserId,
        ),
        endDrawer: UserProfileDrawer(
          selectedUserName: selectedUserName,
          taglineController: taglineController,
          knowledgeBaseController: knowledgeBaseController,
          backStoryController: backStoryController,
          descriptionController: descriptionController,
          userProfile: userProfile,
        ),
        body: screenWidth > 700
            ? SingleChildScrollView(
                primary: true,
                child: SizedBox(
                  width: screenWidth,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: screenHeight,
                        width: 400,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(40),
                            bottomRight: Radius.circular(40),
                          ),
                          shape: BoxShape.rectangle,
                          color: ColorManager.vanillaPrimary,
                        ),
                        child: allUsers.when(
                          data: (data) {
                            sortedData = List.from(data);

                            if (_searchQuery.isNotEmpty) {
                              sortedData = sortedData.where((user) {
                                final email =
                                    user['email']?.toLowerCase() ?? '';
                                return email.contains(_searchQuery);
                              }).toList();
                            }

                            if (currentSort == "email") {
                              sortedData.sort(
                                (a, b) => isSortEmailAsecdend
                                    ? a['email'].compareTo(b['email'])
                                    : b['email'].compareTo(a['email']),
                              );
                            } else {
                              sortedData.sort(
                                (a, b) => isSortTimeAsecdend
                                    ? a['timeStamp'].compareTo(b['timeStamp'])
                                    : b['timeStamp'].compareTo(a['timeStamp']),
                              );
                            }

                            userNames = sortedData.map((user) {
                              final userId = user['userId'];
                              final email = user['email'];
                              return {'userId': userId, 'email': email};
                            }).toList();

                            if (selectedUserId.isEmpty &&
                                userNames.isNotEmpty) {
                              selectedUserId = userNames[0]['userId'];
                              _selectUser(userNames[0]['userId'], data);
                            }

                            return Column(
                              children: [
                                const SizedBox(height: 30),
                                const Icon(
                                  IconlyLight.profile,
                                  color: ColorManager.vanillaSecondry,
                                  size: 60,
                                ),
                                Text(
                                  userNames.length.toString(),
                                  style: const TextStyle(
                                    color: ColorManager.vanillaSecondry,
                                    fontSize: 20,
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0,
                                  ),
                                  child: TextField(
                                    controller: _searchController,
                                    onChanged: (query) {
                                      setState(() {
                                        _searchQuery = query.toLowerCase();
                                      });
                                    },
                                    decoration: InputDecoration(
                                      hintText: 'Search by email',
                                      prefixIcon: const Icon(Icons.search),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      filled: true,
                                      fillColor: Colors.white,
                                    ),
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 16.0,
                                          ),
                                          child: Icon(
                                            currentSort == 'email'
                                                ? IconlyBold.message
                                                : IconlyLight.message,
                                            color: Colors.white,
                                          ),
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            left: 8.0,
                                          ),
                                          child: InkWell(
                                            onTap: () {
                                              currentSort = 'email';
                                              isSortEmailAsecdend =
                                                  !isSortEmailAsecdend;
                                              setState(() {});
                                            },
                                            child: const Text(
                                              "Email",
                                              style: TextStyle(
                                                color: Colors.white,
                                              ),
                                            ),
                                          ),
                                        ),
                                        Icon(
                                          isSortEmailAsecdend
                                              ? IconlyLight.arrowUp
                                              : IconlyLight.arrowDown,
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Padding(
                                          padding: const EdgeInsets.only(
                                            right: 8.0,
                                          ),
                                          child: Icon(
                                            currentSort == 'timestamp'
                                                ? IconlyBold.timeCircle
                                                : IconlyLight.timeCircle,
                                            color: Colors.white,
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () {
                                            currentSort = 'timestamp';

                                            isSortTimeAsecdend =
                                                !isSortTimeAsecdend;
                                            setState(() {});
                                          },
                                          child: const Text(
                                            "Time",
                                            style: TextStyle(
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                        Icon(
                                          isSortTimeAsecdend
                                              ? IconlyLight.arrowUp
                                              : IconlyLight.arrowDown,
                                          color: Colors.white,
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                SizedBox(
                                  height: screenHeight - 200,
                                  child: SingleChildScrollView(
                                    child: ListView.builder(
                                      itemCount: userNames.length,
                                      shrinkWrap: true,
                                      itemBuilder: (context, index) {
                                        final userMap = userNames[index];
                                        final userId = userMap['userId'];
                                        final email = userMap['email'];

                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 8.0,
                                          ),
                                          child: InkWell(
                                            onTap: () async {
                                              print("Tapped on _selectUser");
                                              _selectUser(userId, data);

                                              bool isAdmin = await ref.read(
                                                checkAdminUserProvider(
                                                  userId: userId,
                                                ).future,
                                              );

                                              print(
                                                "This is the current UserDataId $currentUserDataId",
                                              );

                                              bool isHomeCheck = await ref.read(
                                                checkHomeUserProvider(
                                                  userId: currentUserDataId,
                                                ).future,
                                              );
                                              adminChecked = isAdmin;
                                              homeChecked = isHomeCheck;
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: selectedUserId == userId
                                                    ? Colors.white
                                                    : Colors.transparent,
                                                border: Border.all(
                                                  color: Colors.white,
                                                  width: 0.5,
                                                ),
                                                borderRadius:
                                                    const BorderRadius.all(
                                                      Radius.circular(20),
                                                    ),
                                              ),
                                              child: Padding(
                                                padding: const EdgeInsets.all(
                                                  8.0,
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Text(
                                                      "Email: $email\nUserId: $userId",
                                                      style: TextStyle(
                                                        color:
                                                            selectedUserId ==
                                                                userId
                                                            ? Colors.black
                                                            : Colors.white,
                                                      ),
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        showDialog(
                                                          context: context,
                                                          builder: (context) =>
                                                              UpdateAdminDialog(
                                                                previousMail:
                                                                    email,
                                                                oldUserId:
                                                                    userId,
                                                              ),
                                                        );
                                                      },
                                                      child: Icon(
                                                        IconlyLight.edit,
                                                        color:
                                                            selectedUserId ==
                                                                userId
                                                            ? Colors.black
                                                            : Colors.white,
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
                                  ),
                                ),
                              ],
                            );
                          },
                          error: (error, stackTrace) =>
                              Text('Error: $error $stackTrace'),
                          loading: () =>
                              const Center(child: CircularProgressIndicator()),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20.0),
                        child: SizedBox(
                          width: 500,
                          height: screenHeight - 40,
                          child: Column(
                            children: [
                              SizedBox(
                                width: 600,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Row(
                                      children: [
                                        Checkbox(
                                          value: adminChecked,
                                          onChanged: (bool? value) async {
                                            if (value != null) {
                                              setState(() {
                                                adminChecked = value;
                                              });
                                              if (value) {
                                                await ref.read(
                                                  addUserIdToAdminUserProvider(
                                                    userId: currentUserId,
                                                  ).future,
                                                );
                                              } else {
                                                await ref.read(
                                                  removeUserIdFromAdminUserProvider(
                                                    removeUserId: currentUserId,
                                                  ).future,
                                                );
                                              }
                                            }
                                          },
                                        ),
                                        const Text(
                                          "Admin",
                                          style: TextStyle(fontSize: 14),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Checkbox(
                                          value: homeChecked,
                                          onChanged: (bool? value) async {
                                            if (value != null) {
                                              setState(() {
                                                homeChecked = value;
                                              });
                                              if (value) {
                                                try {
                                                  await ref.read(
                                                    updateHomeUserDataIdProvider(
                                                      userId: currentUserId,
                                                      userDataId:
                                                          currentUserDataId,
                                                      userName:
                                                          selectedUserName,
                                                    ).future,
                                                  );
                                                } catch (e) {
                                                  CustomToast.failureToast(
                                                    context,
                                                    "Error occurred",
                                                    e.toString(),
                                                  );
                                                }
                                              } else {}
                                            }
                                          },
                                        ),
                                        const Text(
                                          "Home",
                                          style: TextStyle(fontSize: 14),
                                        ),
                                      ],
                                    ),
                                    CustomButton(
                                      text: "Delete user",
                                      bgColor: ColorManager.alertColor,
                                      width: 140,
                                      onPressed: () {
                                        if (selectedUserName ==
                                            "Not selected") {
                                          CustomToast.failureToast(
                                            context,
                                            "Select user!",
                                            "user is not selected",
                                          );
                                        } else {
                                          showDialog(
                                            context: context,
                                            builder: (context) =>
                                                DeleteUserDialog(
                                                  selectedUser:
                                                      selectedUserName,
                                                  userId: currentUserId,
                                                  userDataNames: userData,
                                                  onDelete: () {
                                                    setState(() {});
                                                  },
                                                ),
                                          );
                                        }
                                      },
                                      height: 20,
                                      fontSize: 12,
                                      textColor: ColorManager.white,
                                    ),
                                  ],
                                ),
                              ),
                              SingleChildScrollView(
                                child: SizedBox(
                                  height: screenHeight - 10,
                                  child: ListView.builder(
                                    shrinkWrap: true,
                                    itemCount: userUsernameData.length,
                                    scrollDirection: Axis.vertical,
                                    itemBuilder: (context, index) {
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 4.0,
                                        ),
                                        child: InkWell(
                                          onTap: () async {
                                            selectedUserName =
                                                userUsernameData[index];

                                            String fetchurl =
                                                await FirebaseSettings.fetchSiteUrl();
                                            String shareUrl =
                                                '$fetchurl@$selectedUserName';

                                            html.window.open(
                                              shareUrl,
                                              '_blank',
                                            );

                                            final selectedUserDataId = userData
                                                .firstWhere(
                                                  (data) =>
                                                      data.values.first
                                                          .toString() ==
                                                      selectedUserName,
                                                )
                                                .keys
                                                .first;

                                            currentUserDataId =
                                                selectedUserDataId;
                                            homeChecked = await ref.read(
                                              checkHomeUserProvider(
                                                userId: currentUserDataId,
                                              ).future,
                                            );
                                            myUserData = await ref.read(
                                              getUserDataUsingDataIdProvider(
                                                userDataId: currentUserDataId,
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
                                            }
                                            setState(() {});
                                          },
                                          child: Container(
                                            width: 300,
                                            decoration: BoxDecoration(
                                              color:
                                                  selectedUserName ==
                                                      userUsernameData[index]
                                                  ? ColorManager.vanillaPrimary
                                                  : Colors.white,
                                              border: Border.all(
                                                color: Colors.black,
                                                width: 0.5,
                                              ),
                                              borderRadius:
                                                  const BorderRadius.all(
                                                    Radius.circular(20),
                                                  ),
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.all(
                                                8.0,
                                              ),
                                              child: Row(
                                                children: [
                                                  Icon(
                                                    IconlyLight.profile,
                                                    color:
                                                        selectedUserName ==
                                                            userUsernameData[index]
                                                        ? Colors.white
                                                        : Colors.black,
                                                  ),
                                                  const SizedBox(width: 10),
                                                  Text(
                                                    userUsernameData[index],
                                                    style: TextStyle(
                                                      color:
                                                          selectedUserName ==
                                                              userUsernameData[index]
                                                          ? Colors.white
                                                          : Colors.black,
                                                    ),
                                                  ),
                                                  const Spacer(flex: 1),
                                                  InkWell(
                                                    onTap: () async {
                                                      String getUserId(
                                                        String userName,
                                                      ) {
                                                        for (var user
                                                            in userData) {
                                                          if (user
                                                              .containsValue(
                                                                userName,
                                                              )) {
                                                            return user
                                                                .keys
                                                                .first;
                                                          }
                                                        }
                                                        return "";
                                                      }

                                                      String
                                                      userDataId = getUserId(
                                                        userUsernameData[index],
                                                      );

                                                      List<String>
                                                      typeOfUser = await ref.read(
                                                        getUserTypesFromSettingsProvider
                                                            .future,
                                                      );
                                                      showDialog(
                                                        context: context,
                                                        builder: (context) =>
                                                            UpdateUserNameDialog(
                                                              selectedUsername:
                                                                  userUsernameData[index],
                                                              selectedUserId:
                                                                  currentUserId,
                                                              selectedUserDataId:
                                                                  userDataId,
                                                              currentUserType:
                                                                  myUserData!
                                                                      .userType,
                                                              typeOfUser:
                                                                  typeOfUser,
                                                              onUpdateUsername:
                                                                  (
                                                                    newUserName,
                                                                  ) {
                                                                    setState(() {
                                                                      userUsernameData[index] =
                                                                          newUserName;
                                                                    });
                                                                  },
                                                            ),
                                                      );
                                                    },
                                                    child: Icon(
                                                      IconlyLight.edit,
                                                      color:
                                                          selectedUserName ==
                                                              userUsernameData[index]
                                                          ? Colors.white
                                                          : Colors.black,
                                                    ),
                                                  ),
                                                  const SizedBox(width: 4),
                                                  InkWell(
                                                    onTap: () {
                                                      String getUserId(
                                                        String userName,
                                                      ) {
                                                        for (var user
                                                            in userData) {
                                                          if (user
                                                              .containsValue(
                                                                userName,
                                                              )) {
                                                            return user
                                                                .keys
                                                                .first;
                                                          }
                                                        }
                                                        return "";
                                                      }

                                                      String
                                                      userDataId = getUserId(
                                                        userUsernameData[index],
                                                      );

                                                      showDialog(
                                                        context: context,
                                                        builder: (context) =>
                                                            DeleteUserNameDialog(
                                                              selectedUser:
                                                                  userUsernameData[index],
                                                              userDataId:
                                                                  userDataId,
                                                              userUserData:
                                                                  userUsernameData,
                                                              userId:
                                                                  currentUserId,
                                                              onDelete: () {
                                                                setState(() {});
                                                              },
                                                            ),
                                                      );
                                                    },
                                                    child: Icon(
                                                      IconlyLight.delete,
                                                      color:
                                                          selectedUserName ==
                                                              userUsernameData[index]
                                                          ? Colors.white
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
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: 440,
                        height: screenHeight,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(40),
                            bottomLeft: Radius.circular(40),
                          ),
                          shape: BoxShape.rectangle,
                          color: ColorManager.vanillaPrimary,
                        ),
                        child: SingleChildScrollView(
                          controller: _scrollController,
                          child: Column(
                            children: [
                              AppNavBar(
                                showMenu: false,
                                onPressEdit: () async {},
                                showEdit: false,
                                profileName: "",
                                totalChatUser: 0,
                                totalLikeUser: 0,
                                userProfile: userProfile,
                                userName: selectedUserName,
                              ),
                              const SizedBox(height: 4),
                              Stack(
                                children: [
                                  Align(
                                    alignment: Alignment.center,
                                    child: SizedBox(
                                      width: 300,
                                      child: Center(
                                        child: Text(
                                          selectedUserName,
                                          style: GoogleFonts.raleway(
                                            textStyle: const TextStyle(
                                              fontWeight: FontWeight.w700,
                                              color: Colors.white,
                                              fontSize: 16,
                                            ),
                                          ),
                                          softWrap: true,
                                          textAlign: TextAlign.center,
                                          maxLines: 1,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                width: 400,
                                child: Row(
                                  children: [
                                    Text(
                                      "Tagline : ",
                                      textAlign: TextAlign.left,
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                height: 100,
                                child: AdminInputText(
                                  title: "",
                                  onPressed: () {},
                                  icon: Icons.abc,
                                  showIcon: false,
                                  titleOff: true,
                                  hintText: "No tagline provided",
                                  maxLines: 4,
                                  height: 100,
                                  width: 400,
                                  textEditingController: taglineController,
                                  heightMain: 100,
                                  textWidth: 399,
                                  widthMain: 400,
                                  readOnly: true,
                                ),
                              ),
                              const SizedBox(height: 10),
                              const SizedBox(
                                width: 400,
                                child: Row(
                                  children: [
                                    Text(
                                      "KnowledgeBase : ",
                                      textAlign: TextAlign.left,
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                height: 180,
                                child: AdminInputText(
                                  title: "",
                                  onPressed: () {},
                                  icon: Icons.abc,
                                  showIcon: false,
                                  titleOff: true,
                                  hintText: "No knowledgeBase provided",
                                  maxLines: 6,
                                  height: 160,
                                  width: 400,
                                  textEditingController:
                                      knowledgeBaseController,
                                  heightMain: 160,
                                  textWidth: 399,
                                  widthMain: 400,
                                  readOnly: true,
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
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                height: 180,
                                child: AdminInputText(
                                  title: "",
                                  onPressed: () {},
                                  icon: Icons.abc,
                                  showIcon: false,
                                  titleOff: true,
                                  hintText: "No backStory provided",
                                  maxLines: 6,
                                  height: 160,
                                  width: 400,
                                  textEditingController: backStoryController,
                                  heightMain: 160,
                                  textWidth: 399,
                                  widthMain: 400,
                                  readOnly: true,
                                ),
                              ),
                              const SizedBox(
                                width: 400,
                                child: Row(
                                  children: [
                                    Text(
                                      "Description : ",
                                      textAlign: TextAlign.left,
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 10),
                              SizedBox(
                                height: 180,
                                child: AdminInputText(
                                  title: "",
                                  onPressed: () {},
                                  icon: Icons.abc,
                                  showIcon: false,
                                  titleOff: true,
                                  hintText: "No description provided",
                                  maxLines: 6,
                                  height: 160,
                                  width: 400,
                                  textEditingController: descriptionController,
                                  heightMain: 160,
                                  textWidth: 399,
                                  widthMain: 400,
                                  readOnly: true,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : SingleChildScrollView(
                primary: true,
                child: SizedBox(
                  width: screenWidth,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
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
                                    padding: EdgeInsets.only(
                                      top: 20.0,
                                      left: 5,
                                    ),
                                    child: Icon(IconlyLight.message),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 20.0),
                        child: SizedBox(
                          width: screenWidth - 80,
                          height: screenHeight - 40,
                          child: Column(
                            children: [
                              SizedBox(height: 60),
                              SizedBox(
                                width: 600,
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  children: [
                                    Row(
                                      children: [
                                        Checkbox(
                                          value: adminChecked,
                                          onChanged: (bool? value) async {
                                            if (value != null) {
                                              setState(() {
                                                adminChecked = value;
                                              });
                                              if (value) {
                                                await ref.read(
                                                  addUserIdToAdminUserProvider(
                                                    userId: currentUserId,
                                                  ).future,
                                                );
                                              } else {
                                                await ref.read(
                                                  removeUserIdFromAdminUserProvider(
                                                    removeUserId: currentUserId,
                                                  ).future,
                                                );
                                              }
                                            }
                                          },
                                        ),
                                        const Text(
                                          "Admin",
                                          style: TextStyle(fontSize: 14),
                                        ),
                                      ],
                                    ),
                                    Row(
                                      children: [
                                        Checkbox(
                                          value: homeChecked,
                                          onChanged: (bool? value) async {
                                            if (value != null) {
                                              setState(() {
                                                homeChecked = value;
                                              });
                                              if (value) {
                                                try {
                                                  await ref.read(
                                                    updateHomeUserDataIdProvider(
                                                      userId: currentUserId,
                                                      userDataId:
                                                          currentUserDataId,
                                                      userName:
                                                          selectedUserName,
                                                    ).future,
                                                  );
                                                } catch (e) {
                                                  CustomToast.failureToast(
                                                    context,
                                                    "Error occurred",
                                                    e.toString(),
                                                  );
                                                }
                                              } else {}
                                            }
                                          },
                                        ),
                                        const Text(
                                          "Home",
                                          style: TextStyle(fontSize: 14),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              CustomButton(
                                text: "Delete user",
                                bgColor: ColorManager.alertColor,
                                width: 140,
                                onPressed: () {
                                  if (selectedUserName == "Not selected") {
                                    CustomToast.failureToast(
                                      context,
                                      "Select user!",
                                      "user is not selected",
                                    );
                                  } else {
                                    showDialog(
                                      context: context,
                                      builder: (context) => DeleteUserDialog(
                                        selectedUser: selectedUserName,
                                        userId: currentUserId,
                                        userDataNames: userData,
                                      ),
                                    );
                                  }
                                },
                                height: 20,
                                fontSize: 12,
                                textColor: ColorManager.white,
                              ),
                              SizedBox(
                                height: screenHeight - 170,
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  itemCount: userUsernameData.length,
                                  scrollDirection: Axis.vertical,
                                  itemBuilder: (context, index) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 4.0,
                                      ),
                                      child: InkWell(
                                        onTap: () async {
                                          selectedUserName =
                                              userUsernameData[index];
                                          final selectedUserDataId = userData
                                              .firstWhere(
                                                (data) =>
                                                    data.values.first
                                                        .toString() ==
                                                    selectedUserName,
                                              )
                                              .keys
                                              .first;

                                          currentUserDataId =
                                              selectedUserDataId;
                                          myUserData =
                                              await FirebaseUserData.getUserDataUsingDataId(
                                                currentUserDataId,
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
                                          }
                                          setState(() {});
                                        },
                                        child: Container(
                                          width: 300,
                                          decoration: BoxDecoration(
                                            color:
                                                selectedUserName ==
                                                    userUsernameData[index]
                                                ? ColorManager.vanillaPrimary
                                                : Colors.white,
                                            border: Border.all(
                                              color: Colors.black,
                                              width: 0.5,
                                            ),
                                            borderRadius:
                                                const BorderRadius.all(
                                                  Radius.circular(20),
                                                ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              children: [
                                                Icon(
                                                  IconlyLight.profile,
                                                  color:
                                                      selectedUserName ==
                                                          userUsernameData[index]
                                                      ? Colors.white
                                                      : Colors.black,
                                                ),
                                                const SizedBox(width: 10),
                                                Text(
                                                  userUsernameData[index],
                                                  style: TextStyle(
                                                    color:
                                                        selectedUserName ==
                                                            userUsernameData[index]
                                                        ? Colors.white
                                                        : Colors.black,
                                                  ),
                                                ),
                                                const Spacer(flex: 1),
                                                InkWell(
                                                  onTap: () async {
                                                    String getUserId(
                                                      String userName,
                                                    ) {
                                                      for (var user
                                                          in userData) {
                                                        if (user.containsValue(
                                                          userName,
                                                        )) {
                                                          return user
                                                              .keys
                                                              .first;
                                                        }
                                                      }
                                                      return "";
                                                    }

                                                    String
                                                    userDataId = getUserId(
                                                      userUsernameData[index],
                                                    );
                                                    List<String>
                                                    typeOfUser = await ref.read(
                                                      getUserTypesFromSettingsProvider
                                                          .future,
                                                    );
                                                    showDialog(
                                                      context: context,
                                                      builder: (context) =>
                                                          UpdateUserNameDialog(
                                                            currentUserType:
                                                                myUserData!
                                                                    .userType,
                                                            typeOfUser:
                                                                typeOfUser,
                                                            selectedUsername:
                                                                userUsernameData[index],
                                                            selectedUserId:
                                                                currentUserId,
                                                            selectedUserDataId:
                                                                userDataId,
                                                            onUpdateUsername:
                                                                (newUserName) {
                                                                  setState(() {
                                                                    userUsernameData[index] =
                                                                        newUserName;
                                                                  });
                                                                },
                                                          ),
                                                    );
                                                  },
                                                  child: Icon(
                                                    IconlyLight.edit,
                                                    color:
                                                        selectedUserName ==
                                                            userUsernameData[index]
                                                        ? Colors.white
                                                        : Colors.black,
                                                  ),
                                                ),
                                                const SizedBox(width: 4),
                                                InkWell(
                                                  onTap: () {
                                                    String getUserId(
                                                      String userName,
                                                    ) {
                                                      for (var user
                                                          in userData) {
                                                        if (user.containsValue(
                                                          userName,
                                                        )) {
                                                          return user
                                                              .keys
                                                              .first;
                                                        }
                                                      }
                                                      return "";
                                                    }

                                                    String
                                                    userDataId = getUserId(
                                                      userUsernameData[index],
                                                    );

                                                    showDialog(
                                                      context: context,
                                                      builder: (context) =>
                                                          DeleteUserNameDialog(
                                                            selectedUser:
                                                                userUsernameData[index],
                                                            userDataId:
                                                                userDataId,
                                                            userUserData:
                                                                userUsernameData,
                                                            userId:
                                                                currentUserId,
                                                            onDelete: () {
                                                              setState(() {});
                                                            },
                                                          ),
                                                    );
                                                  },
                                                  child: Icon(
                                                    IconlyLight.delete,
                                                    color:
                                                        selectedUserName ==
                                                            userUsernameData[index]
                                                        ? Colors.white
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
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(
                        height: screenHeight,
                        child: Stack(
                          alignment: Alignment.topLeft,
                          children: [
                            Builder(
                              builder: (context) {
                                return InkWell(
                                  onTap: () {
                                    Scaffold.of(context).openEndDrawer();
                                  },
                                  child: const Padding(
                                    padding: EdgeInsets.only(
                                      top: 20.0,
                                      left: 5,
                                    ),
                                    child: Icon(IconlyLight.profile),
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
              visible: true,
              children: [
                SpeedDialChild(
                  child: const Icon(IconlyLight.paper, color: Colors.white),
                  backgroundColor: ColorManager.vanillaPrimary,
                  onTap: () {
                    print("xls tapped");
                    showDialog(
                      context: context,
                      builder: (context) => UploadXlsDialog(),
                    );
                  },
                  label: 'Add XLS',
                  labelStyle: const TextStyle(
                    fontWeight: FontWeight.w500,
                    color: Colors.white,
                    fontSize: 16.0,
                  ),
                  labelBackgroundColor: ColorManager.vanillaPrimary,
                ),
                SpeedDialChild(
                  child: const Icon(IconlyLight.addUser, color: Colors.white),
                  backgroundColor: ColorManager.vanillaPrimary,
                  onTap: () {
                    print("Add user tapped");
                    showDialog(
                      context: context,
                      builder: (context) => AddAdminDialog(),
                    );
                  },
                  label: 'Add user',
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
  }

  final ScrollController _scrollController = ScrollController();
  bool _showUpArrow = false;
  bool _showDownArrow = true;

  void _scrollUp() {
    _scrollController.animateTo(
      _scrollController.offset - 100,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void _scrollListener() {
    setState(() {
      _showUpArrow = _scrollController.offset > 0;

      _showDownArrow =
          _scrollController.offset < _scrollController.position.maxScrollExtent;
    });
  }

  void _scrollDown() {
    _scrollController.animateTo(
      _scrollController.offset + 100,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void getMyUserData({required String currentUserDataId}) async {
    myUserData = await ref.read(
      getUserDataUsingDataIdProvider(userDataId: currentUserDataId).future,
    );
    if (myUserData != null) {
      SystemPrompt systemPrompt = await FirebaseUserData.fetchPromptsForUser(
        userDataId: myUserData!.userDataId,
      );
      userProfile = myUserData!.userProfilePic;
      userTagline = myUserData!.tagLine;
      userName = myUserData!.userName;
      selectedUserName = myUserData!.userName;

      personaController.text = systemPrompt.persona;
      knowledgeBaseController.text = systemPrompt.knowledgeBase;
      backStoryController.text = systemPrompt.backStory;
      descriptionController.text = myUserData!.description;
      taglineController.text = myUserData!.tagLine;
    }
    print("Thi is my userData $myUserData");
    setState(() {});
  }

  void _selectUser(String userId, List<dynamic> data) async {
    try {
      print("Selecting user with userId: $userId");

      final selectedUser = data.firstWhere(
        (user) => user['userId'] == userId,
        orElse: () => <String, dynamic>{},
      );

      if (selectedUser.isNotEmpty) {
        userData = await FirebaseUser.fetchUsernames(userId);
        userData = userData.map((item) => item).toList();

        userUsernameData = userData
            .map((userData) => userData.values.first.toString())
            .toList();

        currentUserId = selectedUser['userId'] ?? '';
        selectedUserId = selectedUser['userId'] ?? '';
        currentUserEmail = selectedUser['email'] ?? '';

        selectedUserName = userUsernameData.isNotEmpty
            ? userUsernameData.first
            : '';

        final selectedUserDataId = userData.isNotEmpty
            ? userData
                  .firstWhere(
                    (data) => data.values.first.toString() == selectedUserName,
                    orElse: () => <String, dynamic>{},
                  )
                  .keys
                  .first
            : '';

        if (selectedUserDataId.isNotEmpty) {
          myUserData = await ref.read(
            getUserDataUsingDataIdProvider(
              userDataId: selectedUserDataId,
            ).future,
          );

          currentUserDataId = selectedUserDataId;
          print("Selected UserData $currentUserDataId");

          if (myUserData != null) {
            SystemPrompt systemPrompt =
                await FirebaseUserData.fetchPromptsForUser(
                  userDataId: myUserData!.userDataId,
                );

            userProfile = myUserData!.userProfilePic;
            userTagline = myUserData!.tagLine;
            userName = myUserData!.userName;
            selectedUserName = myUserData!.userName;
            personaController.text = systemPrompt.persona;
            knowledgeBaseController.text = systemPrompt.knowledgeBase;
            backStoryController.text = systemPrompt.backStory;
            descriptionController.text = myUserData!.description;
            taglineController.text = myUserData!.tagLine;
          }
        }
      }
    } catch (e) {
      print("Error selecting user: ${e.toString()}");
    }
    setState(() {});
  }
}
