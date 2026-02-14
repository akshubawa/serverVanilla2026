import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_search.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/domain/models/chats/chat_models/message_type_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/chat/chats/chats_provider.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/presentation/pages/user/widgets/search_end_drawer.dart';
import 'package:servervanilla2026/presentation/pages/user/profile/profile_user.dart';
import 'package:servervanilla2026/presentation/pages/user/widgets/profile_mails.dart';
import 'package:servervanilla2026/presentation/pages/user/widgets/search_drawer.dart';

class ProfileAdmin extends ConsumerStatefulWidget {
  const ProfileAdmin({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _ProfileAdminState();
}

class _ProfileAdminState extends ConsumerState<ProfileAdmin> {
  List<Map<String, dynamic>> usersDataList = [];
  List<Map<String, dynamic>> filteredUsers = [];
  bool isSearch = true;
  bool isMail = false;
  bool isChat = false;
  int _selectedIndex = 0;

  // Profile Search
  String selectedSearchedUserName = "";
  String selectedSearchedUserDataId = "";
  String selectedSearchingUserName = "";
  String selectedSearchingUserDataId = "";
  List<Map<String, dynamic>> searchingUniqueUsers = [];
  List<Map<String, dynamic>> searchingFilteredUsers = [];
  List<Map<String, dynamic>> searchingUsers = [];
  List<Map<String, dynamic>> searches = [];

  // Profile Mail

  List<String> followersUserDataIds = [];
  Map<String, Future<UserData?>> userDataCache = {};
  String selectedUserName = "";
  String selectedFollower = "";
  String selectedUserDataId = "";
  Set<String> selectedFollowers = <String>{};
  Set<String> selectedFollowersUserId = <String>{};

  // Profile Chat
  List<ChatUser> botTyping = <ChatUser>[];
  ChatUser myself = ChatUser(id: "1", firstName: "");
  ChatUser bot = ChatUser(id: "2", firstName: "");
  List<ChatMessage> allMessage = <ChatMessage>[];
  UserData? myUserData;
  String userName = "";
  List<Map<String, dynamic>> userData = [
    {"": "Select a user"},
  ];
  bool isOpenAi = false;
  bool isSent = true;
  String selectedSession = "";
  int selectedSentIndex = -1;
  int selectedReceivedIndex = -1;
  // My userDataId
  // String myUserDataId = "";
  UserData? otherUserData;
  // user Chats
  List<String> userChatsNames = [];
  // Pages i have chat with -> consists of [pageId, pageName]
  List<Map<String, dynamic>> userChatPages = [];
  // List of pageNames from userChatPages
  List<String> userPageNames = [];
  // selected pageName from dropdown
  String? selectedPage = "Not selected";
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

  void _onItemTapped(int index) async {
    switch (index) {
      case 0:
        isSearch = true;
        isMail = false;
        isChat = false;
        if (selectedUserName != "") {
          await searchUserSelect(selectedUser: selectedUserName);
        }

        break;
      case 1:
        isMail = true;
        isSearch = false;
        isChat = false;
        if (selectedUserName != "") {
          await mailUserSelect(selectedUser: selectedUserName);
        }
        break;
      case 2:
        isChat = true;
        isSearch = false;
        isMail = false;
        if (selectedUserName != "") {
          await chatUserSelect(selectedUser: selectedUserName);
        }
        break;
    }
    setState(() {
      _selectedIndex = index;
    });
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
  void initState() {
    fetchLocal();
    super.initState();
  }

  void fetchLocal() async {
    usersDataList = await FirebaseUser.fetchUsernames(
      FirebaseAuth.instance.currentUser!.uid,
    );
    filteredUsers = List.from(usersDataList);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      drawer: Drawer(
        child: SearchStartDrawer(
          screenHeight: screenHeight,
          screenWidth: screenWidth,
          filteredUsers: filteredUsers,
          usersDataList: usersDataList,
          onLogoTap: () {
            context.go('/');
          },
          onChanged: (value) {
            filterUsers(value);
            setState(() {});
          },
          onTap: (selectedUserName) async {
            if (isSearch) {
              await searchUserSelect(selectedUser: selectedUserName);
            }

            if (isMail) {
              await mailUserSelect(selectedUser: selectedUserName);
            }

            if (isChat) {
              await chatUserSelect(selectedUser: selectedUserName);
            }
            setState(() {});
          },
          selectedIndex: _selectedIndex,
          onItemTapped: (index) {
            _onItemTapped(index);
          },
        ),
      ),
      endDrawer: isSearch
          ? SearchEndDrawer(
              screenHeight: screenHeight,
              screenWidth: screenWidth,
              searchingUsers: searchingUsers,
              selectedSearchingUserName: selectedSearchingUserName,
              onUserSelected: (onUserSelected) {
                selectedSearchingUserName = onUserSelected;
                searches = searchUserByName(
                  searchingUsers,
                  selectedSearchingUserName,
                );
                setState(() {});
              },
              sourcingLight: ColorManager.sourcingLight,
              vanillaPrimary: ColorManager.vanillaPrimary,
            )
          : isChat
          ? endDrawer(screenWidth, screenHeight)
          : null,
      body: SizedBox(
        height: screenHeight,
        width: screenWidth,
        child: Row(
          children: [
            if (screenWidth < 800 && isSearch)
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
            if (screenWidth < 800 && isMail)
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
            if (screenWidth < 800 && isChat)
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
            if (screenWidth > 800)
              SingleChildScrollView(
                child: Container(
                  height: screenHeight,
                  width:
                      screenWidth *
                      0.25, // or any suitable fraction of screen width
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
                      const SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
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
                                    height: 40,
                                  ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      ToggleButtons(
                        isSelected: [
                          _selectedIndex == 0,
                          _selectedIndex == 1,
                          _selectedIndex == 2,
                        ],
                        borderRadius: BorderRadius.circular(20),
                        selectedBorderColor: ColorManager.vanillaPrimary,
                        selectedColor: Colors.white,
                        fillColor: ColorManager.vanillaPrimary,
                        color: Colors.black,
                        onPressed: _onItemTapped,
                        children: const [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.0),
                            child: Text("Search"),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.0),
                            child: Text("Mail"),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.0),
                            child: Text("Chat"),
                          ),
                        ],
                      ),
                      Expanded(
                        child: Center(
                          child: Text(
                            "Selected: ${["Search", "Mail", "Chat"][_selectedIndex]}",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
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
                        height: screenHeight - 155 - 40,
                        width: screenWidth < 1000 ? 290 : 462,
                        child: SingleChildScrollView(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: List.generate(
                              filteredUsers.length.clamp(
                                0,
                                filteredUsers.length,
                              ),
                              (index) => Padding(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 4,
                                ),
                                child: GestureDetector(
                                  onTap: () async {
                                    if (isSearch) {
                                      await searchUserSelect(
                                        selectedUser:
                                            filteredUsers[index].values.first,
                                      );
                                    }

                                    if (isMail) {
                                      await mailUserSelect(
                                        selectedUser:
                                            filteredUsers[index].values.first,
                                      );
                                    }

                                    if (isChat) {
                                      await chatUserSelect(
                                        selectedUser:
                                            filteredUsers[index].values.first,
                                      );
                                    }

                                    setState(() {});
                                  },
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 0.0,
                                    ),
                                    child: HoverContainer(
                                      text: filteredUsers[index].values.first,
                                      screenWidth: screenWidth,
                                      selectedUserName: selectedUserName,
                                      onUpdateUsername: () {},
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
              ),
            if (isSearch)
              Column(
                children: [
                  const SizedBox(height: 10),
                  const Text(
                    "Searches",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: ColorManager.vanillaPrimary,
                    ),
                  ),
                  if (searches.isEmpty)
                    SizedBox(
                      width: screenWidth > 800
                          ? screenWidth * 0.50
                          : screenWidth - 60,
                      height: screenHeight - 60,
                      child: Center(
                        child: Text(
                          "No Searches",
                          style: GoogleFonts.raleway(
                            color: Colors.grey[700],
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  if (searches.isNotEmpty)
                    SizedBox(
                      width: screenWidth > 800
                          ? screenWidth * 0.50
                          : screenWidth - 60,
                      height: screenHeight - 60,
                      child: ListView.builder(
                        itemCount: searches.length,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          final searchedText = searches[index]["searchedText"];
                          final Timestamp timeStamp =
                              searches[index]["timeStamp"];
                          DateTime dateTime = timeStamp.toDate();
                          String formattedDate = DateFormat(
                            'dd/MM/yyyy',
                          ).format(dateTime);
                          String formattedTime = DateFormat(
                            'h:mm a',
                          ).format(dateTime);

                          return Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 12.0,
                              horizontal: 16,
                            ),
                            child: Center(
                              child: SizedBox(
                                height: 120,
                                width: screenWidth > 800
                                    ? screenWidth / 4
                                    : screenWidth - 40,
                                child: Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceAround,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: 100,
                                      decoration: BoxDecoration(
                                        color: ColorManager.vanillaPrimary
                                            .withOpacity(0.8),
                                        borderRadius: BorderRadius.circular(16),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.15,
                                            ),
                                            spreadRadius: 1,
                                            blurRadius: 6,
                                            offset: const Offset(0, 3),
                                          ),
                                        ],
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(12.0),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceAround,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            // Title Row with Icon
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                const Icon(
                                                  Icons.search,
                                                  size: 18,
                                                  color: Colors.white,
                                                ),
                                                const SizedBox(width: 10),
                                                Expanded(
                                                  child: Text(
                                                    searchedText,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    maxLines: 1,
                                                    style: const TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 16,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 8),
                                            // Date and Time Row
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                const Icon(
                                                  Icons.calendar_today_outlined,
                                                  color: Colors.white,
                                                  size: 16,
                                                ),
                                                const SizedBox(width: 8),
                                                Text(
                                                  formattedDate,
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    color: Colors.white70,
                                                  ),
                                                ),
                                                const SizedBox(width: 20),
                                                const Icon(
                                                  Icons.access_time,
                                                  color: Colors.white,
                                                  size: 16,
                                                ),
                                                const SizedBox(width: 8),
                                                Text(
                                                  formattedTime,
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    color: Colors.white70,
                                                  ),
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
                    ),
                ],
              ),
            if (screenWidth < 800 && isSearch)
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
                            child: Icon(IconlyLight.search),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            if (screenWidth > 800 && isSearch)
              SingleChildScrollView(
                child: SizedBox(
                  width: screenWidth * 0.25,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(40),
                        bottomLeft: Radius.circular(40),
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
                        const SizedBox(height: 10),
                        const Text(
                          "Searched You",
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: ColorManager.vanillaPrimary,
                          ),
                        ),
                        if (searchingUsers.isEmpty)
                          _buildNoResults(screenHeight)
                        else
                          _buildResultsList(
                            searchingUsers,
                            screenHeight,
                            screenWidth,
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            if (isMail)
              SingleChildScrollView(
                child: SizedBox(
                  height: screenHeight - 10,
                  width: screenWidth > 800
                      ? screenWidth - 480
                      : screenWidth - 30,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      if (followersUserDataIds.isEmpty)
                        const SizedBox(child: Text("No followers")),
                      if (followersUserDataIds.isNotEmpty)
                        SizedBox(
                          width: 600,
                          child: ListView.builder(
                            itemCount: followersUserDataIds.length,
                            itemBuilder: (context, index) {
                              final followerId = followersUserDataIds[index];

                              return FollowerListItem(
                                followerId: followerId,
                                selectedFollowers:
                                    selectedFollowers, // Pass the selected followers set
                                onSelect:
                                    toggleSelection, // Pass the toggle function
                              );
                            },
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            if (isChat)
              Column(
                children: [
                  const SizedBox(height: 10),
                  SizedBox(
                    width: screenWidth > 800
                        ? screenWidth * 0.50
                        : screenWidth - 60,
                    height: screenHeight - 20,
                    child: Column(
                      children: [
                        if (allMessage.isEmpty)
                          SizedBox(
                            width: screenWidth * 0.48,
                            height: screenHeight - 20,
                            child: Center(
                              child: Text(
                                "No Chats",
                                style: GoogleFonts.raleway(
                                  color: Colors.grey[700],
                                  fontSize: 16,
                                ),
                              ),
                            ),
                          ),
                        if (allMessage.isNotEmpty)
                          Container(
                            width: screenWidth > 800
                                ? screenWidth * 0.48
                                : screenWidth - 60,
                            height: screenHeight - 20,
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
                                  constraints: const BoxConstraints(
                                    minHeight: 20,
                                  ),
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
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          border: Border.all(
                                            color: ColorManager.vanillaPrimary,
                                            width: 1,
                                          ),
                                        );
                                      } else {
                                        return BoxDecoration(
                                          color: ColorManager.sourcingLight
                                              .withOpacity(0.6),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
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
                                        color:
                                            ColorManager.vanillaLightTextColor,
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
                                        color:
                                            ColorManager.vanillaLightTextColor,
                                        fontSize: 10,
                                      ),
                                    ),
                                  );
                                },

                                maxWidth: screenWidth > 800
                                    ? 320
                                    : screenWidth - 140,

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
                ],
              ),
            if (screenWidth < 800 && isChat)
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
                            child: Icon(IconlyLight.chat),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            if (screenWidth > 800 && isChat)
              SingleChildScrollView(
                child: SizedBox(
                  width: screenWidth * 0.25,
                  height: screenHeight,
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(40),
                        bottomLeft: Radius.circular(40),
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
                        SizedBox(
                          height: screenHeight / 2,
                          child: Column(
                            children: [
                              const Text(
                                "Chats",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: ColorManager.vanillaPrimary,
                                ),
                              ),
                              if (userChatPages.isNotEmpty)
                                SingleChildScrollView(
                                  child: SizedBox(
                                    height: screenHeight / 2 - 60,
                                    width: screenWidth * 0.24,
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
                                              selectedPage =
                                                  userPageNames[index];
                                              setState(() {});
                                              print(
                                                "selected page $selectedPage",
                                              );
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
                                                profileImage: otherUserData!
                                                    .userProfilePic,
                                              );

                                              selectedPageId =
                                                  otherUserData!.userDataId;
                                              if (isSent) {
                                                selectedSession =
                                                    sessionsWithChatsSent
                                                        .first["sessionId"];

                                                selectedSentIndex = 0;
                                                selectedReceivedIndex = -1;
                                              } else {
                                                selectedSession =
                                                    sessionsWithChatsReceived
                                                        .first["sessionId"];

                                                selectedSentIndex = -1;
                                                selectedReceivedIndex = 0;
                                              }

                                              await addPreviousChats(
                                                userDataId:
                                                    myUserData!.userDataId,
                                                otherUserDataId:
                                                    otherUserData!.userDataId,
                                                sessionId: selectedSession,
                                              );
                                              setState(() {});
                                            },
                                            child: Container(
                                              width: 280,
                                              decoration: BoxDecoration(
                                                color:
                                                    selectedPage ==
                                                        userPageNames[index]
                                                    ? ColorManager
                                                          .vanillaPrimary
                                                    : Colors.white,
                                                borderRadius:
                                                    const BorderRadius.all(
                                                      Radius.circular(20),
                                                    ),
                                              ),
                                              child: Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 4.0,
                                                      vertical: 8,
                                                    ),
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
                                                        overflow: TextOverflow
                                                            .ellipsis,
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
                        ),
                        SizedBox(
                          height: screenHeight / 2,
                          child: Column(
                            children: [
                              const Text(
                                "Session",
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w600,
                                  color: ColorManager.vanillaPrimary,
                                ),
                              ),
                              Column(
                                children: [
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
                                                userDataId:
                                                    myUserData!.userDataId,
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
                                                    userDataId:
                                                        myUserData!.userDataId,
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
                                                userDataId:
                                                    myUserData!.userDataId,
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
                                                    userDataId:
                                                        myUserData!.userDataId,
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
                                      height: screenHeight / 2 - 90,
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
                                                              });

                                                              Map<
                                                                String,
                                                                dynamic
                                                              >
                                                              tempSystemPrompt = await NewFirebaseChats.fetchSessionPrompt(
                                                                userDataId:
                                                                    myUserData!
                                                                        .userDataId,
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
                                                                    myUserData!
                                                                        .userDataId,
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
                                      height: screenHeight / 2 - 90,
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
                                                                      myUserData!
                                                                          .userDataId,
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
                                                                      myUserData!
                                                                          .userDataId,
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
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
      floatingActionButton: !isMail
          ? null
          : SpeedDial(
              animatedIcon: AnimatedIcons.menu_close,
              animatedIconTheme: const IconThemeData(
                size: 22,
                color: Colors.white,
              ),
              backgroundColor: ColorManager.vanillaPrimary,
              visible: true,
              children: [
                SpeedDialChild(
                  child: const Icon(IconlyLight.message, color: Colors.white),
                  backgroundColor: ColorManager.vanillaPrimary,
                  onTap: () async {
                    if (selectedFollowersUserId.isNotEmpty) {
                      List<String> emails =
                          await FirebaseUser.getEmailsFromUserIds(
                            selectedFollowersUserId.toList(),
                          );

                      showDialog(
                        context: context,
                        builder: (context) => SendProfileMailDialog(
                          emails: emails,
                          userName: selectedUserName,
                        ),
                      );
                    } else {
                      CustomToast.failureToast(
                        context,
                        "Select User to send mail",
                        "",
                      );
                    }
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

  Future<void> searchUserSelect({required String selectedUser}) async {
    selectedSearchingUserName = "";
    searches.clear();
    selectedSearchedUserName = selectedUser;

    Map<String, dynamic> userData = usersDataList.firstWhere(
      (userData) => userData.containsValue(selectedSearchedUserName),
    );

    // print("This is userData $userData");

    selectedSearchedUserDataId = userData.keys.first;

    searchingUsers = await FirebaseSearch.getDocumentsBySearch(
      searchedUserDataId: selectedSearchedUserDataId,
    );
    setState(() {
      selectedUserName = selectedUser;
    });
  }

  Future<void> mailUserSelect({required String selectedUser}) async {
    Map<String, dynamic> userData = usersDataList.firstWhere(
      (userData) => userData.containsValue(selectedUser),
    );

    selectedUserDataId = userData.keys.first;
    print("This is selected UserDataId $selectedUserDataId");
    followersUserDataIds = await FirebaseUserData.getFollowersDocumentIds(
      userDataDocId: selectedUserDataId,
    );
    print("This is followers userDataid $followersUserDataIds");
    setState(() {
      selectedUserName = selectedUser;
    });
  }

  Future<void> chatUserSelect({required String selectedUser}) async {
    selectedUserName = selectedUser;

    Map<String, dynamic> userData = usersDataList.firstWhere(
      (userData) => userData.containsValue(selectedUserName),
    );

    selectedUserDataId = userData.keys.first;

    try {
      allMessage.clear();
      sessionsWithChatsSent.clear();
      sessionsWithChatsReceived.clear();
      userChatPages.clear();
      userPageNames.clear();
      myUserData = await ref.read(
        getUserDataUsingDataIdProvider(userDataId: selectedUserDataId).future,
      );

      setState(() {});

      myself = ChatUser(
        id: "1",
        firstName: myUserData!.userName,
        profileImage: myUserData!.userProfilePic,
      );

      await fetchPages();

      selectedPageId = userChatPages.first["userDataId"];
      selectedPage = userChatPages.first["userName"];

      print("Before fetch session");
      await fetchSessions(selectedPageId: selectedPageId);
      print("After fetch session");

      otherUserData = await FirebaseUserData.getUserDataUsingDataId(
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
        selectedSession = sessionsWithChatsSent.first["sessionId"];

        selectedSentIndex = 0;

        selectedReceivedIndex = -1;
      } else {
        selectedSession = sessionsWithChatsReceived.first["sessionId"];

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
  }

  Widget _buildNoResults(double screenHeight) {
    return SizedBox(
      height: screenHeight - 50,
      child: Center(
        child: Text(
          "No users found.",
          style: GoogleFonts.raleway(color: Colors.grey[700], fontSize: 16),
        ),
      ),
    );
  }

  List<Map<String, dynamic>> removeDuplicatesAndSort(
    List<Map<String, dynamic>> data,
  ) {
    final Map<String, Map<String, dynamic>> uniqueMap = {};

    for (var entry in data) {
      String searchedUser = entry['searchingUser'] as String;

      if (!uniqueMap.containsKey(searchedUser) ||
          (entry['timeStamp'] as Timestamp).compareTo(
                uniqueMap[searchedUser]!['timeStamp'],
              ) >
              0) {
        uniqueMap[searchedUser] = entry;
      }
    }

    List<Map<String, dynamic>> uniqueValues = uniqueMap.values.toList();

    uniqueValues.sort(
      (a, b) => (b['timeStamp'] as Timestamp).compareTo(a['timeStamp']),
    );

    return uniqueValues;
  }

  List<Map<String, dynamic>> searchUserByName(
    List<Map<String, dynamic>> userDataList,
    String searchingUserName,
  ) {
    return userDataList.where((userData) {
      return userData['searchingUser'] == searchingUserName;
    }).toList();
  }

  Widget _buildResultsList(
    List<Map<String, dynamic>> results,
    double screenHeight,
    double screenWidth,
  ) {
    final uniqueTemp = removeDuplicatesAndSort(results);
    return SizedBox(
      height: screenHeight - 10,
      width: screenWidth * 0.3, // or suitable fraction

      child: ListView.builder(
        itemCount: uniqueTemp.length,
        itemBuilder: (context, index) {
          final item = uniqueTemp[index];
          // final isSelected =
          //     item['searchingUserDataId'] == selectedSearchingUserDataId;

          return GestureDetector(
            onTap: () {
              searches = searchUserByName(results, item['searchingUser']);
              print("This are unique $uniqueTemp");
              setState(() {
                selectedSearchingUserName = item['searchingUser'];
                // selectedSearchingUserDataId = (isSelected
                //     ? null
                //     : item['searchingUserDataId'] as String?)!;
                // isSelectedSearching = item[]
                // print("This is selectedUserDataId ");
              });
            },
            child: Card(
              color: selectedSearchingUserName == item['searchingUser']
                  ? Colors.blue[100]
                  : Colors.white,
              margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: ListTile(
                title: Text(item['searchingUser'] ?? "No user"),
                // subtitle:
                //     Text(),
                trailing: Text(
                  '${DateFormat('dd/MM/yy').format((item['timeStamp'] as Timestamp).toDate().toLocal())} : ${DateFormat('HH:mm:ss').format((item['timeStamp'] as Timestamp).toDate().toLocal())}',
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  void toggleSelection(String userName, String userDataId) {
    setState(() {
      if (selectedFollowers.contains(userName)) {
        selectedFollowers.remove(userName);
        selectedFollowersUserId.remove(userDataId);
      } else {
        selectedFollowers.add(userName);
        selectedFollowersUserId.add(userDataId);
      }
    });
  }

  // Profile Chat Funtions
  Future<List<Map<String, dynamic>>> fetchPages() async {
    try {
      userChatPages = await ref.read(
        getNewPageChatsProvider(userId: myUserData!.userDataId).future,
      );
    } catch (e) {
      print("User Chat Pages error $userChatPages");
    }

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
        userId: myUserData!.userDataId,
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
    print("Previous chat 1");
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

    print("Previous chat 2");

    lastChatId = userChat.last["chatId"];
    lastChatUserInput = userChat.last["userInput"];
    lastChatAppResponse = userChat.last["appResponse"];

    print("Previous chat 3");
    // print("This the last chatId $lastChatUserInput");
    for (final Map<String, dynamic> chats in userChat) {
      final Timestamp timeStamp = chats["timeStamp"] ?? Timestamp.now();
      final DateTime time = timeStamp.toDate();
      RegExp regExp = RegExp(r'\{.*?\}');

      // Find all matches in the input string
      Iterable<Match> matches = regExp.allMatches(chats["appResponse"]);

      // List to hold the parsed key-value pairs
      List<Map<String, dynamic>> keyValuePairs = [];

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

  Drawer endDrawer(double screenWidth, double screenHeight) {
    return Drawer(
      child: SingleChildScrollView(
        child: SizedBox(
          // width: screenWidth * 0.25,
          height: screenHeight,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                bottomLeft: Radius.circular(16),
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
                SizedBox(
                  height: screenHeight / 2,
                  child: Column(
                    children: [
                      const Text(
                        "Chats",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: ColorManager.vanillaPrimary,
                        ),
                      ),
                      if (userChatPages.isNotEmpty)
                        SingleChildScrollView(
                          child: SizedBox(
                            height: screenHeight / 2 - 60,
                            width: screenWidth - 40,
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

                                      selectedSession = sessionsWithChatsSent
                                          .first["sessionId"];

                                      selectedSentIndex = 0;
                                      selectedReceivedIndex = -1;

                                      await addPreviousChats(
                                        userDataId: myUserData!.userDataId,
                                        otherUserDataId:
                                            otherUserData!.userDataId,
                                        sessionId: selectedSession,
                                      );
                                      setState(() {});
                                    },
                                    child: Container(
                                      width: 280,
                                      decoration: BoxDecoration(
                                        color:
                                            selectedPage == userPageNames[index]
                                            ? ColorManager.vanillaPrimary
                                            : Colors.white,
                                        borderRadius: const BorderRadius.all(
                                          Radius.circular(20),
                                        ),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 4.0,
                                          vertical: 8,
                                        ),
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
                                                overflow: TextOverflow.ellipsis,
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
                ),
                SizedBox(
                  height: screenHeight / 2,
                  child: Column(
                    children: [
                      const Text(
                        "Session",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: ColorManager.vanillaPrimary,
                        ),
                      ),
                      Column(
                        children: [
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
                                        userDataId: myUserData!.userDataId,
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
                                            userDataId: myUserData!.userDataId,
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
                                        userDataId: myUserData!.userDataId,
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
                                            userDataId: myUserData!.userDataId,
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
                              height: screenHeight / 2 - 90,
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
                                                    onTap: () async {
                                                      setState(() {
                                                        selectedReceivedIndex =
                                                            -1;
                                                        selectedSentIndex =
                                                            index;
                                                        selectedSession =
                                                            sessionId;
                                                      });

                                                      Map<String, dynamic>
                                                      tempSystemPrompt =
                                                          await NewFirebaseChats.fetchSessionPrompt(
                                                            userDataId:
                                                                myUserData!
                                                                    .userDataId,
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
                                                        userDataId: myUserData!
                                                            .userDataId,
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
                              height: screenHeight / 2 - 90,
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
                                                                  myUserData!
                                                                      .userDataId,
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
                                                              myUserData!
                                                                  .userDataId,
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
                    ],
                  ),
                ),
              ],
            ),
          ),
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
}

class FollowerListItem extends StatefulWidget {
  final String followerId;
  final Set<String> selectedFollowers; // To handle multiple selections
  final Function(String, String) onSelect;

  const FollowerListItem({
    super.key,
    required this.followerId,
    required this.selectedFollowers,
    required this.onSelect,
  });

  @override
  _FollowerListItemState createState() => _FollowerListItemState();
}

class _FollowerListItemState extends State<FollowerListItem> {
  Future<UserData?>? _userDataFuture;

  @override
  void initState() {
    super.initState();
    // Cache the future only once in initState to avoid re-fetching
    _userDataFuture = FirebaseUserData.getUserDataUsingDataId(
      widget.followerId,
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<UserData?>(
      future: _userDataFuture,
      builder: (BuildContext context, AsyncSnapshot<UserData?> snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        } else if (!snapshot.hasData || snapshot.data == null) {
          return const Center(child: Text("UserData not found"));
        }

        final UserData userData = snapshot.data!;
        final bool isSelected = widget.selectedFollowers.contains(
          userData.userName,
        );

        return GestureDetector(
          onTap: () {
            widget.onSelect(userData.userName, userData.userId);
          },
          child: Card(
            color: isSelected ? ColorManager.vanillaPrimary : Colors.white,
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            child: ListTile(
              leading: Container(
                height: 40,
                width: 40,
                padding: const EdgeInsets.all(2.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isSelected
                        ? Colors.white.withOpacity(0.4)
                        : ColorManager.vanillaPrimary,
                    width: 3.0,
                  ),
                ),
                child: CircleAvatar(
                  backgroundImage: NetworkImage(userData.userProfilePic ?? ""),
                ),
              ),
              title: Text(
                "User: ${userData.userName ?? "No user"}",
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                ),
              ),
              subtitle: Text(
                "Tagline: ${userData.tagLine}",
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                ),
              ),
              trailing: Text(
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                ),
                '${DateFormat('dd/MM/yy').format((userData.timeStamp).toDate().toLocal())} : ${DateFormat('HH:mm:ss').format((userData.timeStamp).toDate().toLocal())}',
              ),
            ),
          ),
        );
      },
    );
  }
}
