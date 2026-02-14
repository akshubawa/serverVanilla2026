import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/admin/admin_provider/firebase_admin.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/domain/providers/user/users/firebase_users.dart';
import 'package:servervanilla2026/presentation/globalwidgets/drawer/route_drawer.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/delete_user_dialog.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/delete_username_dialog.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/update_admin_user.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/update_username_dialog.dart';
import 'package:servervanilla2026/presentation/pages/admin/dataedit/widgets/add_username_users.dart';

class DataEditUsersPage extends ConsumerStatefulWidget {
  const DataEditUsersPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _DataEditUsersPageState();
}

class _DataEditUsersPageState extends ConsumerState<DataEditUsersPage> {
  final FocusNode _focusNode = FocusNode();
  List<Map<String, dynamic>> userNames = [];
  bool sortByEmailAsc = true;
  bool sortByTimestampAsc = true;
  bool isAdmin = false;
  UserData? myUserData;
  @override
  void initState() {
    super.initState();
    checkAdmin();
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  String selectedUserId = "";
  String selectedUserName = "Not selected";

  int toggleIndexUser = 5;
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

  final TextEditingController subject = TextEditingController();
  final TextEditingController body = TextEditingController();
  final TextEditingController bioController = TextEditingController();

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
        body: SingleChildScrollView(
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
                          final email = user['email']?.toLowerCase() ?? '';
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

                      if (selectedUserId.isEmpty && userNames.isNotEmpty) {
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  Padding(
                                    padding: const EdgeInsets.only(left: 16.0),
                                    child: Icon(
                                      currentSort == 'email'
                                          ? IconlyBold.message
                                          : IconlyLight.message,
                                      color: Colors.white,
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 8.0),
                                    child: InkWell(
                                      onTap: () {
                                        currentSort = 'email';
                                        isSortEmailAsecdend =
                                            !isSortEmailAsecdend;
                                        setState(() {});
                                      },
                                      child: const Text(
                                        "Email",
                                        style: TextStyle(color: Colors.white),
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
                                    padding: const EdgeInsets.only(right: 8.0),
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

                                      isSortTimeAsecdend = !isSortTimeAsecdend;
                                      setState(() {});
                                    },
                                    child: const Text(
                                      "Time",
                                      style: TextStyle(color: Colors.white),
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

                                        bool isHomeCheck = await ref.read(
                                          checkHomeUserProvider(
                                            userId: userId,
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
                                          borderRadius: const BorderRadius.all(
                                            Radius.circular(20),
                                          ),
                                        ),
                                        child: Padding(
                                          padding: const EdgeInsets.all(8.0),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                "Email: $email\nUserId: $userId",
                                                style: TextStyle(
                                                  color:
                                                      selectedUserId == userId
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
                                                          previousMail: email,
                                                          oldUserId: userId,
                                                        ),
                                                  );
                                                },
                                                child: Icon(
                                                  IconlyLight.edit,
                                                  color:
                                                      selectedUserId == userId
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
                SizedBox(
                  width: screenWidth - 400,
                  height: screenHeight,
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 20.0),
                      child: SizedBox(
                        width: 500,
                        height: screenHeight - 40,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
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
                                                    userName: selectedUserName,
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
                                    text: "Add UserName",
                                    borderRadius: 16,
                                    bgColor: ColorManager.vanillaPrimary,
                                    width: 140,
                                    onPressed: () {
                                      if (selectedUserName == "Not selected") {
                                        CustomToast.failureToast(
                                          context,
                                          "Upcoming!",
                                          "Feature is in process",
                                        );
                                      } else {
                                        showDialog(
                                          context: context,
                                          builder: (context) =>
                                              AddUserNameUsers(
                                                onAdd: (userDataId, userName) {
                                                  _selectUser(
                                                    selectedUserId,
                                                    sortedData,
                                                  );
                                                },
                                                dataEditUserId: selectedUserId,
                                              ),
                                        );
                                      }
                                    },
                                    height: 20,

                                    textColor: ColorManager.white,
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
                                          builder: (context) =>
                                              DeleteUserDialog(
                                                selectedUser: selectedUserName,
                                                userId: currentUserId,
                                                userDataNames: userData,
                                              ),
                                        );
                                        setState(() {
                                          toggleIndexUser = 5;
                                        });
                                      }
                                    },
                                    height: 20,
                                    // fontSize: 12,
                                    textColor: ColorManager.white,
                                    borderRadius: 16,
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 40),
                              child: SizedBox(
                                height: screenHeight - 100,
                                // width: screenHeight,
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  itemCount: userUsernameData.length,
                                  scrollDirection: Axis.vertical,
                                  // physics: NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    return SizedBox(
                                      width: 500,
                                      child: Padding(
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
                                            myUserData = await ref.read(
                                              getUserDataUsingDataIdProvider(
                                                userDataId: currentUserDataId,
                                              ).future,
                                            );
                                            if (myUserData != null) {
                                              userProfile =
                                                  myUserData!.userProfilePic;
                                              userTagline = myUserData!.tagLine;
                                              userName = myUserData!.userName;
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
                                                                _selectUser(
                                                                  selectedUserId,
                                                                  sortedData,
                                                                );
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
                  ),
                ),
              ],
            ),
          ),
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
      userProfile = myUserData!.userProfilePic;
      userTagline = myUserData!.tagLine;
      userName = myUserData!.userName;
      selectedUserName = myUserData!.userName;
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

          if (myUserData != null) {
            userProfile = myUserData!.userProfilePic;
            userTagline = myUserData!.tagLine;
            userName = myUserData!.userName;
            selectedUserName = myUserData!.userName;
          }
        }
      }
    } catch (e) {
      print("Error selecting user: ${e.toString()}");
    }
    setState(() {});
  }
}
