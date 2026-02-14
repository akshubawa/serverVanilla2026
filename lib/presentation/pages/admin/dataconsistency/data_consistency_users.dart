import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/domain/providers/user/users/firebase_users.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/delete_user_dialog.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/delete_username_dialog.dart';

class DataConsistencyUsersPage extends ConsumerStatefulWidget {
  const DataConsistencyUsersPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _DataConsistencyUsersPageState();
}

class _DataConsistencyUsersPageState
    extends ConsumerState<DataConsistencyUsersPage> {
  List<Map<String, dynamic>> userEmails = [];
  List<Map<String, dynamic>> filteredUsers = [];

  List<Map<String, dynamic>> userDataDetails = [];
  List<String> userNames = [];

  List<String> userNamesChat = [];
  List<String> userDataIdChat = [];
  List<Map<String, dynamic>> userChatDetails = [];

  List<Map<String, dynamic>> userDataInUser = [];
  List<Map<String, dynamic>> userDataSelected = [];

  String? selectedEmail = "Not selected";
  String? selectedUserId = "Not selected";
  String? selectedUserId2 = "Not selected";

  String? selectedUserDataUserName = "Not selected";
  String? selectedChatUserName = "Not selected";
  String? selectedChatUserDataId = "Not selected";
  String? selectedChatUserPage = "Not selected";
  bool isLoading1 = false;
  bool isLoading2 = false;
  bool isLoading3 = false;
  bool inconsistenctUserDataCheck = false;
  bool inconsistenctUserDataCheck2 = false;
  bool userInconsistenctCheck = false;
  bool chatInconsistenctCheck = false;
  bool isAdmin = false;
  List<String> userIds = [];

  List<String> userChatDataIds = [];

  bool isSent = true;

  String selectedSession = "";
  int selectedSentIndex = -1;
  int selectedReceivedIndex = -1;

  String myUserDataId = "";

  List<Map<String, String>> usersDataList = [];

  UserData? myUserData;

  UserData? otherUserData;

  List<String> userChatsNames = [];

  List<Map<String, dynamic>> userChatPages = [];

  List<String> userPageNames = [];

  String? selectedPage = "Not selected";
  String? selectedUserDataName = "Not selected";
  String selectedPageId = "";

  List<Map<String, dynamic>> sessionsWithChatsReceived = [];

  List<Map<String, dynamic>> sessionsWithChatsSent = [];

  List<Map<String, dynamic>> userChatSession = [];

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_scrollListener);
    _scrollController2.addListener(_scrollListener2);
    _scrollController3.addListener(_scrollListener3);
    checkAdmin();

    if (!isAdmin) {
      _fetchUserData();
      _fetchChatData();
    }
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

  Future<void> _fetchUserData() async {
    try {
      CollectionReference userDataCollection = FirebaseFirestore.instance
          .collection('userData');
      QuerySnapshot querySnapshot = await userDataCollection.get();

      setState(() {
        userDataDetails = querySnapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return {
            'userId': data['userId'],
            'userName': data['userName'],
            'userDataId': data['userDataId'],
          };
        }).toList();

        userNames = userDataDetails
            .map((user) => user['userName'] as String)
            .toList()
            .toSet()
            .toList();
      });
    } catch (e) {
      print('Error fetching user data: $e');
    }
  }

  Future<void> _fetchChatData() async {
    try {
      CollectionReference userDataCollection = FirebaseFirestore.instance
          .collection('userChats');
      QuerySnapshot querySnapshot = await userDataCollection.get();

      setState(() {
        userChatDetails = querySnapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          final userDataId = data['userDataId'] ?? '';
          final userName = data['userName'] ?? '';

          return {'userDataId': userDataId, 'userName': userName};
        }).toList();

        userNamesChat = userChatDetails
            .map((user) => user['userName'] as String)
            .where((name) => name.isNotEmpty)
            .toList()
            .toSet()
            .toList();

        userDataIdChat = userChatDetails
            .map((user) => user['userDataId'] as String)
            .where((id) => id.isNotEmpty)
            .toList();
      });
    } catch (e) {
      print('Error fetching user data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    final allUsers = ref.watch(streamAllUsersProvider);

    if (!isAdmin) {
      return const Scaffold(
        body: Center(child: Text("You don't have access to this page")),
      );
    } else {
      return Scaffold(
        body: SingleChildScrollView(
          child: SizedBox(
            width: screenWidth,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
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
                  ),
                  child: Stack(
                    children: [
                      allUsers.when(
                        data: (data) {
                          userEmails = data.map((user) {
                            final userId = user['userId'];
                            final email = user['email'];
                            return {'userId': userId, 'email': email};
                          }).toList();

                          filteredUsers = selectedEmail != null
                              ? userEmails
                                    .where(
                                      (user) => user['email'] == selectedEmail,
                                    )
                                    .toList()
                              : [];

                          List<String> emails = userEmails
                              .map((user) => user['email'] as String)
                              .toSet()
                              .toList();

                          return Column(
                            children: [
                              const SizedBox(height: 40),
                              const Center(
                                child: Text(
                                  "Users Collection",
                                  style: TextStyle(
                                    fontSize: 24,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 40),
                              DropdownSearch<String>(
                                popupProps: const PopupProps.menu(
                                  showSearchBox: true,
                                  searchFieldProps: TextFieldProps(),
                                  showSelectedItems: true,
                                ),
                                items: emails,
                                dropdownDecoratorProps:
                                    const DropDownDecoratorProps(
                                      dropdownSearchDecoration: InputDecoration(
                                        labelText: "Select Email",
                                        hintText: "Search email",
                                      ),
                                    ),
                                onChanged: (selectedEmail) {
                                  setState(() {
                                    this.selectedEmail = selectedEmail;
                                    selectedUserId = null;
                                    userDataInUser.clear();
                                  });
                                },
                                selectedItem: selectedEmail,
                              ),
                              const SizedBox(height: 20),
                              if (filteredUsers.isNotEmpty)
                                DropdownSearch<String>(
                                  popupProps: const PopupProps.menu(
                                    showSearchBox: true,
                                    searchFieldProps: TextFieldProps(),
                                    showSelectedItems: true,
                                  ),
                                  items: filteredUsers
                                      .map((user) => user['userId'] as String)
                                      .toList(),
                                  dropdownDecoratorProps:
                                      const DropDownDecoratorProps(
                                        dropdownSearchDecoration:
                                            InputDecoration(
                                              labelText: "Select User ID",
                                              hintText: "Search user ID",
                                            ),
                                      ),
                                  onChanged: (selectedUserId) async {
                                    setState(() {
                                      isLoading1 = true;
                                    });

                                    final selectedUser = data.firstWhere(
                                      (user) =>
                                          user['userId'] == selectedUserId,
                                      orElse: () => {},
                                    );

                                    // final selectedUserData =
                                    //     selectedUser['userData']
                                    //         as List<dynamic>;
                                    List<Map<String, dynamic>>
                                    selectedUserData =
                                        await FirebaseUser.fetchUsernames(
                                          selectedUserId!,
                                        );
                                    selectedUserData = selectedUserData
                                        .map((item) => item)
                                        .toList();

                                    userDataInUser = selectedUserData
                                        .map((item) => item)
                                        .toList();

                                    print("This is userData $userDataInUser");

                                    final userId = selectedUser['userId'];

                                    setState(() {
                                      this.selectedUserId = userId;
                                      selectedUserId = selectedUserId;
                                      isLoading1 = false;
                                    });
                                  },
                                  selectedItem: selectedUserId,
                                ),
                              const SizedBox(height: 20),
                              const SizedBox(height: 50),
                              if (userDataInUser.isNotEmpty)
                                InkWell(
                                  onTap: () {
                                    if (selectedUserId == "Not selected") {
                                      CustomToast.failureToast(
                                        context,
                                        "Select user!",
                                        "user is not selected",
                                      );
                                    } else {
                                      showDialog(
                                        context: context,
                                        builder: (context) => DeleteUserDialog(
                                          selectedUser: selectedEmail!,
                                          userId: selectedUserId!,
                                          userDataNames: userDataInUser,
                                          onDelete: () {
                                            selectedEmail = "Not selected";
                                            selectedUserId = "Not selected";
                                            userDataInUser.clear();
                                            setState(() {});
                                          },
                                        ),
                                      );
                                      setState(() {});
                                    }
                                  },
                                  child: const SizedBox(
                                    width: 400,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Text(
                                          "Delete User",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(color: Colors.red),
                                        ),
                                        Icon(
                                          IconlyLight.delete,
                                          color: Colors.red,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              if (userDataInUser.isNotEmpty)
                                SizedBox(
                                  height: screenHeight - 386,
                                  child: SingleChildScrollView(
                                    controller: _scrollController,
                                    child: ListView.builder(
                                      itemCount: userDataInUser.length,
                                      shrinkWrap: true,
                                      itemBuilder: (context, index) {
                                        final userMap = userDataInUser[index];
                                        final userId = userMap.keys.first;
                                        final userName = userMap[userId];

                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 8.0,
                                          ),
                                          child: InkWell(
                                            onTap: () async {},
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: selectedUserId == userId
                                                    ? Colors.black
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
                                                      "UserName: $userName\nUserDataId: $userId",
                                                      style: TextStyle(
                                                        color:
                                                            selectedUserId ==
                                                                userId
                                                            ? Colors.black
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
                              if (selectedEmail == "Not selected" ||
                                  selectedUserId == null)
                                SizedBox(
                                  height: 60,
                                  child: inconsistenctUserDataCheck
                                      ? const Icon(Icons.cancel)
                                      : const Center(
                                          child: Text(
                                            textAlign: TextAlign.center,
                                            "Select an email and userId to proceed",
                                          ),
                                        ),
                                ),
                              if (isLoading1) const CircularProgressIndicator(),
                              if (!isLoading1 &&
                                  userDataInUser.isEmpty &&
                                  selectedEmail != "Not selected" &&
                                  selectedUserId != null)
                                SizedBox(
                                  height: 60,
                                  child: inconsistenctUserDataCheck
                                      ? const Icon(Icons.cancel)
                                      : Center(
                                          child: Text(
                                            textAlign: TextAlign.center,
                                            "There is no userData for the selected \nEmail : $selectedEmail \nUserId : $selectedUserId",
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
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (_showUpArrow)
                                IconButton(
                                  icon: const Icon(IconlyLight.arrowUpCircle),
                                  onPressed: () {
                                    _scrollUp();
                                  },
                                  tooltip: 'Arrow Up',
                                ),
                              if (_showDownArrow)
                                IconButton(
                                  icon: const Icon(IconlyLight.arrowDownCircle),
                                  onPressed: _scrollDown,
                                  tooltip: 'Arrow Down',
                                ),
                              const SizedBox(height: 10),
                              IconButton(
                                icon: const Icon(Icons.refresh),
                                onPressed: () {
                                  setState(() {
                                    selectedEmail = "Not selected";
                                    selectedUserId = "Not selected";
                                    userDataInUser.clear();
                                  });
                                },
                                tooltip: 'Refresh',
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(width: 80, color: ColorManager.white),
                Container(
                  height: screenHeight,
                  width: 400,
                  decoration: const BoxDecoration(shape: BoxShape.rectangle),
                  child: Stack(
                    children: [
                      Column(
                        children: [
                          const SizedBox(height: 40),
                          const Center(
                            child: Text(
                              "UserData Collection",
                              style: TextStyle(
                                fontSize: 24,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          const SizedBox(height: 40),
                          DropdownSearch<String>(
                            popupProps: const PopupProps.menu(
                              showSearchBox: true,
                              searchFieldProps: TextFieldProps(),
                              showSelectedItems: true,
                            ),
                            items: userNames,
                            dropdownDecoratorProps:
                                const DropDownDecoratorProps(
                                  dropdownSearchDecoration: InputDecoration(
                                    labelText: "Select a Username",
                                    hintText: "Search user",
                                  ),
                                ),
                            onChanged: (selectedName) async {
                              setState(() {
                                selectedUserId2 = "Not selected";
                                userIds.clear();
                                selectedUserDataUserName = selectedName;

                                final something = userDataDetails
                                    .where(
                                      (user) =>
                                          user['userName'] == selectedName,
                                    )
                                    .toList();

                                userIds = something
                                    .map((user) => user['userId'] as String)
                                    .toList()
                                    .toSet()
                                    .toList();

                                setState(() {});
                              });
                            },
                            selectedItem: selectedUserDataUserName,
                          ),
                          const SizedBox(height: 20),
                          DropdownSearch<String>(
                            popupProps: const PopupProps.menu(
                              showSearchBox: true,
                              searchFieldProps: TextFieldProps(),
                              showSelectedItems: true,
                            ),
                            items: userIds,
                            dropdownDecoratorProps:
                                const DropDownDecoratorProps(
                                  dropdownSearchDecoration: InputDecoration(
                                    labelText: "Select a User ID",
                                    hintText: "Search user ID",
                                  ),
                                ),
                            onChanged: (selectedId) {
                              userDataSelected = userDataDetails
                                  .where(
                                    (user) =>
                                        user['userName'] ==
                                            selectedUserDataUserName &&
                                        user['userId'] == selectedId,
                                  )
                                  .toList();

                              setState(() {
                                selectedUserId2 = selectedId;
                              });
                            },
                            selectedItem: selectedUserId2,
                          ),
                          const SizedBox(height: 80),
                          const SizedBox(height: 40),
                          if (selectedUserDataUserName == "Not selected" ||
                              selectedUserId2 == "Not selected")
                            const Center(
                              child: Text(
                                "Select an Username and userId to proceed",
                              ),
                            ),
                          if (selectedUserDataUserName != "Not selected" &&
                              selectedUserId2 != "Not selected")
                            SizedBox(
                              height: screenHeight - 386 - 122,
                              child: SingleChildScrollView(
                                controller: _scrollController2,
                                child: ListView.builder(
                                  itemCount: userDataSelected.length,
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) {
                                    final userMap = userDataSelected[index];
                                    final userId = userMap['userId'];
                                    final userDataId = userMap['userDataId'];
                                    final userName = userMap['userName'];

                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8.0,
                                      ),
                                      child: InkWell(
                                        onTap: () async {},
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
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  "UserName: $userName\nUserDataId: $userDataId \nUserId : $userId",
                                                  style: TextStyle(
                                                    color:
                                                        selectedUserId == userId
                                                        ? Colors.black
                                                        : Colors.black,
                                                  ),
                                                ),
                                                InkWell(
                                                  onTap: () {
                                                    showDialog(
                                                      context: context,
                                                      builder: (context) =>
                                                          DeleteUserNameDialog(
                                                            selectedUser:
                                                                userName,
                                                            userDataId:
                                                                userDataId,
                                                            userUserData:
                                                                const [],
                                                            userId: userId,
                                                            onDelete: () async {
                                                              selectedUserDataUserName =
                                                                  "Not selected";
                                                              selectedUserId2 =
                                                                  "Not selected";
                                                              userIds.clear();
                                                              setState(() {});
                                                            },
                                                          ),
                                                    );
                                                  },
                                                  child: const Icon(
                                                    IconlyLight.delete,
                                                    color: Colors.red,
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
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (_showUpArrow2)
                                IconButton(
                                  icon: const Icon(IconlyLight.arrowUpCircle),
                                  onPressed: _scrollUp2,
                                  tooltip: 'Arrow Up',
                                ),
                              if (_showDownArrow2)
                                IconButton(
                                  icon: const Icon(IconlyLight.arrowDownCircle),
                                  onPressed: _scrollDown2,
                                  tooltip: 'Arrow Down',
                                ),
                              const SizedBox(height: 10),
                              IconButton(
                                icon: const Icon(Icons.refresh),
                                onPressed: () {
                                  setState(() {
                                    selectedUserDataUserName = "Not selected";
                                    selectedUserId2 = "Not selected";
                                    userIds.clear();
                                  });
                                },
                                tooltip: 'Refresh',
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(width: 80, color: ColorManager.white),
              ],
            ),
          ),
        ),
      );
    }
  }

  String getTimestamp(DateTime timestamp) {
    final now = DateTime.now();
    if (timestamp.year == now.year &&
        timestamp.month == now.month &&
        timestamp.day == now.day) {
      return DateFormat.jm().format(timestamp);
    } else if (timestamp.year == now.year &&
        timestamp.month == now.month &&
        timestamp.day == now.day - 1) {
      return 'Yesterday';
    } else {
      return DateFormat('dd/MM/yy').format(timestamp);
    }
  }

  final ScrollController _scrollController = ScrollController();
  final ScrollController _scrollController3 = ScrollController();

  bool _showUpArrow = false;
  bool _showDownArrow = true;

  final ScrollController _scrollController2 = ScrollController();
  bool _showUpArrow2 = false;
  bool _showDownArrow2 = true;

  bool _showUpArrow3 = false;
  bool _showDownArrow3 = true;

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

  void _scrollUp2() {
    _scrollController2.animateTo(
      _scrollController2.offset - 100,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void _scrollListener2() {
    setState(() {
      _showUpArrow2 = _scrollController2.offset > 0;

      _showDownArrow2 =
          _scrollController2.offset <
          _scrollController2.position.maxScrollExtent;
    });
  }

  void _scrollDown2() {
    _scrollController2.animateTo(
      _scrollController2.offset + 100,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void _scrollUp3() {
    _scrollController3.animateTo(
      _scrollController3.offset - 100,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void _scrollListener3() {
    setState(() {
      _showUpArrow3 = _scrollController3.offset > 0;

      _showDownArrow3 =
          _scrollController3.offset <
          _scrollController3.position.maxScrollExtent;
    });
  }

  void _scrollDown3() {
    _scrollController3.animateTo(
      _scrollController3.offset + 100,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }
}
