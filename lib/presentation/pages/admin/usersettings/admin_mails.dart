import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:intl/intl.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/providers/admin/admin_provider/firebase_admin.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/domain/providers/user/users/firebase_users.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/send_mail.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/mail_widget.dart';

class AdminMails extends ConsumerStatefulWidget {
  const AdminMails({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AdminMailsState();
}

class _AdminMailsState extends ConsumerState<AdminMails> {
  List<String> userNames = [];

  @override
  void initState() {
    super.initState();
    checkAdmin();
  }

  @override
  void dispose() {
    _searchController.dispose();

    super.dispose();
  }

  String selectedUserEmail = "Not selected";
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
  bool isAdmin = false;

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
        drawer: screenWidth < 600 ? startDrawer(screenHeight, allUsers) : null,
        body: SingleChildScrollView(
          primary: true,
          child: SizedBox(
            width: screenWidth,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                screenWidth > 600
                    ? Container(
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
                                final email =
                                    user['email']?.toLowerCase() ?? '';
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
                                  (a, b) =>
                                      a['timeStamp'].compareTo(b['timeStamp']),
                                );
                              } else if (!isSortTimeAsecdend) {
                                sortedData.sort(
                                  (a, b) =>
                                      b['timeStamp'].compareTo(a['timeStamp']),
                                );
                              }
                            }

                            if (_searchQuery.isNotEmpty) {
                              sortedData = sortedData.where((user) {
                                final email =
                                    user['email']?.toLowerCase() ?? '';
                                return email.contains(_searchQuery);
                              }).toList();
                            }

                            userNames = sortedData
                                .map((user) => user['email'] as String)
                                .toList();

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
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 8.0,
                                          ),
                                          child: InkWell(
                                            onTap: () async {
                                              selectedUserEmail =
                                                  userNames[index];
                                              final selectedUser = data
                                                  .firstWhere(
                                                    (user) =>
                                                        user['email'] ==
                                                        selectedUserEmail,
                                                    orElse: () => {},
                                                  );

                                              final selectedUserId =
                                                  selectedUser['userId'] ?? '';
                                              final selectedEmail =
                                                  selectedUser['email'] ?? '';

                                              currentUserId = selectedUserId;
                                              currentUserEmail = selectedEmail;

                                              selectedUserName =
                                                  userUsernameData.first;
                                              setState(() {});
                                            },
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color:
                                                    selectedUserEmail ==
                                                        userNames[index]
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
                                                  children: [
                                                    Text(
                                                      userNames[index],
                                                      style: TextStyle(
                                                        color:
                                                            selectedUserEmail ==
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
                      )
                    : SizedBox(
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
                      return SizedBox(
                        height: screenHeight,
                        child: const Center(child: Text("No email sent yet")),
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
              child: const Icon(IconlyLight.message, color: Colors.white),
              backgroundColor: ColorManager.vanillaPrimary,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) => SendMailDialog(emails: userNames),
                );
              },
              label: 'Send Mail',
              labelStyle: const TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.white,
                fontSize: 16.0,
              ),
              labelBackgroundColor: ColorManager.vanillaPrimary,
            ),
          ],
        ),
      );
    }
  }

  Container startDrawer(
    double screenHeight,
    AsyncValue<List<Map<String, dynamic>>> allUsers,
  ) {
    return Container(
      height: screenHeight,
      width: 300,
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
              sortedData.sort((a, b) => a['email'].compareTo(b['email']));
            } else if (!isSortEmailAsecdend) {
              sortedData.sort((a, b) => b['email'].compareTo(a['email']));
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
                            isSortEmailAsecdend = !isSortEmailAsecdend;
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
              SingleChildScrollView(
                child: SizedBox(
                  height: screenHeight - 210,
                  child: ListView.builder(
                    itemCount: userNames.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: InkWell(
                          onTap: () async {
                            selectedUserEmail = userNames[index];
                            final selectedUser = data.firstWhere(
                              (user) => user['email'] == selectedUserEmail,
                              orElse: () => {},
                            );

                            final selectedUserId = selectedUser['userId'] ?? '';
                            final selectedEmail = selectedUser['email'] ?? '';

                            currentUserId = selectedUserId;
                            currentUserEmail = selectedEmail;

                            selectedUserName = userUsernameData.first;
                            setState(() {});
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: selectedUserEmail == userNames[index]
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
                                          selectedUserEmail == userNames[index]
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
        error: (error, stackTrace) => Text('Error: $error $stackTrace'),
        loading: () => const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
