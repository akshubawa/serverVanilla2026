import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:intl/intl.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/domain/providers/user/users/firebase_users.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/add_admin_dialog.dart';
import 'package:toggle_switch/toggle_switch.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/domain/providers/admin/admin_provider/firebase_admin.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/update_username_dialog.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/delete_username_dialog.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/send_mail.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/custom_button.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/delete_user_dialog.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/mail_widget.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/upload_dialog.dart';

class AdminProfile extends ConsumerStatefulWidget {
  const AdminProfile({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AdminProfileState();
}

class _AdminProfileState extends ConsumerState<AdminProfile> {
  final FocusNode _focusNode = FocusNode();
  List<String> userNames = [];
  bool sortByEmailAsc = true;
  bool sortByTimestampAsc = true;

  @override
  void dispose() {
    _focusNode.dispose();
    _searchController.dispose();

    super.dispose();
  }

  final TextEditingController linkNoteController = TextEditingController();
  final TextEditingController linkController = TextEditingController();
  final TextEditingController questionController = TextEditingController();
  String selectedUserName = "Not selected";
  String selectedUserDataName = "Not selected";
  int toggleIndexUser = 5;
  String currentUserId = "gI0dUtuPTfCYbYhN72qN";
  String currentUserDataId = "";
  String currentUserEmail = "";
  bool adminChecked = false;
  bool homeChecked = false;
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

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    final allUsers = ref.watch(streamAllUsersProvider);
    final search = ref.watch(streamSearchProvider);
    final mailUser = ref.watch(
      streamUserMailsProvider(email: currentUserEmail),
    );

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
                      print('Filtering with query: $_searchQuery');
                      print('Before filtering: $sortedData');

                      sortedData = sortedData.where((user) {
                        final email = user['email']?.toLowerCase() ?? '';
                        return email.contains(_searchQuery);
                      }).toList();

                      print('After filtering: $sortedData');
                    }

                    if (currentSort == "email") {
                      if (isSortEmailAsecdend) {
                        sortedData.sort(
                          (a, b) => a['email'].compareTo(b['email']),
                        );
                      } else if (!isSortEmailAsecdend) {
                        sortedData.sort(
                          (a, b) => b['email'].compareTo(a['email']),
                        );
                      }
                    } else {
                      if (isSortTimeAsecdend) {
                        sortedData.sort(
                          (a, b) => a['timeStamp'].compareTo(b['timeStamp']),
                        );
                      } else if (!isSortTimeAsecdend) {
                        sortedData.sort(
                          (a, b) => b['timeStamp'].compareTo(a['timeStamp']),
                        );
                      }
                    }

                    if (_searchQuery.isNotEmpty) {
                      sortedData = sortedData.where((user) {
                        final email = user['email']?.toLowerCase() ?? '';
                        return email.contains(_searchQuery);
                      }).toList();
                    }

                    userNames = sortedData
                        .map((user) => user['email'] as String)
                        .toList();
                    if (selectedUserName == "Not selected") {
                      selectedUserName = userNames.isNotEmpty
                          ? userNames[0]
                          : "";
                      final selectedUser = data.firstWhere(
                        (user) => user['email'] == selectedUserName,
                        orElse: () => {},
                      );

                      final selectedUserData =
                          FirebaseUser.fetchUsernames(selectedUser['userId'])
                              as List<dynamic>;

                      userData = selectedUserData
                          .map((item) => item as Map<String, dynamic>)
                          .toList();

                      userUsernameData = userData
                          .map((userData) => userData.values.first.toString())
                          .toList();

                      final selectedUserId = selectedUser['userId'] ?? '';
                      final selectedEmail = selectedUser['email'] ?? '';

                      currentUserId = selectedUserId;
                      currentUserEmail = selectedEmail;

                      selectedUserDataName = "Not Selected";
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
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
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
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 8.0,
                                  ),
                                  child: InkWell(
                                    onTap: () async {
                                      selectedUserName = userNames[index];
                                      final selectedUser = data.firstWhere(
                                        (user) =>
                                            user['email'] == selectedUserName,
                                        orElse: () => {},
                                      );

                                      final selectedUserData =
                                          FirebaseUser.fetchUsernames(
                                                selectedUser['userId'],
                                              )
                                              as List<dynamic>;

                                      userData = selectedUserData
                                          .map(
                                            (item) =>
                                                item as Map<String, dynamic>,
                                          )
                                          .toList();

                                      userUsernameData = userData
                                          .map(
                                            (userData) => userData.values.first
                                                .toString(),
                                          )
                                          .toList();

                                      final selectedUserId =
                                          selectedUser['userId'] ?? '';
                                      final selectedEmail =
                                          selectedUser['email'] ?? '';

                                      bool isAdmin = await ref.read(
                                        checkAdminUserProvider(
                                          userId: selectedUserId,
                                        ).future,
                                      );

                                      currentUserId = selectedUserId;
                                      currentUserEmail = selectedEmail;
                                      adminChecked = isAdmin;
                                      selectedUserDataName = "Not Selected";

                                      setState(() {});
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color:
                                            selectedUserName == userNames[index]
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
                                          children: [
                                            Text(
                                              userNames[index],
                                              style: TextStyle(
                                                color:
                                                    selectedUserName ==
                                                        userNames[index]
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
              Column(
                children: [
                  const SizedBox(height: 60),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: 600,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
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
                            const Text("Admin", style: TextStyle(fontSize: 14)),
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
                                          userDataId: currentUserDataId,
                                          userName: selectedUserDataName,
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
                            const Text("Home", style: TextStyle(fontSize: 14)),
                          ],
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
                              setState(() {
                                toggleIndexUser = 5;
                              });
                            }
                          },
                          height: 20,
                          fontSize: 12,
                          textColor: ColorManager.white,
                        ),
                      ],
                    ),
                  ),
                  ToggleSwitch(
                    minWidth: 140.0,
                    initialLabelIndex: toggleIndexUser,
                    cornerRadius: 20.0,
                    activeFgColor: Colors.white,
                    inactiveBgColor: Colors.grey.shade400,
                    inactiveFgColor: Colors.white,
                    totalSwitches: 3,
                    labels: const ["Searches", 'Mail', 'Username'],
                    icons: const [
                      IconlyLight.search,
                      IconlyLight.message,
                      IconlyLight.profile,
                    ],
                    activeBgColors: const [
                      [ColorManager.primaryColor],
                      [ColorManager.primaryColor],
                      [ColorManager.primaryColor],
                    ],
                    onToggle: (index) {
                      if (index == 0) {
                        setState(() {
                          toggleIndexUser = 0;
                        });
                      } else if (index == 1) {
                        setState(() {
                          toggleIndexUser = 1;
                        });
                      } else if (index == 2) {
                        setState(() {
                          toggleIndexUser = 2;
                        });
                      }
                    },
                  ),
                  if (toggleIndexUser == 0)
                    search.when(
                      data: (search) {
                        return SizedBox(
                          width: 500,
                          height: screenHeight - 380,
                          child: ListView.builder(
                            itemCount: search.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              final email = search[index]["searchingUser"];
                              final phone = search[index]["searchingUser"];
                              final searchedText =
                                  search[index]["searchedText"];
                              final userId = search[index]["searchedUser"];
                              final Timestamp timeStamp =
                                  search[index]["timeStamp"];
                              DateTime dateTime = timeStamp.toDate();
                              String formattedDate = DateFormat(
                                'dd/MM/yyyy',
                              ).format(dateTime);
                              String formattedTime = DateFormat(
                                'h:mm a',
                              ).format(dateTime);
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 8.0,
                                  horizontal: 24,
                                ),
                                child: Center(
                                  child: SizedBox(
                                    height: 100,
                                    width: 540,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          height: 80,
                                          decoration: BoxDecoration(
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
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceAround,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        const Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                                right: 10,
                                                              ),
                                                          child: Icon(
                                                            Icons.search,
                                                            size: 14,
                                                          ),
                                                        ),
                                                        Text(searchedText),
                                                      ],
                                                    ),
                                                    Row(
                                                      children: [
                                                        const Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                                right: 10,
                                                              ),
                                                          child: Icon(
                                                            IconlyLight
                                                                .calendar,
                                                            size: 14,
                                                          ),
                                                        ),
                                                        Text(
                                                          formattedDate,
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 12,
                                                              ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        const Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                                right: 10,
                                                              ),
                                                          child: Icon(
                                                            IconlyLight.paper,
                                                            size: 14,
                                                          ),
                                                        ),
                                                        Text(userId),
                                                      ],
                                                    ),
                                                    Row(
                                                      children: [
                                                        const Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                                right: 10,
                                                              ),
                                                          child: Icon(
                                                            IconlyLight
                                                                .timeCircle,
                                                            size: 14,
                                                          ),
                                                        ),
                                                        Text(
                                                          formattedTime,
                                                          style:
                                                              const TextStyle(
                                                                fontSize: 12,
                                                              ),
                                                        ),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceAround,
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  children: [
                                                    Row(
                                                      children: [
                                                        const Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                                right: 10,
                                                              ),
                                                          child: Icon(
                                                            IconlyLight.profile,
                                                            size: 14,
                                                          ),
                                                        ),
                                                        Text(email),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        );
                      },
                      error: (error, stackTrace) =>
                          Text('Error: $error $stackTrace'),
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                    ),
                  if (toggleIndexUser == 1)
                    mailUser.when(
                      data: (data) {
                        data.sort((a, b) {
                          if (a.timestamp == null && b.timestamp == null) {
                            return 0;
                          } else {
                            return b.timestamp.compareTo(a.timestamp);
                          }
                        });

                        if (data.isEmpty) {
                          return const Column(
                            children: [
                              Center(child: Text("No email sent yet")),
                            ],
                          );
                        } else {
                          return SizedBox(
                            width: 600,
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 20.0,
                                  ),
                                  child: ListView.builder(
                                    itemCount: data.length,
                                    scrollDirection: Axis.vertical,
                                    controller: ScrollController(
                                      keepScrollOffset: true,
                                    ),
                                    shrinkWrap: true,
                                    itemBuilder: (context, index) {
                                      final subject =
                                          data[index].message["subject"];
                                      final text = data[index].message["text"];
                                      final html = data[index].message["html"];
                                      final DateTime timeStamp =
                                          data[index].timestamp;

                                      String formattedDate = DateFormat(
                                        'dd/MM/yyyy',
                                      ).format(timeStamp);
                                      String formattedTime = DateFormat(
                                        'h:mm a',
                                      ).format(timeStamp);
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(
                                          vertical: 20.0,
                                        ),
                                        child: MailWidget(
                                          subject: subject,
                                          body: html,
                                          timeStamp: timeStamp == null
                                              ? "Loading ..."
                                              : "$formattedTime | $formattedDate",
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          );
                        }
                      },
                      error: (error, stackTrace) {
                        return Text('Error: $error $stackTrace');
                      },
                      loading: () =>
                          const Center(child: CircularProgressIndicator()),
                    ),
                  if (toggleIndexUser == 2) const SizedBox(height: 20),
                  if (toggleIndexUser == 2)
                    SingleChildScrollView(
                      child: SizedBox(
                        width: 400,
                        height: screenHeight - 380,
                        child: ListView.builder(
                          shrinkWrap: true,
                          itemCount: userUsernameData.length,
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 4.0,
                              ),
                              child: Container(
                                width: 300,
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: Colors.black,
                                    width: 0.5,
                                  ),
                                  borderRadius: const BorderRadius.all(
                                    Radius.circular(20),
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Row(
                                    children: [
                                      const Icon(IconlyLight.profile),
                                      const SizedBox(width: 10),
                                      Text(userUsernameData[index]),
                                      const Spacer(flex: 1),
                                      InkWell(
                                        onTap: () async {
                                          String getUserId(String userName) {
                                            for (var user in userData) {
                                              if (user.containsValue(
                                                userName,
                                              )) {
                                                return user.keys.first;
                                              }
                                            }
                                            return "";
                                          }

                                          String userDataId = getUserId(
                                            userUsernameData[index],
                                          );
                                          List<String> typeOfUser = await ref
                                              .read(
                                                getUserTypesFromSettingsProvider
                                                    .future,
                                              );
                                          showDialog(
                                            context: context,
                                            builder: (context) =>
                                                UpdateUserNameDialog(
                                                  selectedUsername:
                                                      userUsernameData[index],
                                                  selectedUserId: currentUserId,
                                                  selectedUserDataId:
                                                      userDataId,
                                                  onUpdateUsername: (newUserName) {
                                                    setState(() {
                                                      userUsernameData[index] =
                                                          newUserName;
                                                    });
                                                  },
                                                  typeOfUser: typeOfUser,
                                                  currentUserType: "",
                                                ),
                                          );
                                        },
                                        child: const Icon(IconlyLight.edit),
                                      ),
                                      const SizedBox(width: 4),
                                      InkWell(
                                        onTap: () {
                                          String getUserId(String userName) {
                                            for (var user in userData) {
                                              if (user.containsValue(
                                                userName,
                                              )) {
                                                return user.keys.first;
                                              }
                                            }
                                            return "";
                                          }

                                          String userDataId = getUserId(
                                            userUsernameData[index],
                                          );

                                          showDialog(
                                            context: context,
                                            builder: (context) =>
                                                DeleteUserNameDialog(
                                                  selectedUser:
                                                      userUsernameData[index],
                                                  userDataId: userDataId,
                                                  userUserData:
                                                      userUsernameData,
                                                  userId: currentUserId,
                                                ),
                                          );
                                        },
                                        child: const Icon(IconlyLight.delete),
                                      ),
                                    ],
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
              const SizedBox(width: 10),
            ],
          ),
        ),
      ),
      floatingActionButton: SpeedDial(
        animatedIcon: AnimatedIcons.menu_close,
        animatedIconTheme: const IconThemeData(size: 22),
        backgroundColor: ColorManager.vanillaPrimary,
        visible: true,
        children: [
          SpeedDialChild(
            child: const Icon(IconlyLight.paper, color: Colors.white),
            backgroundColor: ColorManager.primaryColor,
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
            labelBackgroundColor: ColorManager.primaryColor,
          ),
          SpeedDialChild(
            child: const Icon(IconlyLight.addUser, color: Colors.white),
            backgroundColor: ColorManager.primaryColor,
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
            labelBackgroundColor: ColorManager.primaryColor,
          ),
          SpeedDialChild(
            child: const Icon(IconlyLight.message, color: Colors.white),
            backgroundColor: ColorManager.primaryColor,
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => SendMailDialog(emails: userNames),
              );
              if (currentUserEmail.isNotEmpty) {
              } else {}
            },
            label: 'Send Mail',
            labelStyle: const TextStyle(
              fontWeight: FontWeight.w500,
              color: Colors.white,
              fontSize: 16.0,
            ),
            labelBackgroundColor: ColorManager.primaryColor,
          ),
        ],
      ),
    );
  }
}
