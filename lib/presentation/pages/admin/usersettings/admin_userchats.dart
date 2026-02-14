import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/chats/chat_models/message_type_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/domain/providers/chat/chats/chats_provider.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/domain/providers/user/users/firebase_users.dart';

class AdminUserChats extends ConsumerStatefulWidget {
  const AdminUserChats({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AdminUserChatsState();
}

class _AdminUserChatsState extends ConsumerState<AdminUserChats> {
  List<ChatUser> botTyping = <ChatUser>[];
  ChatUser myself = ChatUser(id: "1", firstName: "");
  ChatUser bot = ChatUser(id: "2", firstName: "");
  List<ChatMessage> allMessage = <ChatMessage>[];
  final FocusNode _focusNode = FocusNode();
  List<Map<String, dynamic>> userNames = [];
  bool sortByEmailAsc = true;
  bool sortByTimestampAsc = true;
  UserData? myUserData;
  bool isCopiedLoading = false;

  String selectedUserEmail = "Not selected";
  String selectedUserName = "Not selected";
  String selectedPageUser = "Not selected";

  int toggleIndexUser = 5;
  String currentUserId = "gI0dUtuPTfCYbYhN72qN";
  String currentUserDataId = "";
  String currentUserEmail = "";
  String userProfile = "";
  String userTagline = "";
  String userName = "";

  List<Map<String, dynamic>> userData = [
    {"": "Select a email"},
  ];
  List<String> userUsernameData = ["Select email"];
  List<Map<String, dynamic>> sortedData = [];
  bool isSortEmailAsecdend = true;
  bool isSortTimeAsecdend = false;
  String currentSort = 'timestamp';
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  bool isOpenAi = false;

  bool isSent = true;
  bool isSuperLiked = false;
  bool isLiked = false;
  bool isDisLiked = false;
  int totalUserChats = 0;
  int totalUserLikes = 0;

  String selectedSession = "";
  int selectedSentIndex = -1;
  int selectedReceivedIndex = -1;
  // attach file to chat
  Uint8List? _fileBytes;
  final String _fileName = "";

  // My userDataId
  String myUserDataId = "";

  // switch users in chats (Future feature)
  List<Map<String, String>> usersDataList = [];

  // my userData
  // =UserData(userId: "", userName: "", userProfilePic: "", tagLine: "", persona: "", description: '', backStory: "", pageId: "", homePageId: "", userDataId: "", timeStamp: Timestamp.now());

  // other userData
  UserData? otherUserData;

  // user Chats
  List<String> userChatsNames = [];

  // Pages i have chat with -> consists of [pageId, pageName]
  List<Map<String, dynamic>> userChatPages = [];

  // List of pageNames from userChatPages
  List<String> userPageNames = [];

  // selected pageName from dropdown
  String? selectedPage = "Not selected";
  String? selectedUserDataName = "Not selected";
  String selectedPageId = "";

  // current pages all the session
  List<Map<String, dynamic>> sessionsWithChatsReceived = [];

  List<Map<String, dynamic>> sessionsWithChatsSent = [];

  List<Map<String, dynamic>> userChatSession = [];

  // needed for rating an userChat
  List<Map<String, dynamic>> currentUserChats = [];

  String lastChatUserInput = "";

  String lastChatAppResponse = "";

  String lastChatId = "";

  bool userExsits = true;

  bool isLoading = false;

  String systemPrompt = "";

  bool isBackStory = true;
  bool isAdmin = false;
  TextEditingController dashChatTextController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final bool _showUpArrow = false;
  final bool _showDownArrow = true;

  @override
  void dispose() {
    _focusNode.dispose();
    _searchController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    checkAdmin();
  }

  void _scrollUp() {
    _scrollController.animateTo(
      _scrollController.offset - 100, // Scroll up by 100 pixels
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void _scrollDown() {
    _scrollController.animateTo(
      _scrollController.offset + 100, // Scroll down by 100 pixels
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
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

  // String selectedUserEmail;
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
        drawer: startDrawer(screenHeight, allUsers),
        endDrawer: endDrawer(screenHeight),
        body: screenWidth > 700
            ? SingleChildScrollView(
                primary: true,
                child: SizedBox(
                  // height: screenHeight,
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

                            userNames = sortedData.map((user) {
                              final userId = user['userId'];
                              final email = user['email'];
                              return {'userId': userId, 'email': email};
                            }).toList();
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
                                Column(
                                  children: [
                                    SizedBox(
                                      height: screenHeight - 200,
                                      child: SingleChildScrollView(
                                        child: ListView.builder(
                                          itemCount: userNames.length,
                                          shrinkWrap: true,
                                          itemBuilder: (context, index) {
                                            final userMap = userNames[index];
                                            final userId = userMap['userId'];
                                            final userEmail = userMap['email'];
                                            return Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    vertical: 8.0,
                                                  ),
                                              child: InkWell(
                                                onTap: () async {
                                                  selectedUserEmail =
                                                      userNames[index]["userId"];
                                                  final selectedUser = data
                                                      .firstWhere(
                                                        (user) =>
                                                            user['userId'] ==
                                                            selectedUserEmail,
                                                        orElse: () => {},
                                                      );

                                                  await getUserName(
                                                    userId: selectedUserEmail,
                                                  );

                                                  userUsernameData = userData
                                                      .map(
                                                        (userData) => userData
                                                            .values
                                                            .first
                                                            .toString(),
                                                      )
                                                      .toList();

                                                  final selectedUserId =
                                                      selectedUser['userId'] ??
                                                      '';
                                                  final selectedEmail =
                                                      selectedUser['email'] ??
                                                      '';

                                                  // bool isAdmin = await ref.read(
                                                  //     checkAdminUserProvider(
                                                  //             userId: selectedUserId)
                                                  //         .future);

                                                  currentUserId =
                                                      selectedUserId;
                                                  currentUserEmail =
                                                      selectedEmail;
                                                  // adminChecked = isAdmin;
                                                  selectedUserName =
                                                      userUsernameData.first;
                                                  final selectedUserDataId =
                                                      userData
                                                          .firstWhere(
                                                            (data) =>
                                                                data
                                                                    .values
                                                                    .first
                                                                    .toString() ==
                                                                userUsernameData
                                                                    .first,
                                                          )
                                                          .keys
                                                          .first;

                                                  myUserData = await ref.read(
                                                    getUserDataUsingDataIdProvider(
                                                      userDataId:
                                                          selectedUserDataId,
                                                    ).future,
                                                  );
                                                  try {
                                                    allMessage.clear();
                                                    sessionsWithChatsSent
                                                        .clear();
                                                    sessionsWithChatsReceived
                                                        .clear();

                                                    setState(() {});
                                                    myUserDataId =
                                                        myUserData!.userDataId;

                                                    myself = ChatUser(
                                                      id: "1",
                                                      firstName:
                                                          myUserData!.userName,
                                                      profileImage: myUserData!
                                                          .userProfilePic,
                                                    );
                                                    await fetchPages(
                                                      myUserData!.userDataId,
                                                    );

                                                    selectedPageId =
                                                        userChatPages
                                                            .first["userDataId"];
                                                    selectedPage = userChatPages
                                                        .first["userName"];

                                                    await fetchSessions(
                                                      selectedPageId:
                                                          selectedPageId,
                                                    );

                                                    otherUserData =
                                                        await FirebaseUserData.getUserDataUsingDataId(
                                                          selectedPageId,
                                                        );
                                                    // await ref.read(
                                                    //     getUserNamesDataProvider(
                                                    //             userName:
                                                    //                 selectedPage ??
                                                    //                     "")
                                                    //         .future);

                                                    setState(() {});

                                                    bot = ChatUser(
                                                      id: "2",
                                                      firstName: selectedPage,
                                                      profileImage:
                                                          otherUserData == null
                                                          ? ""
                                                          : otherUserData!
                                                                .userProfilePic,
                                                    );
                                                    print("after bot chat");

                                                    if (isSent) {
                                                      selectedSession =
                                                          sessionsWithChatsSent
                                                              .first["sessionId"];

                                                      print(
                                                        "This is selected Session $selectedSession",
                                                      );

                                                      await addPreviousChats(
                                                        userDataId: myUserData!
                                                            .userDataId,
                                                        otherUserDataId:
                                                            otherUserData!
                                                                .userDataId,
                                                        sessionId:
                                                            selectedSession,
                                                      );
                                                      selectedReceivedIndex =
                                                          -1;
                                                    } else {
                                                      selectedSession =
                                                          sessionsWithChatsReceived
                                                              .first["sessionId"];

                                                      print(
                                                        "This is selected Session received $selectedSession",
                                                      );
                                                      await addPreviousChats(
                                                        userDataId: myUserData!
                                                            .userDataId,
                                                        otherUserDataId:
                                                            otherUserData!
                                                                .userDataId,
                                                        sessionId:
                                                            selectedSession,
                                                      );
                                                      selectedSentIndex = -1;
                                                    }
                                                    print(
                                                      "After previous chat",
                                                    );
                                                  } catch (e) {
                                                    print(
                                                      "This error ${e.toString()}",
                                                    );
                                                  }

                                                  setState(() {});
                                                },
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color:
                                                        currentUserId ==
                                                            userId // Highlight based on userId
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
                                                    padding:
                                                        const EdgeInsets.all(
                                                          8.0,
                                                        ),
                                                    child: Row(
                                                      children: [
                                                        Text(
                                                          "Email: $userEmail\nUserId: $userId",
                                                          style: TextStyle(
                                                            color:
                                                                currentUserId ==
                                                                    userId // Text color based on userId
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
                          const SizedBox(height: 20),
                          const Text("ChatUsers"),
                          const SizedBox(height: 10),
                          SingleChildScrollView(
                            child: SizedBox(
                              height: screenHeight / 2 - 60,
                              width: 240,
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

                                        try {
                                          allMessage.clear();
                                          sessionsWithChatsSent.clear();
                                          sessionsWithChatsReceived.clear();
                                          myUserData = await ref.read(
                                            getUserNamesDataProvider(
                                              userName: selectedUserName ?? "",
                                            ).future,
                                          );

                                          setState(() {});
                                          myUserDataId = myUserData!.userDataId;
                                          myself = ChatUser(
                                            id: "1",
                                            firstName: myUserData!.userName,
                                            profileImage:
                                                myUserData!.userProfilePic,
                                          );
                                          await fetchPages(
                                            myUserData!.userDataId,
                                          );

                                          selectedPageId =
                                              userChatPages.first["userDataId"];
                                          selectedPage =
                                              userChatPages.first["userName"];

                                          print("Before fetch session");
                                          await fetchSessions(
                                            selectedPageId: selectedPageId,
                                          );
                                          print("After fetch session");

                                          otherUserData =
                                              await FirebaseUserData.getUserDataUsingDataId(
                                                selectedPageId,
                                              );
                                          //await ref.read(
                                          //     getUserNamesDataProvider(
                                          //             userName: selectedPage ?? "")
                                          //         .future);

                                          print("After other userData");
                                          setState(() {});

                                          print("Before bot chat");
                                          bot = ChatUser(
                                            id: "2",
                                            firstName: selectedPage,
                                            profileImage: otherUserData == null
                                                ? ""
                                                : otherUserData!.userProfilePic,
                                          );

                                          print(
                                            "Before bot chat 2 session : $selectedSession",
                                          );

                                          if (isSent) {
                                            selectedSentIndex = 0;
                                            selectedReceivedIndex = -1;
                                            selectedSession =
                                                sessionsWithChatsSent
                                                    .first["sessionId"];

                                            await addPreviousChats(
                                              userDataId:
                                                  myUserData!.userDataId,
                                              otherUserDataId:
                                                  otherUserData!.userDataId,
                                              sessionId: selectedSession,
                                            );
                                          } else {
                                            selectedSentIndex = -1;
                                            selectedReceivedIndex = 0;
                                            selectedSession =
                                                sessionsWithChatsReceived
                                                    .first["sessionId"];

                                            await addPreviousChats(
                                              userDataId:
                                                  myUserData!.userDataId,
                                              otherUserDataId:
                                                  otherUserData!.userDataId,
                                              sessionId: selectedSession,
                                            );
                                          }
                                          setState(() {});
                                        } catch (e) {
                                          print("This error ${e.toString()}");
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
                                            // color: Colors.red,
                                          ),
                                          borderRadius: const BorderRadius.all(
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
                                              SizedBox(
                                                width: 189,
                                                child: Text(
                                                  userUsernameData[index],
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: TextStyle(
                                                    color:
                                                        selectedUserName ==
                                                            userUsernameData[index]
                                                        ? Colors.white
                                                        : Colors.black,
                                                  ),
                                                ),
                                              ),
                                              const Spacer(flex: 1),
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
                          const SizedBox(height: 20),
                          const Text("Users"),
                          const SizedBox(height: 10),
                          if (userChatPages.isEmpty)
                            SizedBox(
                              height: screenHeight / 2 - 60,
                              width: 240,
                              child: const Center(child: Text("No users")),
                            ),
                          if (userChatPages.isNotEmpty)
                            SingleChildScrollView(
                              child: SizedBox(
                                height: screenHeight / 2 - 60,
                                width: 240,
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  itemCount: userPageNames.length,
                                  scrollDirection: Axis.vertical,
                                  itemBuilder: (context, index) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 4.0,
                                      ),
                                      child: InkWell(
                                        onTap: () async {
                                          selectedPage = userPageNames[index];
                                          setState(() {});
                                          print("selected page $selectedPage");
                                          final selectedUser = userChatPages
                                              .firstWhere(
                                                (user) =>
                                                    user['userName'] ==
                                                    selectedPage,
                                              );
                                          selectedPageId =
                                              selectedUser["userDataId"];
                                          allMessage.clear();

                                          print("Before session ");
                                          await fetchSessions(
                                            selectedPageId: selectedPageId,
                                          );
                                          print("After session ");

                                          otherUserData =
                                              await FirebaseUserData.getUserDataUsingDataId(
                                                selectedPageId,
                                              );
                                          setState(() {});

                                          // selectedPage = userName;
                                          bot = ChatUser(
                                            id: "2",
                                            firstName: selectedPage,
                                            profileImage:
                                                otherUserData!.userProfilePic,
                                          );

                                          selectedPageId =
                                              otherUserData!.userDataId;
                                          if (isSent) {
                                            selectedSession =
                                                sessionsWithChatsSent
                                                    .first["sessionId"];

                                            selectedSentIndex = 0;
                                            selectedReceivedIndex = -1;

                                            await addPreviousChats(
                                              userDataId:
                                                  myUserData!.userDataId,
                                              otherUserDataId:
                                                  otherUserData!.userDataId,
                                              sessionId: selectedSession,
                                            );
                                          } else {
                                            selectedSession =
                                                sessionsWithChatsReceived
                                                    .first["sessionId"];

                                            selectedSentIndex = -1;
                                            selectedReceivedIndex = 0;

                                            await addPreviousChats(
                                              userDataId:
                                                  myUserData!.userDataId,
                                              otherUserDataId:
                                                  otherUserData!.userDataId,
                                              sessionId: selectedSession,
                                            );
                                          }

                                          setState(() {});
                                        },
                                        child: Container(
                                          width: 300,
                                          decoration: BoxDecoration(
                                            color:
                                                selectedPage ==
                                                    userPageNames[index]
                                                ? ColorManager.vanillaPrimary
                                                : Colors.white,
                                            border: Border.all(
                                              color: Colors.black,
                                              width: 0.5,
                                              // color: Colors.red,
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
                                                      selectedPage ==
                                                          userPageNames[index]
                                                      ? Colors.white
                                                      : Colors.black,
                                                ),
                                                const SizedBox(width: 10),
                                                SizedBox(
                                                  width: 189,
                                                  child: Text(
                                                    userPageNames[index],
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                      color:
                                                          selectedPage ==
                                                              userPageNames[index]
                                                          ? Colors.white
                                                          : Colors.black,
                                                    ),
                                                  ),
                                                ),
                                                const Spacer(flex: 1),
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
                      Column(
                        children: [
                          const SizedBox(height: 20),
                          const Text("Session"),
                          const SizedBox(height: 10),
                          Container(
                            width: 220,
                            height: 40,
                            decoration: BoxDecoration(
                              borderRadius: const BorderRadius.all(
                                Radius.circular(10),
                              ),
                              border: Border.all(color: Colors.white),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                GestureDetector(
                                  onTap: () async {
                                    // try {
                                    isSent = true;

                                    // userChatSession.clear();
                                    // await fetchSessions(selectedPage, isSent);

                                    if (sessionsWithChatsSent.isNotEmpty) {
                                      await addPreviousChats(
                                        userDataId: myUserDataId,
                                        otherUserDataId: selectedPageId,
                                        sessionId: sessionsWithChatsSent
                                            .first["sessionId"],
                                      );
                                      selectedSession = sessionsWithChatsSent
                                          .first["sessionId"];
                                      // selectedSessionTimeStamp = sessionsWithChatsSent
                                      //     .first["timeStamp"] as Timestamp;

                                      Map<String, dynamic> tempSystemPrompt =
                                          await NewFirebaseChats.fetchSessionPrompt(
                                            userDataId: myUserDataId,
                                            // userDataId: selectedPageId,
                                            sessionId: selectedSession,
                                            otherUserDataId: selectedPageId,
                                          );

                                      systemPrompt =
                                          tempSystemPrompt["system_prompt"];
                                      isBackStory =
                                          tempSystemPrompt["isBackStory"];
                                      // selectedPage =
                                      //     userChatPages.first["userName"];
                                    } else {
                                      allMessage.clear();
                                    }
                                    // else {
                                    //   selectedPage = "No user ";
                                    // }
                                    // userChatPages.clear();
                                    selectedSentIndex = 0;
                                    selectedReceivedIndex = -1;
                                    setState(() {});
                                    // } catch (e) {
                                    //   CustomToast.failureToast(
                                    //       context, "No Received chat", "");
                                    // }
                                  },
                                  child: Container(
                                    height: 30,
                                    width: 80,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: isSent
                                            ? ColorManager.vanillaPrimary
                                            : Colors.black.withOpacity(0.2),
                                      ),
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(4),
                                      ),
                                      color: isSent
                                          ? ColorManager.vanillaPrimary
                                          : Colors.transparent,
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Send",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: isSent
                                              ? Colors.white
                                              : ColorManager.vanillaPrimary,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () async {
                                    // try {
                                    isSent = false;

                                    // userChatSession.clear();
                                    // await fetchSessions(selectedPage, isSent);

                                    if (sessionsWithChatsReceived.isNotEmpty) {
                                      await addPreviousChats(
                                        userDataId: myUserDataId,
                                        otherUserDataId: selectedPageId,
                                        sessionId: sessionsWithChatsReceived
                                            .first["sessionId"],
                                      );
                                      selectedSession =
                                          sessionsWithChatsReceived
                                              .first["sessionId"];
                                      // selectedSessionTimeStamp =
                                      //     sessionsWithChatsReceived.first["timeStamp"]
                                      //         as Timestamp;

                                      Map<String, dynamic> tempSystemPrompt =
                                          await NewFirebaseChats.fetchSessionPrompt(
                                            userDataId: myUserDataId,
                                            otherUserDataId: selectedPageId,
                                            sessionId: selectedSession,
                                          );

                                      systemPrompt =
                                          tempSystemPrompt["system_prompt"];
                                      isBackStory =
                                          tempSystemPrompt["isBackStory"];
                                      // selectedPage =
                                      //     userChatPages.first["userName"];
                                    } else {
                                      allMessage.clear();
                                    }
                                    // else {
                                    //   selectedPage = "No users";
                                    // }
                                    selectedSentIndex = -1;
                                    selectedReceivedIndex = 0;
                                    setState(() {});
                                    // } catch (e) {
                                    //   CustomToast.failureToast(
                                    //       context, "No Received chat", "");
                                    // }
                                  },
                                  child: Container(
                                    height: 30,
                                    width: 80,
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: isSent
                                            ? Colors.black.withOpacity(0.2)
                                            : ColorManager.vanillaPrimary,
                                      ),
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(4),
                                      ),
                                      color: isSent
                                          ? Colors.transparent
                                          : ColorManager.vanillaPrimary,
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Received",
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: isSent
                                              ? ColorManager.vanillaPrimary
                                              : Colors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 10),
                          if (isSent)
                            SizedBox(
                              height: screenHeight - 110,
                              width: 280,
                              child: sessionsWithChatsSent.isEmpty
                                  ? const Center(child: Text("No chats"))
                                  : SingleChildScrollView(
                                      child: ListView.builder(
                                        itemCount: sessionsWithChatsSent.length,
                                        scrollDirection: Axis.vertical,
                                        controller: ScrollController(
                                          keepScrollOffset: false,
                                        ),
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) {
                                          final sessionPrompt =
                                              sessionsWithChatsSent[index]["sessionPrompt"];
                                          final sessionId =
                                              sessionsWithChatsSent[index]["sessionId"];
                                          final sessionTime =
                                              (sessionsWithChatsSent[index]["timeStamp"]
                                                      as Timestamp)
                                                  .toDate();
                                          return Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              Padding(
                                                padding: const EdgeInsets.all(
                                                  8.0,
                                                ),
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        const BorderRadius.all(
                                                          Radius.circular(10),
                                                        ),
                                                    border: Border.all(
                                                      color:
                                                          selectedSentIndex ==
                                                              index
                                                          ? ColorManager
                                                                .vanillaPrimary
                                                          : ColorManager
                                                                .vanillaTextColor
                                                                .withOpacity(
                                                                  0.1,
                                                                ),
                                                    ),
                                                    color:
                                                        selectedSentIndex ==
                                                            index
                                                        ? ColorManager
                                                              .vanillaPrimary
                                                        : ColorManager
                                                              .vanillaSecondry,
                                                  ),
                                                  child: ListTile(
                                                    // leading:
                                                    //     //     CircleAvatar(
                                                    //     //   radius: 32,
                                                    //     //   child: Image
                                                    //     //       .network(
                                                    //     //     bot.profileImage ??
                                                    //     //         "",
                                                    //     //     fit: BoxFit
                                                    //     //         .cover,
                                                    //     //   ),
                                                    //     // ),
                                                    //     //     Container(
                                                    //     //   width: 32,
                                                    //     //   height: 32,
                                                    //     //   clipBehavior:
                                                    //     //       Clip.antiAlias,
                                                    //     //   decoration:
                                                    //     //       BoxDecoration(
                                                    //     //     shape: BoxShape
                                                    //     //         .circle,
                                                    //     //     border:
                                                    //     //         Border
                                                    //     //             .all(
                                                    //     //       color: Color(0xffA72E37),
                                                    //     //       width:
                                                    //     //           1.0, // Specify the border width
                                                    //     //     ),
                                                    //     //   ),
                                                    //     //   child: Image
                                                    //     //       .network(
                                                    //     //     bot.profileImage ??
                                                    //     //         "",
                                                    //     //     fit: BoxFit
                                                    //     //         .fitHeight,
                                                    //     //   ),
                                                    //     // ),
                                                    //     Container(
                                                    //   width: 40,
                                                    //   height: 40,
                                                    //   clipBehavior: Clip.antiAlias,
                                                    //   decoration: BoxDecoration(
                                                    //     borderRadius:
                                                    //         BorderRadius.circular(
                                                    //             30), // Half of the width/height to make it circular
                                                    //     border: Border.all(
                                                    //       color: Color(
                                                    //           0xffA72E37), // Specify the border color
                                                    //       width:
                                                    //           2.0, // Specify the border width
                                                    //     ),
                                                    //   ),
                                                    //   child: ClipRRect(
                                                    //     borderRadius:
                                                    //         BorderRadius.circular(
                                                    //             16), // Same as above
                                                    //     child: Image.network(
                                                    //       bot.profileImage ?? "",
                                                    //       fit: BoxFit.cover,
                                                    //     ),
                                                    //   ),
                                                    // ),
                                                    onTap: () async {
                                                      setState(() {
                                                        selectedReceivedIndex =
                                                            -1;
                                                        selectedSentIndex =
                                                            index;
                                                        selectedSession =
                                                            sessionId;
                                                        // selectedSessionTimeStamp =
                                                        //     sessionsWithChatsSent[
                                                        //                 index]
                                                        //             ["timeStamp"]
                                                        //         as Timestamp;
                                                      });

                                                      Map<String, dynamic>
                                                      tempSystemPrompt =
                                                          await NewFirebaseChats.fetchSessionPrompt(
                                                            userDataId:
                                                                myUserDataId,
                                                            otherUserDataId:
                                                                selectedPageId,
                                                            sessionId:
                                                                selectedSession,
                                                          );

                                                      systemPrompt =
                                                          tempSystemPrompt["system_prompt"];
                                                      isBackStory =
                                                          tempSystemPrompt["isBackStory"];

                                                      await addPreviousChats(
                                                        userDataId:
                                                            myUserDataId,
                                                        otherUserDataId:
                                                            selectedPageId,
                                                        sessionId:
                                                            selectedSession,
                                                      );

                                                      setState(() {});
                                                    },
                                                    title: Text(
                                                      sessionPrompt,
                                                      style: GoogleFonts.raleway(
                                                        textStyle: TextStyle(
                                                          fontSize: 12,
                                                          color:
                                                              selectedSentIndex ==
                                                                  index
                                                              ? ColorManager
                                                                    .white
                                                              : Colors.black,
                                                        ),
                                                      ),
                                                    ),
                                                    tileColor:
                                                        selectedSentIndex ==
                                                            index
                                                        ? Colors.white
                                                        : Colors.black,
                                                    trailing: Padding(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            vertical: 4.0,
                                                          ),
                                                      child: Column(
                                                        children: [
                                                          Text(
                                                            getTimestamp(
                                                              sessionTime,
                                                            ),
                                                            style: GoogleFonts.raleway(
                                                              textStyle: TextStyle(
                                                                color:
                                                                    selectedSentIndex ==
                                                                        index
                                                                    ? Colors
                                                                          .white
                                                                    : Colors
                                                                          .black,
                                                              ),
                                                            ),
                                                          ),
                                                          const Icon(
                                                            Icons
                                                                .more_horiz_outlined,
                                                            color: Colors.white,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        },
                                      ),
                                    ),
                            ),
                          if (!isSent)
                            SizedBox(
                              height: screenHeight - 160,
                              width: 280,
                              child: sessionsWithChatsReceived.isEmpty
                                  ? const Center(child: Text("No chats"))
                                  : SingleChildScrollView(
                                      child: ListView.builder(
                                        itemCount:
                                            sessionsWithChatsReceived.length,
                                        scrollDirection: Axis.vertical,
                                        controller: ScrollController(
                                          keepScrollOffset: false,
                                        ),
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) {
                                          final sessionPrompt =
                                              sessionsWithChatsReceived[index]["sessionPrompt"];
                                          final sessionId =
                                              sessionsWithChatsReceived[index]["sessionId"];
                                          final sessionTime =
                                              (sessionsWithChatsReceived[index]["timeStamp"]
                                                      as Timestamp)
                                                  .toDate();
                                          return SizedBox(
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets.all(
                                                    8.0,
                                                  ),
                                                  child: Container(
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          const BorderRadius.all(
                                                            Radius.circular(10),
                                                          ),
                                                      border: Border.all(
                                                        color:
                                                            selectedReceivedIndex ==
                                                                index
                                                            ? ColorManager
                                                                  .vanillaPrimary
                                                            : ColorManager
                                                                  .vanillaTextColor
                                                                  .withOpacity(
                                                                    0.1,
                                                                  ),
                                                      ),
                                                      color:
                                                          selectedReceivedIndex ==
                                                              index
                                                          ? ColorManager
                                                                .vanillaPrimary
                                                          : ColorManager
                                                                .vanillaTextColor
                                                                .withOpacity(
                                                                  0.1,
                                                                ),
                                                    ),
                                                    child: ListTile(
                                                      onTap: () async {
                                                        setState(() {
                                                          selectedReceivedIndex =
                                                              index;
                                                          selectedSentIndex =
                                                              -1;
                                                          selectedSession =
                                                              sessionId;

                                                          // selectedSessionTimeStamp =
                                                          //     sessionsWithChatsReceived[
                                                          //                 index]
                                                          //             ["timeStamp"]
                                                          //         as Timestamp;
                                                        });

                                                        Map<String, dynamic>
                                                        tempSystemPrompt =
                                                            await NewFirebaseChats.fetchSessionPrompt(
                                                              userDataId:
                                                                  myUserDataId,
                                                              otherUserDataId:
                                                                  selectedPageId,
                                                              sessionId:
                                                                  selectedSession,
                                                            );
                                                        systemPrompt =
                                                            tempSystemPrompt["system_prompt"];
                                                        isBackStory =
                                                            tempSystemPrompt["isBackStory"];

                                                        await addPreviousChats(
                                                          userDataId:
                                                              myUserDataId,
                                                          otherUserDataId:
                                                              selectedPageId,
                                                          sessionId:
                                                              selectedSession,
                                                        );

                                                        setState(() {});
                                                      },
                                                      title: Text(
                                                        sessionPrompt,
                                                        style: GoogleFonts.raleway(
                                                          textStyle: TextStyle(
                                                            fontSize: 12,
                                                            color:
                                                                selectedReceivedIndex ==
                                                                    index
                                                                ? Colors.white
                                                                : Colors.black,
                                                          ),
                                                        ),
                                                      ),
                                                      trailing: Padding(
                                                        padding:
                                                            const EdgeInsets.symmetric(
                                                              vertical: 4.0,
                                                            ),
                                                        child: Column(
                                                          children: [
                                                            Text(
                                                              getTimestamp(
                                                                sessionTime,
                                                              ),
                                                              style: GoogleFonts.raleway(
                                                                textStyle: TextStyle(
                                                                  color:
                                                                      selectedReceivedIndex ==
                                                                          index
                                                                      ? Colors
                                                                            .white
                                                                      : Colors
                                                                            .black,
                                                                ),
                                                              ),
                                                            ),
                                                            const Icon(
                                                              Icons
                                                                  .more_horiz_outlined,
                                                              color:
                                                                  // selectedReceivedIndex == index ? Colors.black :
                                                                  Colors.white,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      tileColor:
                                                          selectedReceivedIndex ==
                                                              index
                                                          ? Colors.black
                                                          : Colors.white,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                            ),
                        ],
                      ),
                      Container(
                        width: 400,
                        height: screenHeight - 4,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(40),
                            bottomLeft: Radius.circular(40),
                          ),
                          shape: BoxShape.rectangle,
                          color: ColorManager.vanillaSecondry,
                        ),
                        child: DashChat(
                          typingUsers: botTyping,
                          currentUser: myself,
                          messages: allMessage,
                          inputOptions: InputOptions(
                            textInputAction: TextInputAction.done,
                            inputDecoration: InputDecoration(
                              contentPadding: const EdgeInsets.all(8),
                              constraints: const BoxConstraints(minHeight: 20),
                              fillColor: ColorManager.sourcingLight,
                              filled: true,
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: ColorManager.vanillaPrimary,
                                  width: 1,
                                ),
                              ),
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: ColorManager.vanillaPrimary,
                                  width: 1,
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: ColorManager.vanillaPrimary,
                                  width: 1,
                                ),
                              ),
                              disabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                                borderSide: const BorderSide(
                                  color: ColorManager.vanillaPrimary,
                                  width: 1,
                                ),
                              ),
                            ),
                            inputTextStyle: GoogleFonts.raleway(
                              textStyle: const TextStyle(fontSize: 16),
                            ),
                            sendButtonBuilder: (send) {
                              // _focusKeyBoardNode.requestFocus();
                              return Padding(
                                padding: const EdgeInsets.only(left: 8.0),
                                child: InkWell(
                                  onTap: () => send(),
                                  child: const Icon(
                                    IconlyLight.send,
                                    color: ColorManager.vanillaPrimary,
                                  ),
                                ),
                              );
                            },
                            sendOnEnter: true,
                            alwaysShowSend: true,
                            leading: [
                              Center(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: InkWell(
                                    onTap: () async {},
                                    child: const Icon(
                                      IconlyLight.plus,
                                      color: ColorManager.vanillaPrimary,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                            textController: dashChatTextController,
                            cursorStyle: const CursorStyle(
                              color: ColorManager.vanillaPrimary,
                            ),
                          ),
                          messageListOptions: MessageListOptions(
                            scrollController: _scrollController,
                          ),
                          messageOptions: MessageOptions(
                            messageTextBuilder:
                                (message, previousMessage, nextMessage) {
                                  if (message.user.id == "1") {
                                    return Text(
                                      message.text,
                                      style: GoogleFonts.raleway(
                                        textStyle: const TextStyle(
                                          fontSize: 14,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  } else {
                                    return Text(
                                      message.text,
                                      style: GoogleFonts.raleway(
                                        textStyle: const TextStyle(
                                          fontSize: 14,
                                          color: ColorManager
                                              .vanillaLightTextColor,
                                          fontWeight: FontWeight.w400,
                                        ),
                                      ),
                                    );
                                  }
                                },
                            messageDecorationBuilder:
                                (message, previousMessage, nextMessage) {
                                  if (message.user.id == "1") {
                                    return BoxDecoration(
                                      color: ColorManager.vanillaPrimary
                                          .withOpacity(0.6),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: ColorManager.vanillaPrimary,
                                        width: 1,
                                      ),
                                    );
                                  } else {
                                    return BoxDecoration(
                                      color: ColorManager.sourcingLight
                                          .withOpacity(0.6),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                        color: ColorManager.sourcingLight,
                                        width: 1,
                                      ),
                                    );
                                  }
                                },
                            messageMediaBuilder: (s, a, v) {
                              if (s.medias!.first.type == MediaType.image) {
                                print(
                                  "This is image url ${s.medias!.first.url}",
                                );
                                return Image.network(
                                  s.medias!.first.url,
                                  height: 200,
                                  width: 200,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Image.network(
                                      "https://firebasestorage.googleapis.com/v0/b/servervanilla2026.appspot.com/o/default%2FerrorImage.png?alt=media&token=0195f441-9e65-428c-a0d5-0a43ba714d43",
                                    );
                                  },
                                );
                              } else {
                                return Image.network(
                                  s.medias!.first.url,
                                  height: 200,
                                  width: 200,
                                );
                              }
                            },
                            showOtherUsersAvatar: true,

                            avatarBuilder:
                                (p0, onPressAvatar, onLongPressAvatar) {
                                  return Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0,
                                    ),
                                    child: Container(
                                      height: 24,
                                      width: 24,
                                      padding: const EdgeInsets.all(
                                        2.0,
                                      ), // Space between the image and the border
                                      decoration: BoxDecoration(
                                        color: Colors.white, // Border color
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: ColorManager
                                              .vanillaPrimary, // Border color
                                          width: 1.0, // Border width
                                        ),
                                      ),
                                      child: CircleAvatar(
                                        backgroundImage: NetworkImage(
                                          p0.profileImage ?? "",
                                        ),
                                      ),
                                    ),
                                  );
                                },
                            top: (message, previousMessage, nextMessage) {
                              if (message.user.id == "1") {
                                return Text(
                                  myself.firstName ?? "",
                                  style: const TextStyle(
                                    color: ColorManager.vanillaLightTextColor,
                                    fontSize: 10,
                                  ),
                                );
                              } else {
                                return Container();
                              }
                            },
                            showCurrentUserAvatar: true,
                            showOtherUsersName: true,
                            showTime: true,
                            messageTimeBuilder: (message, isOwnMessage) {
                              return Text(
                                "${message.createdAt.hour.toString()}: ${message.createdAt.minute.toString()}",
                              );
                            },
                            userNameBuilder: (user) {
                              return Text(
                                user.firstName ?? "",
                                style: GoogleFonts.raleway(
                                  textStyle: const TextStyle(
                                    color: ColorManager.vanillaLightTextColor,
                                    fontSize: 10,
                                  ),
                                ),
                              );
                            },

                            maxWidth: 320,

                            // currentUserTextColor:
                            //     ColorManager.vanillaTextColor,
                            // currentUserContainerColor: Color(0xffFF928E),
                            // containerColor: Color(0xffFF928E),
                          ),
                          onSend: (ChatMessage message) async {
                            setState(() {});
                          },

                          // }
                          // },
                        ),
                      ),
                    ],
                  ),
                ),
              )
            : SingleChildScrollView(
                primary: true,
                child: SizedBox(
                  // height: screenHeight,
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
                                      top: 40.0,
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
                      Column(
                        children: [
                          SizedBox(height: 40),
                          const Text("UserData"),
                          SizedBox(height: 10),
                          _buildDropdown(
                            label: "UserData",
                            items: userUsernameData,
                            selectedItem: selectedUserName,
                            onChanged: (selected) async {
                              selectedUserName = selected!;
                              try {
                                allMessage.clear();
                                sessionsWithChatsSent.clear();
                                sessionsWithChatsReceived.clear();

                                myUserData =
                                    await FirebaseUserData.getUserNameData(
                                      selectedUserName,
                                    );

                                // await FirebaseExternalUserData
                                //     .getUserDataUsingDataId(
                                //         userChatPages.first["userDataId"]);

                                setState(() {});
                                myUserDataId = myUserData!.userDataId;
                                myself = ChatUser(
                                  id: "1",
                                  firstName: myUserData!.userName,
                                  profileImage: myUserData!.userProfilePic,
                                );
                                await fetchPages(myUserData!.userDataId);

                                selectedPageId =
                                    userChatPages.first["userDataId"];
                                selectedPage = userChatPages.first["userName"];

                                print("Before fetch session");
                                await fetchSessions(
                                  selectedPageId: selectedPageId,
                                );
                                print("After fetch session");

                                otherUserData =
                                    await FirebaseUserData.getUserDataUsingDataId(
                                      selectedPageId,
                                    );
                                //await ref.read(
                                //     getUserNamesDataProvider(
                                //             userName: selectedPage ?? "")
                                //         .future);

                                print("After other userData");
                                setState(() {});

                                print("Before bot chat");
                                bot = ChatUser(
                                  id: "2",
                                  firstName: selectedPage,
                                  profileImage: otherUserData == null
                                      ? ""
                                      : otherUserData!.userProfilePic,
                                );
                                print("after bot chat");

                                if (isSent) {
                                  selectedSession =
                                      sessionsWithChatsSent.first["sessionId"];

                                  selectedSentIndex = 0;

                                  selectedReceivedIndex = -1;
                                } else {
                                  selectedSession = sessionsWithChatsReceived
                                      .first["sessionId"];

                                  selectedSentIndex = -1;

                                  selectedReceivedIndex = 0;
                                }

                                setState(() {});

                                print("Before previous chat");

                                await addPreviousChats(
                                  userDataId: myUserData!.userDataId,
                                  otherUserDataId: otherUserData!.userDataId,
                                  sessionId: selectedSession,
                                );
                                print("After previous chat");
                              } catch (e) {
                                print("This error ${e.toString()}");
                              }
                            },
                          ),
                          const SizedBox(height: 20),
                          const Text("Users"),
                          const SizedBox(height: 10),
                          _buildDropdown(
                            label: "users",
                            items: userPageNames,
                            selectedItem: selectedPage!,
                            onChanged: (selected) async {
                              selectedPage = selected!;
                              setState(() {});
                              print("selected page $selectedPage");
                              final selectedUser = userChatPages.firstWhere(
                                (user) => user['userName'] == selectedPage,
                              );
                              selectedPageId = selectedUser["userDataId"];
                              allMessage.clear();

                              print("Before session ");
                              await fetchSessions(
                                selectedPageId: selectedPageId,
                              );
                              print("After session ");

                              otherUserData =
                                  await FirebaseUserData.getUserDataUsingDataId(
                                    selectedPageId,
                                  );
                              setState(() {});

                              // selectedPage = userName;
                              bot = ChatUser(
                                id: "2",
                                firstName: selectedPage,
                                profileImage: otherUserData!.userProfilePic,
                              );

                              selectedPageId = otherUserData!.userDataId;
                              if (isSent) {
                                selectedSession =
                                    sessionsWithChatsSent.first["sessionId"];

                                selectedSentIndex = 0;
                                selectedReceivedIndex = -1;
                              } else {
                                selectedSession = sessionsWithChatsReceived
                                    .first["sessionId"];

                                selectedSentIndex = -1;
                                selectedReceivedIndex = 0;
                              }

                              await addPreviousChats(
                                userDataId: myUserData!.userDataId,
                                otherUserDataId: otherUserData!.userDataId,
                                sessionId: selectedSession,
                              );
                              setState(() {});
                            },
                          ),
                          SingleChildScrollView(
                            child: SizedBox(
                              height: screenHeight,
                              width: screenWidth - 80,
                              child: Column(
                                children: [
                                  const SizedBox(height: 20),
                                  const Text("Session"),
                                  const SizedBox(height: 10),
                                  Container(
                                    width: 220,
                                    height: 40,
                                    decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.all(
                                        Radius.circular(10),
                                      ),
                                      border: Border.all(color: Colors.white),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        GestureDetector(
                                          onTap: () async {
                                            // try {
                                            isSent = true;

                                            // userChatSession.clear();
                                            // await fetchSessions(selectedPage, isSent);

                                            if (sessionsWithChatsSent
                                                .isNotEmpty) {
                                              await addPreviousChats(
                                                userDataId: myUserDataId,
                                                otherUserDataId: selectedPageId,
                                                sessionId: sessionsWithChatsSent
                                                    .first["sessionId"],
                                              );
                                              selectedSession =
                                                  sessionsWithChatsSent
                                                      .first["sessionId"];
                                              // selectedSessionTimeStamp = sessionsWithChatsSent
                                              //     .first["timeStamp"] as Timestamp;

                                              Map<String, dynamic>
                                              tempSystemPrompt =
                                                  await NewFirebaseChats.fetchSessionPrompt(
                                                    userDataId: myUserDataId,
                                                    // userDataId: selectedPageId,
                                                    sessionId: selectedSession,
                                                    otherUserDataId:
                                                        selectedPageId,
                                                  );

                                              systemPrompt =
                                                  tempSystemPrompt["system_prompt"];
                                              isBackStory =
                                                  tempSystemPrompt["isBackStory"];
                                              // selectedPage =
                                              //     userChatPages.first["userName"];
                                            } else {
                                              allMessage.clear();
                                            }
                                            // else {
                                            //   selectedPage = "No user ";
                                            // }
                                            // userChatPages.clear();
                                            selectedSentIndex = 0;
                                            selectedReceivedIndex = -1;
                                            setState(() {});
                                            // } catch (e) {
                                            //   CustomToast.failureToast(
                                            //       context, "No Received chat", "");
                                            // }
                                          },
                                          child: Container(
                                            height: 30,
                                            width: 80,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: isSent
                                                    ? ColorManager
                                                          .vanillaPrimary
                                                    : Colors.black.withOpacity(
                                                        0.2,
                                                      ),
                                              ),
                                              borderRadius:
                                                  const BorderRadius.all(
                                                    Radius.circular(4),
                                                  ),
                                              color: isSent
                                                  ? ColorManager.vanillaPrimary
                                                  : Colors.transparent,
                                            ),
                                            child: Center(
                                              child: Text(
                                                "Send",
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: isSent
                                                      ? Colors.white
                                                      : ColorManager
                                                            .vanillaPrimary,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () async {
                                            // try {
                                            isSent = false;

                                            // userChatSession.clear();
                                            // await fetchSessions(selectedPage, isSent);

                                            if (sessionsWithChatsReceived
                                                .isNotEmpty) {
                                              await addPreviousChats(
                                                userDataId: myUserDataId,
                                                otherUserDataId: selectedPageId,
                                                sessionId:
                                                    sessionsWithChatsReceived
                                                        .first["sessionId"],
                                              );
                                              selectedSession =
                                                  sessionsWithChatsReceived
                                                      .first["sessionId"];
                                              // selectedSessionTimeStamp =
                                              //     sessionsWithChatsReceived.first["timeStamp"]
                                              //         as Timestamp;

                                              Map<String, dynamic>
                                              tempSystemPrompt =
                                                  await NewFirebaseChats.fetchSessionPrompt(
                                                    userDataId: myUserDataId,
                                                    otherUserDataId:
                                                        selectedPageId,
                                                    sessionId: selectedSession,
                                                  );

                                              systemPrompt =
                                                  tempSystemPrompt["system_prompt"];
                                              isBackStory =
                                                  tempSystemPrompt["isBackStory"];
                                              // selectedPage =
                                              //     userChatPages.first["userName"];
                                            } else {
                                              allMessage.clear();
                                            }
                                            // else {
                                            //   selectedPage = "No users";
                                            // }
                                            selectedSentIndex = -1;
                                            selectedReceivedIndex = 0;
                                            setState(() {});
                                            // } catch (e) {
                                            //   CustomToast.failureToast(
                                            //       context, "No Received chat", "");
                                            // }
                                          },
                                          child: Container(
                                            height: 30,
                                            width: 80,
                                            decoration: BoxDecoration(
                                              border: Border.all(
                                                color: isSent
                                                    ? Colors.black.withOpacity(
                                                        0.2,
                                                      )
                                                    : ColorManager
                                                          .vanillaPrimary,
                                              ),
                                              borderRadius:
                                                  const BorderRadius.all(
                                                    Radius.circular(4),
                                                  ),
                                              color: isSent
                                                  ? Colors.transparent
                                                  : ColorManager.vanillaPrimary,
                                            ),
                                            child: Center(
                                              child: Text(
                                                "Received",
                                                style: TextStyle(
                                                  fontSize: 12,
                                                  color: isSent
                                                      ? ColorManager
                                                            .vanillaPrimary
                                                      : Colors.white,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 10),
                                  if (isSent)
                                    SizedBox(
                                      height: screenHeight - 110,
                                      width: 280,
                                      child: sessionsWithChatsSent.isEmpty
                                          ? const Center(
                                              child: Text("No chats"),
                                            )
                                          : SingleChildScrollView(
                                              child: ListView.builder(
                                                itemCount: sessionsWithChatsSent
                                                    .length,
                                                scrollDirection: Axis.vertical,
                                                controller: ScrollController(
                                                  keepScrollOffset: false,
                                                ),
                                                shrinkWrap: true,
                                                itemBuilder: (context, index) {
                                                  final sessionPrompt =
                                                      sessionsWithChatsSent[index]["sessionPrompt"];
                                                  final sessionId =
                                                      sessionsWithChatsSent[index]["sessionId"];
                                                  final sessionTime =
                                                      (sessionsWithChatsSent[index]["timeStamp"]
                                                              as Timestamp)
                                                          .toDate();
                                                  return Column(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    children: [
                                                      Padding(
                                                        padding:
                                                            const EdgeInsets.all(
                                                              8.0,
                                                            ),
                                                        child: Container(
                                                          decoration: BoxDecoration(
                                                            borderRadius:
                                                                const BorderRadius.all(
                                                                  Radius.circular(
                                                                    10,
                                                                  ),
                                                                ),
                                                            border: Border.all(
                                                              color:
                                                                  selectedSentIndex ==
                                                                      index
                                                                  ? ColorManager
                                                                        .vanillaPrimary
                                                                  : ColorManager
                                                                        .vanillaTextColor
                                                                        .withOpacity(
                                                                          0.1,
                                                                        ),
                                                            ),
                                                            color:
                                                                selectedSentIndex ==
                                                                    index
                                                                ? ColorManager
                                                                      .vanillaPrimary
                                                                : ColorManager
                                                                      .vanillaSecondry,
                                                          ),
                                                          child: ListTile(
                                                            onTap: () async {
                                                              setState(() {
                                                                selectedReceivedIndex =
                                                                    -1;
                                                                selectedSentIndex =
                                                                    index;
                                                                selectedSession =
                                                                    sessionId;
                                                                // selectedSessionTimeStamp =
                                                                //     sessionsWithChatsSent[
                                                                //                 index]
                                                                //             ["timeStamp"]
                                                                //         as Timestamp;
                                                              });

                                                              Map<
                                                                String,
                                                                dynamic
                                                              >
                                                              tempSystemPrompt = await NewFirebaseChats.fetchSessionPrompt(
                                                                userDataId:
                                                                    myUserDataId,
                                                                otherUserDataId:
                                                                    selectedPageId,
                                                                sessionId:
                                                                    selectedSession,
                                                              );

                                                              systemPrompt =
                                                                  tempSystemPrompt["system_prompt"];
                                                              isBackStory =
                                                                  tempSystemPrompt["isBackStory"];

                                                              await addPreviousChats(
                                                                userDataId:
                                                                    myUserDataId,
                                                                otherUserDataId:
                                                                    selectedPageId,
                                                                sessionId:
                                                                    selectedSession,
                                                              );

                                                              setState(() {});
                                                            },
                                                            title: Text(
                                                              sessionPrompt,
                                                              style: GoogleFonts.raleway(
                                                                textStyle: TextStyle(
                                                                  fontSize: 12,
                                                                  color:
                                                                      selectedSentIndex ==
                                                                          index
                                                                      ? ColorManager
                                                                            .white
                                                                      : Colors
                                                                            .black,
                                                                ),
                                                              ),
                                                            ),
                                                            tileColor:
                                                                selectedSentIndex ==
                                                                    index
                                                                ? Colors.white
                                                                : Colors.black,
                                                            trailing: Padding(
                                                              padding:
                                                                  const EdgeInsets.symmetric(
                                                                    vertical:
                                                                        4.0,
                                                                  ),
                                                              child: Column(
                                                                children: [
                                                                  Text(
                                                                    getTimestamp(
                                                                      sessionTime,
                                                                    ),
                                                                    style: GoogleFonts.raleway(
                                                                      textStyle: TextStyle(
                                                                        color:
                                                                            selectedSentIndex ==
                                                                                index
                                                                            ? Colors.white
                                                                            : Colors.black,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                  const Icon(
                                                                    Icons
                                                                        .more_horiz_outlined,
                                                                    color: Colors
                                                                        .white,
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  );
                                                },
                                              ),
                                            ),
                                    ),
                                  if (!isSent)
                                    SizedBox(
                                      height: screenHeight - 160,
                                      width: 280,
                                      child: sessionsWithChatsReceived.isEmpty
                                          ? const Center(
                                              child: Text("No chats"),
                                            )
                                          : SingleChildScrollView(
                                              child: ListView.builder(
                                                itemCount:
                                                    sessionsWithChatsReceived
                                                        .length,
                                                scrollDirection: Axis.vertical,
                                                controller: ScrollController(
                                                  keepScrollOffset: false,
                                                ),
                                                shrinkWrap: true,
                                                itemBuilder: (context, index) {
                                                  final sessionPrompt =
                                                      sessionsWithChatsReceived[index]["sessionPrompt"];
                                                  final sessionId =
                                                      sessionsWithChatsReceived[index]["sessionId"];
                                                  final sessionTime =
                                                      (sessionsWithChatsReceived[index]["timeStamp"]
                                                              as Timestamp)
                                                          .toDate();
                                                  return SizedBox(
                                                    child: Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        Padding(
                                                          padding:
                                                              const EdgeInsets.all(
                                                                8.0,
                                                              ),
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                              borderRadius:
                                                                  const BorderRadius.all(
                                                                    Radius.circular(
                                                                      10,
                                                                    ),
                                                                  ),
                                                              border: Border.all(
                                                                color:
                                                                    selectedReceivedIndex ==
                                                                        index
                                                                    ? ColorManager
                                                                          .vanillaPrimary
                                                                    : ColorManager
                                                                          .vanillaTextColor
                                                                          .withOpacity(
                                                                            0.1,
                                                                          ),
                                                              ),
                                                              color:
                                                                  selectedReceivedIndex ==
                                                                      index
                                                                  ? ColorManager
                                                                        .vanillaPrimary
                                                                  : ColorManager
                                                                        .vanillaTextColor
                                                                        .withOpacity(
                                                                          0.1,
                                                                        ),
                                                            ),
                                                            child: ListTile(
                                                              onTap: () async {
                                                                setState(() {
                                                                  selectedReceivedIndex =
                                                                      index;
                                                                  selectedSentIndex =
                                                                      -1;
                                                                  selectedSession =
                                                                      sessionId;

                                                                  // selectedSessionTimeStamp =
                                                                  //     sessionsWithChatsReceived[
                                                                  //                 index]
                                                                  //             ["timeStamp"]
                                                                  //         as Timestamp;
                                                                });

                                                                Map<
                                                                  String,
                                                                  dynamic
                                                                >
                                                                tempSystemPrompt = await NewFirebaseChats.fetchSessionPrompt(
                                                                  userDataId:
                                                                      myUserDataId,
                                                                  otherUserDataId:
                                                                      selectedPageId,
                                                                  sessionId:
                                                                      selectedSession,
                                                                );
                                                                systemPrompt =
                                                                    tempSystemPrompt["system_prompt"];
                                                                isBackStory =
                                                                    tempSystemPrompt["isBackStory"];

                                                                await addPreviousChats(
                                                                  userDataId:
                                                                      myUserDataId,
                                                                  otherUserDataId:
                                                                      selectedPageId,
                                                                  sessionId:
                                                                      selectedSession,
                                                                );

                                                                setState(() {});
                                                              },
                                                              title: Text(
                                                                sessionPrompt,
                                                                style: GoogleFonts.raleway(
                                                                  textStyle: TextStyle(
                                                                    fontSize:
                                                                        12,
                                                                    color:
                                                                        selectedReceivedIndex ==
                                                                            index
                                                                        ? Colors
                                                                              .white
                                                                        : Colors
                                                                              .black,
                                                                  ),
                                                                ),
                                                              ),
                                                              trailing: Padding(
                                                                padding:
                                                                    const EdgeInsets.symmetric(
                                                                      vertical:
                                                                          4.0,
                                                                    ),
                                                                child: Column(
                                                                  children: [
                                                                    Text(
                                                                      getTimestamp(
                                                                        sessionTime,
                                                                      ),
                                                                      style: GoogleFonts.raleway(
                                                                        textStyle: TextStyle(
                                                                          color:
                                                                              selectedReceivedIndex ==
                                                                                  index
                                                                              ? Colors.white
                                                                              : Colors.black,
                                                                        ),
                                                                      ),
                                                                    ),
                                                                    const Icon(
                                                                      Icons
                                                                          .more_horiz_outlined,
                                                                      color:
                                                                          // selectedReceivedIndex == index ? Colors.black :
                                                                          Colors
                                                                              .white,
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              tileColor:
                                                                  selectedReceivedIndex ==
                                                                      index
                                                                  ? Colors.black
                                                                  : Colors
                                                                        .white,
                                                            ),
                                                          ),
                                                        ),
                                                      ],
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
                        ],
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
                                      top: 40.0,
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
                    ],
                  ),
                ),
              ),
        floatingActionButton: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // if (_showUpArrow)
            FloatingActionButton(
              heroTag: "scrollUp",
              onPressed: _scrollDown,
              backgroundColor: ColorManager.vanillaSecondry,
              child: const Icon(Icons.arrow_upward),
            ),
            const SizedBox(height: 8),
            // if (_showDownArrow)
            FloatingActionButton(
              heroTag: "scrollDown",
              onPressed: _scrollUp,
              backgroundColor: ColorManager.vanillaSecondry,
              child: const Icon(Icons.arrow_downward),
            ),

            const SizedBox(height: 8),

            //FAB 3
            // FloatingActionButton(
            //   heroTag: "Copied",
            //   onPressed: () async {
            //     setState(() {
            //       isCopiedLoading = true;
            //     });
            //     bool isCopied = await NewFirebaseChats.checkIfExistsInUserChats(
            //       pageId: selectedPageId,
            //       userDataId: myUserDataId,
            //     );

            //     if (isCopied) {
            //       CustomToast.failureToast(context, "Already copied", "");
            //     } else if (selectedUserName == "Not selected" ||
            //         selectedPage == "Not selected") {
            //       CustomToast.failureToast(context, "Select a page", "");
            //     } else if (selectedUserName != "Not selected" ||
            //         selectedPage != "Not selected") {
            //       showDialog(
            //           context: context,
            //           builder: (context) {
            //             return AdminCopyChatDialog(
            //                 selectedUserName, selectedPage!, onCopy: () async {
            //               try {
            //                 await NewFirebaseChats.copyChatUsersToUserChats(
            //                   userDataId: myUserDataId,
            //                   pageId: selectedPageId,
            //                 );
            //                 CustomToast.successToast(
            //                     context, "Successfully copied", "");
            //               } catch (e) {
            //                 CustomToast.failureToast(
            //                     context, "Failed copied", e.toString());
            //               }
            //             });
            //           });
            //     }
            //     setState(() {
            //       isCopiedLoading = false;
            //     });
            //   },
            //   backgroundColor: ColorManager.vanillaSecondry,
            //   child: isCopiedLoading
            //       ? CircularProgressIndicator()
            //       : Icon(IconlyLight.paperPlus),
            // ),
          ],
        ),
      );
    }
  }

  Future<List<Map<String, dynamic>>> fetchPages(String myUserDataId) async {
    userChatPages = await ref.read(
      getNewPageChatsProvider(userId: myUserDataId).future,
    );

    if (userChatPages.isNotEmpty) {
      userPageNames = userChatPages
          .map((user) => user['userName'] as String)
          .toList();
      setState(() {});
    }

    return userChatPages;
  }

  Future<void> fetchSessions({required String? selectedPageId}) async {
    userChatSession = await ref.read(
      getNewSessionChatsProvider(
        userId: myUserDataId,
        otherUserDataId: selectedPageId!,
        sessionLimit: 100,
      ).future,
    );

    userChatSession.sort(
      (a, b) =>
          (b['timeStamp'] as Timestamp).compareTo(a['timeStamp'] as Timestamp),
    );

    sessionsWithChatsSent.clear();
    sessionsWithChatsReceived.clear();
    bool allChatsReceivedEmpty = userChatSession.every(
      (session) =>
          session['chatsReceived'] == null || session['chatsReceived'].isEmpty,
    );

    if (allChatsReceivedEmpty) {
      sessionsWithChatsReceived = [];
    } else {
      sessionsWithChatsReceived = userChatSession
          .where(
            (session) =>
                session['chatsReceived'] != null &&
                session['chatsReceived'].isNotEmpty,
          )
          .toList();

      sessionsWithChatsReceived.sort(
        (a, b) => (b['timeStamp'] as Timestamp).compareTo(
          a['timeStamp'] as Timestamp,
        ),
      );
    }

    bool allChatsSentEmpty = userChatSession.every(
      (session) => session['chatsSent'] == null || session['chatsSent'].isEmpty,
    );

    if (allChatsSentEmpty) {
      sessionsWithChatsSent = [];
    } else {
      sessionsWithChatsSent = userChatSession
          .where(
            (session) =>
                session['chatsSent'] != null && session['chatsSent'].isNotEmpty,
          )
          .toList();

      sessionsWithChatsSent.sort(
        (a, b) => (b['timeStamp'] as Timestamp).compareTo(
          a['timeStamp'] as Timestamp,
        ),
      );
    }
    setState(() {});
  }

  MediaType messageType({required String messageType}) {
    if (messageType == MessageType.image) {
      return MediaType.image;
    }
    if (messageType == MessageType.video) {
      return MediaType.video;
    }
    if (messageType == MessageType.file) {
      return MediaType.file;
    }

    return MediaType.image;
  }

  Future<void> addPreviousChats({
    required String userDataId,
    required String otherUserDataId,
    required String sessionId,
  }) async {
    final userChat = await ref.read(
      getNewFutureChatsProvider(
        otherUserDataId: otherUserDataId,
        isSent: isSent,
        userId: userDataId,
        // userDataId: userDataId,
        sessionId: sessionId,
      ).future,
    );

    print("Previous chat 2");

    allMessage.clear();

    currentUserChats = userChat;
    currentUserChats.sort((a, b) => a["timeStamp"].compareTo(b["timeStamp"]));

    print("Previous chat 3 $userChat");
    // print("This the last chatId $lastChatUserInput");
    for (final Map<String, dynamic> chats in userChat) {
      print("This are chats $chats");
      final Timestamp timeStamp = chats["timeStamp"] ?? Timestamp.now();
      final DateTime time = timeStamp.toDate();
      RegExp regExp = RegExp(r'\{.*?\}');

      // Find all matches in the input string
      Iterable<Match> matches = regExp.allMatches(chats["appResponse"]);

      // List to hold the parsed key-value pairs
      List<Map<String, dynamic>> keyValuePairs = [];
      print("Previous chat 5");
      for (Match match in matches) {
        String jsonString = match.group(0)!;
        Map<String, dynamic> jsonObject = jsonDecode(jsonString);
        keyValuePairs.add(jsonObject);
      }
      print("Previous chat 4");
      if (isSent) {
        if (lastChatUserInput.isEmpty) {
          if (chats["appResponse"] != "") {
            if (chats["appResponse"].contains('{"generatedType":"image"}')) {
              String cleanedInput = chats["appResponse"].replaceAllMapped(
                regExp,
                (match) {
                  String jsonString = match.group(0)!;
                  Map<String, dynamic> jsonObject = jsonDecode(jsonString);
                  keyValuePairs.add(jsonObject);
                  return ""; // Replace with empty string
                },
              );
              allMessage.insert(
                0,
                ChatMessage(
                  user: bot,
                  text: cleanedInput,
                  createdAt: time,
                  medias: [
                    ChatMedia(
                      url: keyValuePairs[0]["generatedUrl"],
                      fileName: "",
                      type: messageType(
                        messageType: keyValuePairs[1]["generatedType"],
                      ),
                    ),
                  ],
                  status: MessageStatus.read,
                ),
              );
            } else {
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  text: chats["appResponse"] ?? "Response didn't load",
                  createdAt: time,
                  medias: [],
                  status: MessageStatus.read,
                ),
              );
            }
          }

          if (chats["userInput"] != "") {
            if (chats["messageType"] != "text") {
              allMessage.insert(
                0,
                ChatMessage(
                  user: bot,
                  // text: chats["userInput"] ?? "Prompt Loading",
                  createdAt: time,
                  medias: [
                    ChatMedia(
                      url: chats["userInput"],
                      fileName: "",
                      type: messageType(messageType: chats["messageType"]),
                    ),
                  ],
                  status: MessageStatus.read,
                ),
              );
            } else {
              allMessage.insert(
                0,
                ChatMessage(
                  user: bot,
                  text: chats["userInput"] ?? "Prompt Loading",
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            }
          }
        } else {
          if (chats["userInput"] != "") {
            if (chats["messageType"] != "text") {
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  // text: chats["userInput"] ?? "Prompt Loading",
                  medias: [
                    ChatMedia(
                      url: chats["userInput"],
                      fileName: "",
                      type: messageType(messageType: chats["messageType"]),
                    ),
                  ],
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            } else {
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  text: chats["userInput"] ?? "Prompt Loading",
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            }
          }

          if (chats["appResponse"].contains('{"generatedType":"image"}')) {
            String cleanedInput = chats["appResponse"].replaceAllMapped(
              regExp,
              (match) {
                String jsonString = match.group(0)!;
                Map<String, dynamic> jsonObject = jsonDecode(jsonString);
                keyValuePairs.add(jsonObject);
                return ""; // Replace with empty string
              },
            );
            allMessage.insert(
              0,
              ChatMessage(
                user: bot,
                text: cleanedInput,
                createdAt: time,
                medias: [
                  ChatMedia(
                    url: keyValuePairs[0]["generatedUrl"],
                    fileName: "",
                    type: messageType(
                      messageType: keyValuePairs[1]["generatedType"],
                    ),
                  ),
                ],
                status: MessageStatus.read,
              ),
            );
          } else {
            allMessage.insert(
              0,
              ChatMessage(
                user: bot,
                text: chats["appResponse"] ?? "Response didn't load",
                createdAt: time,
                status: MessageStatus.read,
              ),
            );
          }
        }

        // }
      } else {
        if (lastChatUserInput.isEmpty) {
          if (chats["appResponse"] != "") {
            if (chats["appResponse"].contains('{"generatedType":"image"}')) {
              String cleanedInput = chats["appResponse"].replaceAllMapped(
                regExp,
                (match) {
                  String jsonString = match.group(0)!;
                  Map<String, dynamic> jsonObject = jsonDecode(jsonString);
                  keyValuePairs.add(jsonObject);
                  return ""; // Replace with empty string
                },
              );
              allMessage.insert(
                0,
                ChatMessage(
                  user: bot,
                  text: cleanedInput,
                  createdAt: time,
                  medias: [
                    ChatMedia(
                      url: keyValuePairs[0]["generatedUrl"],
                      fileName: "",
                      type: messageType(
                        messageType: keyValuePairs[1]["generatedType"],
                      ),
                    ),
                  ],
                  status: MessageStatus.read,
                ),
              );
            } else {
              allMessage.insert(
                0,
                ChatMessage(
                  user: bot,
                  text: chats["appResponse"] ?? "Response didn't load",
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            }
          }
          if (chats["userInput"] != "") {
            if (chats["messageType"] != "text") {
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  // text: chats["userInput"] ?? "Prompt Loading",
                  medias: [
                    ChatMedia(
                      url: chats["userInput"],
                      fileName: "",
                      type: messageType(messageType: chats["messageType"]),
                    ),
                  ],
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            } else {
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  text: chats["userInput"] ?? "Prompt Loading",
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            }
          }
        } else {
          if (chats["userInput"] != "") {
            if (chats["messageType"] != "text") {
              allMessage.insert(
                0,
                ChatMessage(
                  user: bot,
                  // text: chats["userInput"] ?? "Prompt Loading",
                  medias: [
                    ChatMedia(
                      url: chats["userInput"],
                      fileName: "",
                      type: messageType(messageType: chats["messageType"]),
                    ),
                  ],
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            } else {
              allMessage.insert(
                0,
                ChatMessage(
                  user: bot,
                  text: chats["userInput"] ?? "Prompt Loading",
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            }
          }
          if (chats["appResponse"] != "") {
            if (chats["appResponse"].contains('{"generatedType":"image"}')) {
              String cleanedInput = chats["appResponse"].replaceAllMapped(
                regExp,
                (match) {
                  String jsonString = match.group(0)!;
                  Map<String, dynamic> jsonObject = jsonDecode(jsonString);
                  keyValuePairs.add(jsonObject);
                  return ""; // Replace with empty string
                },
              );
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  text: cleanedInput,
                  createdAt: time,
                  medias: [
                    ChatMedia(
                      url: keyValuePairs[0]["generatedUrl"],
                      fileName: "",
                      type: messageType(
                        messageType: keyValuePairs[1]["generatedType"],
                      ),
                    ),
                  ],
                  status: MessageStatus.read,
                ),
              );
            } else {
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  text: chats["appResponse"] ?? "Response didn't load",
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            }
          }
        }
      }
    }
    // print("This are all chats ${currentUserChats}");
  }

  Drawer startDrawer(
    double screenHeight,
    AsyncValue<List<Map<String, dynamic>>> allUsers,
  ) {
    return Drawer(
      child: Container(
        height: screenHeight,
        width: 300,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            topRight: Radius.circular(16),
            bottomRight: Radius.circular(16),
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

            userNames = sortedData.map((user) {
              final userId = user['userId'];
              final email = user['email'];
              return {'userId': userId, 'email': email};
            }).toList();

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
                Column(
                  children: [
                    SingleChildScrollView(
                      child: SizedBox(
                        height: screenHeight - 210,
                        child: ListView.builder(
                          itemCount: userNames.length,
                          shrinkWrap: true,
                          itemBuilder: (context, index) {
                            final userMap = userNames[index];
                            final userId = userMap['userId'];
                            final userEmail = userMap['email'];
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                vertical: 8.0,
                              ),
                              child: InkWell(
                                onTap: () async {
                                  selectedUserEmail =
                                      userNames[index]["userId"];
                                  final selectedUser = data.firstWhere(
                                    (user) =>
                                        user['userId'] == selectedUserEmail,
                                    orElse: () => {},
                                  );

                                  userData = await FirebaseUser.fetchUsernames(
                                    selectedUserEmail,
                                  );
                                  userData = userData
                                      .map((item) => item)
                                      .toList();

                                  userUsernameData = userData
                                      .map(
                                        (userData) =>
                                            userData.values.first.toString(),
                                      )
                                      .toList();

                                  final selectedUserId =
                                      selectedUser['userId'] ?? '';
                                  final selectedEmail =
                                      selectedUser['email'] ?? '';

                                  currentUserId = selectedUserId;
                                  currentUserEmail = selectedEmail;
                                  // adminChecked = isAdmin;
                                  selectedUserName = userUsernameData.first;
                                  final selectedUserDataId = userData
                                      .firstWhere(
                                        (data) =>
                                            data.values.first.toString() ==
                                            userUsernameData.first,
                                      )
                                      .keys
                                      .first;

                                  myUserData =
                                      await FirebaseUserData.getUserDataUsingDataId(
                                        selectedUserDataId,
                                      );

                                  try {
                                    allMessage.clear();
                                    sessionsWithChatsSent.clear();
                                    sessionsWithChatsReceived.clear();
                                    // myUserData = await ref.read(
                                    //     getUserNamesDataProvider(
                                    //             userName:
                                    //                 selectedUserName ??
                                    //                     "")
                                    //         .future);

                                    setState(() {});
                                    myUserDataId = myUserData!.userDataId;
                                    myself = ChatUser(
                                      id: "1",
                                      firstName: myUserData!.userName,
                                      profileImage: myUserData!.userProfilePic,
                                    );
                                    await fetchPages(myUserData!.userDataId);

                                    selectedPageId =
                                        userChatPages.first["userDataId"];
                                    selectedPage =
                                        userChatPages.first["userName"];

                                    await fetchSessions(
                                      selectedPageId: selectedPageId,
                                    );

                                    otherUserData =
                                        await FirebaseUserData.getUserDataUsingDataId(
                                          selectedPageId,
                                        );
                                    // await ref.read(
                                    //     getUserNamesDataProvider(
                                    //             userName:
                                    //                 selectedPage ??
                                    //                     "")
                                    //         .future);

                                    setState(() {});

                                    bot = ChatUser(
                                      id: "2",
                                      firstName: selectedPage,
                                      profileImage: otherUserData == null
                                          ? ""
                                          : otherUserData!.userProfilePic,
                                    );
                                    print("after bot chat");

                                    if (isSent) {
                                      selectedSession = sessionsWithChatsSent
                                          .first["sessionId"];

                                      selectedSentIndex = 0;
                                      print("Before previous chat");
                                      selectedReceivedIndex = -1;
                                      await addPreviousChats(
                                        userDataId: myUserData!.userDataId,
                                        otherUserDataId:
                                            otherUserData!.userDataId,
                                        sessionId: selectedSession,
                                      );
                                    } else {
                                      selectedSession =
                                          sessionsWithChatsReceived
                                              .first["sessionId"];

                                      selectedSentIndex = -1;
                                      print("Before previous chat");
                                      selectedReceivedIndex = 0;
                                      await addPreviousChats(
                                        userDataId: myUserData!.userDataId,
                                        otherUserDataId:
                                            otherUserData!.userDataId,
                                        sessionId: selectedSession,
                                      );
                                    }

                                    print("Before previous chat");

                                    print("After previous chat");
                                  } catch (e) {
                                    print("This error ${e.toString()}");
                                  }

                                  setState(() {});
                                },
                                child: Container(
                                  decoration: BoxDecoration(
                                    color:
                                        currentUserId ==
                                            userId // Highlight based on userId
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
                                          "Email: $userEmail\nUserId: $userId",
                                          style: TextStyle(
                                            color:
                                                currentUserId ==
                                                    userId // Text color based on userId
                                                ? Colors.black
                                                : Colors.white,
                                            overflow: TextOverflow.ellipsis,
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
              ],
            );
          },
          error: (error, stackTrace) => Text('Error: $error $stackTrace'),
          loading: () => const Center(child: CircularProgressIndicator()),
        ),
      ),
    );
  }

  Drawer endDrawer(double screenHeight) {
    return Drawer(
      child: Container(
        width: 400,
        height: screenHeight - 4,
        decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(40),
            bottomLeft: Radius.circular(40),
          ),
          shape: BoxShape.rectangle,
          color: ColorManager.vanillaSecondry,
        ),
        child: DashChat(
          typingUsers: botTyping,
          currentUser: myself,
          messages: allMessage,
          inputOptions: InputOptions(
            textInputAction: TextInputAction.done,
            inputDecoration: InputDecoration(
              contentPadding: const EdgeInsets.all(8),
              constraints: const BoxConstraints(minHeight: 20),
              fillColor: ColorManager.sourcingLight,
              filled: true,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: ColorManager.vanillaPrimary,
                  width: 1,
                ),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: ColorManager.vanillaPrimary,
                  width: 1,
                ),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: ColorManager.vanillaPrimary,
                  width: 1,
                ),
              ),
              disabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(
                  color: ColorManager.vanillaPrimary,
                  width: 1,
                ),
              ),
            ),
            inputTextStyle: GoogleFonts.raleway(
              textStyle: const TextStyle(fontSize: 16),
            ),
            sendButtonBuilder: (send) {
              // _focusKeyBoardNode.requestFocus();
              return Padding(
                padding: const EdgeInsets.only(left: 8.0),
                child: InkWell(
                  onTap: () => send(),
                  child: const Icon(
                    IconlyLight.send,
                    color: ColorManager.vanillaPrimary,
                  ),
                ),
              );
            },
            sendOnEnter: true,
            alwaysShowSend: true,
            leading: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: InkWell(
                    onTap: () async {},
                    child: const Icon(
                      IconlyLight.plus,
                      color: ColorManager.vanillaPrimary,
                    ),
                  ),
                ),
              ),
            ],
            textController: dashChatTextController,
            cursorStyle: const CursorStyle(color: ColorManager.vanillaPrimary),
          ),
          messageListOptions: MessageListOptions(
            scrollController: _scrollController,
          ),
          messageOptions: MessageOptions(
            messageTextBuilder: (message, previousMessage, nextMessage) {
              if (message.user.id == "1") {
                return Text(
                  message.text,
                  style: GoogleFonts.raleway(
                    textStyle: const TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                );
              } else {
                return Text(
                  message.text,
                  style: GoogleFonts.raleway(
                    textStyle: const TextStyle(
                      fontSize: 14,
                      color: ColorManager.vanillaLightTextColor,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                );
              }
            },
            messageDecorationBuilder: (message, previousMessage, nextMessage) {
              if (message.user.id == "1") {
                return BoxDecoration(
                  color: ColorManager.vanillaPrimary.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: ColorManager.vanillaPrimary,
                    width: 1,
                  ),
                );
              } else {
                return BoxDecoration(
                  color: ColorManager.sourcingLight.withOpacity(0.6),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: ColorManager.sourcingLight,
                    width: 1,
                  ),
                );
              }
            },
            messageMediaBuilder: (s, a, v) {
              if (s.medias!.first.type == MediaType.image) {
                print("This is image url ${s.medias!.first.url}");
                return Image.network(
                  s.medias!.first.url,
                  height: 200,
                  width: 200,
                  errorBuilder: (context, error, stackTrace) {
                    return Image.network(
                      "https://firebasestorage.googleapis.com/v0/b/appworldadmin.appspot.com/o/default%2FerrorImage.png?alt=media&token=0195f441-9e65-428c-a0d5-0a43ba714d43",
                    );
                  },
                );
              } else {
                return Image.network(
                  s.medias!.first.url,
                  height: 200,
                  width: 200,
                );
              }
            },
            showOtherUsersAvatar: true,

            avatarBuilder: (p0, onPressAvatar, onLongPressAvatar) {
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: Container(
                  height: 24,
                  width: 24,
                  padding: const EdgeInsets.all(
                    2.0,
                  ), // Space between the image and the border
                  decoration: BoxDecoration(
                    color: Colors.white, // Border color
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: ColorManager.vanillaPrimary, // Border color
                      width: 1.0, // Border width
                    ),
                  ),
                  child: CircleAvatar(
                    backgroundImage: NetworkImage(p0.profileImage ?? ""),
                  ),
                ),
              );
            },
            top: (message, previousMessage, nextMessage) {
              if (message.user.id == "1") {
                return Text(
                  myself.firstName ?? "",
                  style: const TextStyle(
                    color: ColorManager.vanillaLightTextColor,
                    fontSize: 10,
                  ),
                );
              } else {
                return Container();
              }
            },
            showCurrentUserAvatar: true,
            showOtherUsersName: true,
            showTime: true,
            messageTimeBuilder: (message, isOwnMessage) {
              return Text(
                "${message.createdAt.hour.toString()}: ${message.createdAt.minute.toString()}",
              );
            },
            userNameBuilder: (user) {
              return Text(
                user.firstName ?? "",
                style: GoogleFonts.raleway(
                  textStyle: const TextStyle(
                    color: ColorManager.vanillaLightTextColor,
                    fontSize: 10,
                  ),
                ),
              );
            },

            maxWidth: 210,

            // currentUserTextColor:
            //     ColorManager.vanillaTextColor,
            // currentUserContainerColor: Color(0xffFF928E),
            // containerColor: Color(0xffFF928E),
          ),
          onSend: (ChatMessage message) async {
            setState(() {});
          },
        ),
      ),
    );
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

  Future<void> getUserName({required String userId}) async {
    userData = await FirebaseUser.fetchUsernames(userId);
    userData = userData.map((item) => item).toList();
    print("THis is get userName data $userData");
    setState(() {});
  }
}

Widget _buildDropdown({
  required String label,
  required List<String> items,
  required String selectedItem,
  required ValueChanged<String?> onChanged,
}) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: SizedBox(
      width: 300,
      child: DropdownSearch<String>(
        popupProps: const PopupProps.menu(
          showSearchBox: true,
          searchFieldProps: TextFieldProps(),
          showSelectedItems: true,
        ),
        items: items,
        dropdownDecoratorProps: DropDownDecoratorProps(
          baseStyle: const TextStyle(color: Colors.black),
          dropdownSearchDecoration: InputDecoration(
            labelText: label,
            labelStyle: const TextStyle(color: Colors.black, fontSize: 16),
            hintText: "Search $label",
            hintStyle: const TextStyle(color: Colors.black),
            floatingLabelStyle: const TextStyle(color: Colors.black),
            enabledBorder: OutlineInputBorder(
              borderSide: BorderSide(color: ColorManager.vanillaPrimary),
            ),
            focusedBorder: OutlineInputBorder(
              borderSide: BorderSide(color: ColorManager.vanillaPrimary),
            ),
          ),
        ),
        onChanged: onChanged,
        selectedItem: selectedItem,
      ),
    ),
  );
}
