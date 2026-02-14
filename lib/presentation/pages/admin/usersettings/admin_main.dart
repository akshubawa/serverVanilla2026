import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'dart:html' as html;
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_speed_dial/flutter_speed_dial.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/chats/systemprompts/system_prompt_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/chat/chats/chats_provider.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/domain/providers/admin/admin_provider/firebase_admin.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/domain/providers/user/users/firebase_users.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/mail_widget.dart';
import 'package:servervanilla2026/presentation/pages/admin/usersettings/drawers/admin_username_drawer.dart';
import 'package:servervanilla2026/presentation/pages/admin/usersettings/drawers/admin_username_enddrawer.dart';
import 'package:servervanilla2026/presentation/pages/admin/usersettings/widgets/admin_input.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/add_admin_dialog.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/delete_user_dialog.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/delete_username_dialog.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/send_mail.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/update_admin_user.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/update_username_dialog.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/app_bar.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/custom_button.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/upload_dialog.dart';

import '../../../../domain/models/chats/chat_models/message_type_model.dart';

class AdminMain extends ConsumerStatefulWidget {
  const AdminMain({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AdminMainState();
}

class _AdminMainState extends ConsumerState<AdminMain>
    with TickerProviderStateMixin {
  //view controller
  late final TabController _tabController;

  // adminusername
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
  List<Map<String, dynamic>> userNames = [];
  List<String> userMails = [];
  bool isAdmin = false;
  UserData? myUserData;
  final ScrollController _scrollController = ScrollController();
  bool _showUpArrow = false;
  bool _showDownArrow = true;
  final TextEditingController personaController = TextEditingController();
  final TextEditingController knowledgeBaseController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController backStoryController = TextEditingController();
  final TextEditingController taglineController = TextEditingController();

  //adminusersearches

  String selectedSearchUser = "Not selected";

  //adminchat
  List<ChatUser> botTyping = <ChatUser>[];
  ChatUser myself = ChatUser(id: "1", firstName: "");
  ChatUser bot = ChatUser(id: "2", firstName: "");
  List<ChatMessage> allMessage = <ChatMessage>[];
  final FocusNode _focusNode = FocusNode();

  bool sortByEmailAsc = true;
  bool sortByTimestampAsc = true;
  bool isCopiedLoading = false;

  String selectedUserEmail = "Not selected";
  String selectedPageUser = "Not selected";

  int toggleIndexUser = 5;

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
  TextEditingController dashChatTextController = TextEditingController();

  @override
  void initState() {
    super.initState();
    checkAdmin();
    _tabController = TabController(length: 4, vsync: this);
    _scrollController.addListener(_scrollListener);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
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

  bool isSearch = false;
  bool isMail = false;
  bool isChat = false;
  bool isUser = true;
  int _selectedIndex = 0;
  void _onItemTapped(int index) async {
    switch (index) {
      case 0:
        isUser = true;
        isSearch = false;
        isMail = false;
        isChat = false;
        if (selectedUserName != "") {}

        break;
      case 1:
        isUser = false;
        isSearch = true;
        isMail = false;
        isChat = false;
        if (selectedUserName != "") {}
        break;
      case 2:
        isUser = false;
        isSearch = false;
        isMail = true;
        isChat = false;
        if (selectedUserName != "") {}
        break;
      case 3:
        isUser = false;
        isSearch = false;
        isMail = false;
        isChat = true;
        if (selectedUserName != "") {
          allMessage.clear();
          sessionsWithChatsSent.clear();
          sessionsWithChatsReceived.clear();
          userUsernameData.clear();
          userPageNames.clear();
          selectedUserId = "";
        }
        break;
    }
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    final allUsers = ref.watch(streamAllUsersProvider);
    final search = ref.watch(streamSearchProvider);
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
        body: SingleChildScrollView(
          primary: true,
          child: SizedBox(
            width: screenWidth,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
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

                      userMails = sortedData
                          .map((user) => user['email'] as String)
                          .toList();

                      if (isUser &&
                          selectedUserId.isEmpty &&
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
                          ToggleButtons(
                            isSelected: [
                              _selectedIndex == 0,
                              _selectedIndex == 1,
                              _selectedIndex == 2,
                              _selectedIndex == 3,
                            ],
                            borderRadius: BorderRadius.circular(20),
                            borderColor: ColorManager.white,
                            selectedBorderColor: ColorManager.white,
                            selectedColor: Colors.black,
                            fillColor: ColorManager.white,
                            color: Colors.white,
                            onPressed: _onItemTapped,
                            children: const [
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.0),
                                child: Text("User"),
                              ),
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
                          SizedBox(height: 10),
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
                            height: screenHeight - 260,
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
                if (isUser)
                  Row(
                    children: [
                      SizedBox(
                        width: screenWidth - 840,
                        height: screenHeight - 66,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 16.0),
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
                              SizedBox(height: 20),
                              SingleChildScrollView(
                                child: SizedBox(
                                  width: 500,
                                  // height: screenHeight - 0,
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
                                            String currentUrl =
                                                html.window.location.href;
                                            String trimmedUrl = currentUrl
                                                .substring(
                                                  0,
                                                  currentUrl.length - 5,
                                                );

                                            String shareUrl =
                                                '$trimmedUrl@$selectedUserName';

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
                                                              onUpdateUsername:
                                                                  (
                                                                    newUserName,
                                                                  ) {
                                                                    setState(() {
                                                                      userUsernameData[index] =
                                                                          newUserName;
                                                                    });
                                                                  },
                                                              typeOfUser:
                                                                  typeOfUser,
                                                              currentUserType:
                                                                  myUserData!
                                                                      .userType,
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
                if (isSearch)
                  Row(
                    children: [
                      SizedBox(
                        width: 360,
                        child: SingleChildScrollView(
                          child: SizedBox(
                            height: screenHeight - 10,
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
                                      final selectedUserDataId = userData
                                          .firstWhere(
                                            (data) =>
                                                data.values.first.toString() ==
                                                selectedUserName,
                                          )
                                          .keys
                                          .first;

                                      currentUserDataId = selectedUserDataId;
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
                                                overflow: TextOverflow.ellipsis,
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
                      ),
                      search.when(
                        data: (search) {
                          final filteredSearchingResults = search.where((
                            searchItem,
                          ) {
                            return searchItem["searchingUser"] ==
                                selectedUserName.toLowerCase();
                          }).toList();

                          final Set<String> uniqueSearchedUsers = {};
                          final uniqueFilteredResults = filteredSearchingResults
                              .where((searchItem) {
                                final userName = searchItem["searchedUser"]
                                    .toString();
                                if (uniqueSearchedUsers.contains(userName)) {
                                  return false;
                                } else {
                                  uniqueSearchedUsers.add(userName);
                                  return true;
                                }
                              })
                              .toList();

                          if (selectedSearchUser == "Not selected" &&
                              uniqueFilteredResults.isNotEmpty) {
                            selectedSearchUser =
                                uniqueFilteredResults[0]["searchedUser"]
                                    .toString();
                          }

                          return SingleChildScrollView(
                            child: Column(
                              children: [
                                if (uniqueFilteredResults.isEmpty)
                                  SizedBox(
                                    height: screenHeight / 2 - 50,
                                    width: 240,
                                    child: Center(
                                      child: Text(
                                        "no searched user..",
                                        style: GoogleFonts.raleway(
                                          color: Colors.black,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                if (uniqueFilteredResults.isNotEmpty)
                                  SizedBox(
                                    height: screenHeight / 2 - 10,
                                    width: 240,
                                    child: ListView.builder(
                                      shrinkWrap: true,
                                      itemCount: uniqueFilteredResults.length,
                                      scrollDirection: Axis.vertical,
                                      itemBuilder: (context, index) {
                                        final user =
                                            uniqueFilteredResults[index];
                                        final userName = user["searchedUser"]
                                            .toString();
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 4.0,
                                          ),
                                          child: InkWell(
                                            onTap: () async {
                                              selectedSearchUser = userName;
                                              setState(() {});
                                            },
                                            child: Container(
                                              width: 300,
                                              decoration: BoxDecoration(
                                                color:
                                                    selectedSearchUser ==
                                                        userName
                                                    ? ColorManager
                                                          .vanillaPrimary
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
                                                          selectedSearchUser ==
                                                              userName
                                                          ? Colors.white
                                                          : Colors.black,
                                                    ),
                                                    const SizedBox(width: 10),
                                                    SizedBox(
                                                      width: 189,
                                                      child: Text(
                                                        userName,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style: TextStyle(
                                                          color:
                                                              selectedSearchUser ==
                                                                  userName
                                                              ? Colors.white
                                                              : Colors.black,
                                                        ),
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
                          );
                        },
                        error: (error, stackTrace) =>
                            Text('Error: $error $stackTrace'),
                        loading: () =>
                            const Center(child: CircularProgressIndicator()),
                      ),
                      Container(
                        width: 440,
                        height: screenHeight + 4,
                        decoration: const BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(40),
                            bottomLeft: Radius.circular(40),
                          ),
                          shape: BoxShape.rectangle,
                          color: ColorManager.vanillaPrimary,
                        ),
                        child: search.when(
                          data: (search) {
                            print(
                              "This is selectedsearched $selectedSearchUser",
                            );
                            final filteredSearchResults = search.where((
                              searchItem,
                            ) {
                              return searchItem["searchingUser"]
                                          .toString()
                                          .toLowerCase() ==
                                      selectedUserName.toLowerCase() &&
                                  searchItem["searchedUser"]
                                          .toString()
                                          .toLowerCase() ==
                                      selectedSearchUser.toLowerCase();
                            }).toList();
                            print("Search $filteredSearchResults");
                            return Column(
                              children: [
                                const SizedBox(height: 10),
                                SizedBox(
                                  height: 40,
                                  child: Text(
                                    "Searches",
                                    style: GoogleFonts.raleway(
                                      color: Colors.white,
                                      fontSize: 24,
                                    ),
                                  ),
                                ),
                                if (filteredSearchResults.isEmpty)
                                  SizedBox(
                                    height: screenHeight - 50,
                                    child: Center(
                                      child: Text(
                                        "no searches yet..",
                                        style: GoogleFonts.raleway(
                                          color: Colors.white,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                  ),
                                if (filteredSearchResults.isNotEmpty)
                                  SizedBox(
                                    width: 500,
                                    height: screenHeight - 60,
                                    child: ListView.builder(
                                      itemCount: filteredSearchResults.length,
                                      shrinkWrap: true,
                                      itemBuilder: (context, index) {
                                        final email =
                                            filteredSearchResults[index]["searchingUser"];
                                        final phone =
                                            filteredSearchResults[index]["searchingUser"];
                                        final searchedText =
                                            filteredSearchResults[index]["searchedText"];
                                        final userId =
                                            filteredSearchResults[index]["searchedUser"];
                                        final Timestamp timeStamp =
                                            filteredSearchResults[index]["timeStamp"];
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
                                                    MainAxisAlignment
                                                        .spaceAround,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Container(
                                                    height: 80,
                                                    decoration: BoxDecoration(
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
                                                      child: Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceAround,
                                                        children: [
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .center,
                                                            children: [
                                                              Row(
                                                                children: [
                                                                  const Padding(
                                                                    padding:
                                                                        EdgeInsets.only(
                                                                          right:
                                                                              10,
                                                                        ),
                                                                    child: Icon(
                                                                      Icons
                                                                          .search,
                                                                      size: 14,
                                                                      color: Colors
                                                                          .white,
                                                                    ),
                                                                  ),
                                                                  SizedBox(
                                                                    width: 340,
                                                                    child: Text(
                                                                      searchedText,
                                                                      overflow:
                                                                          TextOverflow
                                                                              .ellipsis,
                                                                      style: const TextStyle(
                                                                        color: Colors
                                                                            .white,
                                                                      ),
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
                                                                CrossAxisAlignment
                                                                    .center,
                                                            children: [
                                                              const Padding(
                                                                padding:
                                                                    EdgeInsets.only(
                                                                      right: 10,
                                                                    ),
                                                                child: Icon(
                                                                  IconlyLight
                                                                      .calendar,
                                                                  color: Colors
                                                                      .white,
                                                                  size: 14,
                                                                ),
                                                              ),
                                                              Text(
                                                                formattedDate,
                                                                style: const TextStyle(
                                                                  fontSize: 12,
                                                                  color: Colors
                                                                      .white,
                                                                ),
                                                              ),
                                                              const Padding(
                                                                padding:
                                                                    EdgeInsets.only(
                                                                      right: 10,
                                                                    ),
                                                                child: Icon(
                                                                  IconlyLight
                                                                      .timeCircle,
                                                                  size: 14,
                                                                  color: Colors
                                                                      .white,
                                                                ),
                                                              ),
                                                              Text(
                                                                formattedTime,
                                                                style: const TextStyle(
                                                                  fontSize: 12,
                                                                  color: Colors
                                                                      .white,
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
                            );
                          },
                          error: (error, stackTrace) =>
                              Text('Error: $error $stackTrace'),
                          loading: () =>
                              const Center(child: CircularProgressIndicator()),
                        ),
                      ),
                    ],
                  ),
                if (isMail)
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
                          width: screenWidth - 400,
                          child: const Center(child: Text("No email sent yet")),
                        );
                      } else {
                        return SizedBox(
                          width: screenWidth - 400,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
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
                                        horizontal: 16,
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
                if (isChat)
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
                                    selectedUserName = userUsernameData[index];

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
                                      await fetchPages(myUserData!.userDataId);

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
                                        selectedSession = sessionsWithChatsSent
                                            .first["sessionId"];

                                        print(
                                          "After bot chat 2 session : $selectedSession",
                                        );

                                        await addPreviousChats(
                                          userDataId: myUserData!.userDataId,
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
                                        print(
                                          "After bot chat 3 session : $selectedSession",
                                        );

                                        await addPreviousChats(
                                          userDataId: myUserData!.userDataId,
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
                                              overflow: TextOverflow.ellipsis,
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
                                      } else {
                                        selectedSession =
                                            sessionsWithChatsReceived
                                                .first["sessionId"];

                                        selectedSentIndex = -1;
                                        selectedReceivedIndex = 0;

                                        await addPreviousChats(
                                          userDataId: myUserData!.userDataId,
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
                                            selectedPage == userPageNames[index]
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
                if (isChat)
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
                                  selectedSession =
                                      sessionsWithChatsSent.first["sessionId"];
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
                                  isBackStory = tempSystemPrompt["isBackStory"];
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
                                  selectedSession = sessionsWithChatsReceived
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
                                  isBackStory = tempSystemPrompt["isBackStory"];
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
                                            padding: const EdgeInsets.all(8.0),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    const BorderRadius.all(
                                                      Radius.circular(10),
                                                    ),
                                                border: Border.all(
                                                  color:
                                                      selectedSentIndex == index
                                                      ? ColorManager
                                                            .vanillaPrimary
                                                      : ColorManager
                                                            .vanillaTextColor
                                                            .withOpacity(0.1),
                                                ),
                                                color:
                                                    selectedSentIndex == index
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
                                                    selectedReceivedIndex = -1;
                                                    selectedSentIndex = index;
                                                    selectedSession = sessionId;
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
                                                    userDataId: myUserDataId,
                                                    otherUserDataId:
                                                        selectedPageId,
                                                    sessionId: selectedSession,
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
                                                          ? ColorManager.white
                                                          : Colors.black,
                                                    ),
                                                  ),
                                                ),
                                                tileColor:
                                                    selectedSentIndex == index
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
                                                                ? Colors.white
                                                                : Colors.black,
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
                                    itemCount: sessionsWithChatsReceived.length,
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
                                                              .withOpacity(0.1),
                                                  ),
                                                  color:
                                                      selectedReceivedIndex ==
                                                          index
                                                      ? ColorManager
                                                            .vanillaPrimary
                                                      : ColorManager
                                                            .vanillaTextColor
                                                            .withOpacity(0.1),
                                                ),
                                                child: ListTile(
                                                  onTap: () async {
                                                    setState(() {
                                                      selectedReceivedIndex =
                                                          index;
                                                      selectedSentIndex = -1;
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
                                                      userDataId: myUserDataId,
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
                                                                  ? Colors.white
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
                if (isChat)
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
                                      color: ColorManager.vanillaLightTextColor,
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
                                  color: ColorManager.sourcingLight.withOpacity(
                                    0.6,
                                  ),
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

                        avatarBuilder: (p0, onPressAvatar, onLongPressAvatar) {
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
        ),
        floatingActionButton: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (_showUpArrow && isUser)
              FloatingActionButton(
                heroTag: "scrollUp",
                onPressed: _scrollUp,
                backgroundColor: ColorManager.vanillaSecondry,
                child: const Icon(Icons.arrow_upward),
              ),
            const SizedBox(height: 8),
            if (_showDownArrow && isUser)
              FloatingActionButton(
                heroTag: "scrollDown",
                onPressed: _scrollDown,
                backgroundColor: ColorManager.vanillaSecondry,
                child: const Icon(Icons.arrow_downward),
              ),
            const SizedBox(height: 16),
            if (isMail)
              SpeedDial(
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
                        builder: (context) => SendMailDialog(emails: userMails),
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
            if (isUser)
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

  void _scrollListener() {
    setState(() {
      _showUpArrow = _scrollController.offset > 0;

      _showDownArrow =
          _scrollController.offset < _scrollController.position.maxScrollExtent;
    });
  }

  void _scrollUp() {
    _scrollController.animateTo(
      _scrollController.offset - 100,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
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
        if (isChat) {
          try {
            allMessage.clear();
            sessionsWithChatsSent.clear();
            sessionsWithChatsReceived.clear();

            setState(() {});
            myUserDataId = myUserData!.userDataId;

            myself = ChatUser(
              id: "1",
              firstName: myUserData!.userName,
              profileImage: myUserData!.userProfilePic,
            );
            await fetchPages(myUserData!.userDataId);

            selectedPageId = userChatPages.first["userDataId"];
            selectedPage = userChatPages.first["userName"];

            await fetchSessions(selectedPageId: selectedPageId);

            otherUserData = await FirebaseUserData.getUserDataUsingDataId(
              selectedPageId,
            );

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

              print("This is selected Session $selectedSession");

              await addPreviousChats(
                userDataId: myUserData!.userDataId,
                otherUserDataId: otherUserData!.userDataId,
                sessionId: selectedSession,
              );
              selectedSentIndex = 0;
              selectedReceivedIndex = -1;
            } else {
              selectedSession = sessionsWithChatsReceived.first["sessionId"];

              print("This is selected Session received $selectedSession");
              await addPreviousChats(
                userDataId: myUserData!.userDataId,
                otherUserDataId: otherUserData!.userDataId,
                sessionId: selectedSession,
              );
              selectedSentIndex = -1;
              selectedReceivedIndex = 0;
            }
            print("After previous chat");
          } catch (e) {
            print("This error ${e.toString()}");
          }
        }
      }
    } catch (e) {
      print("Error selecting user: ${e.toString()}");
    }
    setState(() {});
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

  // Future<void> addPreviousChats({
  //   required String userDataId,
  //   required String otherUserDataId,
  //   required String sessionId,
  // }) async {
  //   final userChat = await ref.read(
  //     getNewFutureChatsProvider(
  //       otherUserDataId: otherUserDataId,
  //       isSent: isSent,
  //       userId: userDataId,
  //       // userDataId: userDataId,
  //       sessionId: sessionId,
  //     ).future,
  //   );

  //   print("Previous chat 2");

  //   allMessage.clear();

  //   currentUserChats = userChat;
  //   currentUserChats.sort((a, b) => a["timeStamp"].compareTo(b["timeStamp"]));

  //   print("Previous chat 3 $userChat");
  //   // print("This the last chatId $lastChatUserInput");
  //   for (final Map<String, dynamic> chats in userChat) {
  //     print("This are chats $chats");
  //     final Timestamp timeStamp = chats["timeStamp"] ?? Timestamp.now();
  //     final DateTime time = timeStamp.toDate();
  //     RegExp regExp = RegExp(r'\{.*?\}');

  //     // Find all matches in the input string
  //     Iterable<Match> matches = regExp.allMatches(chats["appResponse"]);

  //     // List to hold the parsed key-value pairs
  //     List<Map<String, dynamic>> keyValuePairs = [];
  //     print("Previous chat 5");
  //     for (Match match in matches) {
  //       String jsonString = match.group(0)!;
  //       Map<String, dynamic> jsonObject = jsonDecode(jsonString);
  //       keyValuePairs.add(jsonObject);
  //     }
  //     print("Previous chat 4");
  //     if (isSent) {
  //       if (lastChatUserInput.isEmpty) {
  //         if (chats["appResponse"] != "") {
  //           if (chats["appResponse"].contains('{"generatedType":"image"}')) {
  //             String cleanedInput =
  //                 chats["appResponse"].replaceAllMapped(regExp, (match) {
  //               String jsonString = match.group(0)!;
  //               Map<String, dynamic> jsonObject = jsonDecode(jsonString);
  //               keyValuePairs.add(jsonObject);
  //               return ""; // Replace with empty string
  //             });
  //             allMessage.insert(
  //               0,
  //               ChatMessage(
  //                   user: bot,
  //                   text: cleanedInput,
  //                   createdAt: time,
  //                   medias: [
  //                     ChatMedia(
  //                         url: keyValuePairs[0]["generatedUrl"],
  //                         fileName: "",
  //                         type: messageType(
  //                             messageType: keyValuePairs[1]["generatedType"]))
  //                   ],
  //                   status: MessageStatus.read),
  //             );
  //           } else {
  //             allMessage.insert(
  //               0,
  //               ChatMessage(
  //                   user: myself,
  //                   text: chats["appResponse"] ?? "Response didn't load",
  //                   createdAt: time,
  //                   medias: [],
  //                   status: MessageStatus.read),
  //             );
  //           }
  //         }

  //         if (chats["userInput"] != "") {
  //           if (chats["messageType"] != "text") {
  //             allMessage.insert(
  //               0,
  //               ChatMessage(
  //                 user: bot,
  //                 // text: chats["userInput"] ?? "Prompt Loading",
  //                 createdAt: time,
  //                 medias: [
  //                   ChatMedia(
  //                     url: chats["userInput"],
  //                     fileName: "",
  //                     type: messageType(messageType: chats["messageType"]),
  //                   )
  //                 ],
  //                 status: MessageStatus.read,
  //               ),
  //             );
  //           } else {
  //             allMessage.insert(
  //               0,
  //               ChatMessage(
  //                 user: bot,
  //                 text: chats["userInput"] ?? "Prompt Loading",
  //                 createdAt: time,
  //                 status: MessageStatus.read,
  //               ),
  //             );
  //           }
  //         }
  //       } else {
  //         if (chats["userInput"] != "") {
  //           if (chats["messageType"] != "text") {
  //             allMessage.insert(
  //               0,
  //               ChatMessage(
  //                 user: myself,
  //                 // text: chats["userInput"] ?? "Prompt Loading",
  //                 medias: [
  //                   ChatMedia(
  //                     url: chats["userInput"],
  //                     fileName: "",
  //                     type: messageType(messageType: chats["messageType"]),
  //                   )
  //                 ],
  //                 createdAt: time,
  //                 status: MessageStatus.read,
  //               ),
  //             );
  //           } else {
  //             allMessage.insert(
  //               0,
  //               ChatMessage(
  //                 user: myself,
  //                 text: chats["userInput"] ?? "Prompt Loading",
  //                 createdAt: time,
  //                 status: MessageStatus.read,
  //               ),
  //             );
  //           }
  //         }

  //         if (chats["appResponse"].contains('{"generatedType":"image"}')) {
  //           String cleanedInput =
  //               chats["appResponse"].replaceAllMapped(regExp, (match) {
  //             String jsonString = match.group(0)!;
  //             Map<String, dynamic> jsonObject = jsonDecode(jsonString);
  //             keyValuePairs.add(jsonObject);
  //             return ""; // Replace with empty string
  //           });
  //           allMessage.insert(
  //             0,
  //             ChatMessage(
  //                 user: bot,
  //                 text: cleanedInput,
  //                 createdAt: time,
  //                 medias: [
  //                   ChatMedia(
  //                       url: keyValuePairs[0]["generatedUrl"],
  //                       fileName: "",
  //                       type: messageType(
  //                           messageType: keyValuePairs[1]["generatedType"]))
  //                 ],
  //                 status: MessageStatus.read),
  //           );
  //         } else {
  //           allMessage.insert(
  //             0,
  //             ChatMessage(
  //                 user: bot,
  //                 text: chats["appResponse"] ?? "Response didn't load",
  //                 createdAt: time,
  //                 status: MessageStatus.read),
  //           );
  //         }
  //       }

  //       // }
  //     } else {
  //       if (lastChatUserInput.isEmpty) {
  //         if (chats["appResponse"] != "") {
  //           if (chats["appResponse"].contains('{"generatedType":"image"}')) {
  //             String cleanedInput =
  //                 chats["appResponse"].replaceAllMapped(regExp, (match) {
  //               String jsonString = match.group(0)!;
  //               Map<String, dynamic> jsonObject = jsonDecode(jsonString);
  //               keyValuePairs.add(jsonObject);
  //               return ""; // Replace with empty string
  //             });
  //             allMessage.insert(
  //               0,
  //               ChatMessage(
  //                   user: bot,
  //                   text: cleanedInput,
  //                   createdAt: time,
  //                   medias: [
  //                     ChatMedia(
  //                         url: keyValuePairs[0]["generatedUrl"],
  //                         fileName: "",
  //                         type: messageType(
  //                             messageType: keyValuePairs[1]["generatedType"]))
  //                   ],
  //                   status: MessageStatus.read),
  //             );
  //           } else {
  //             allMessage.insert(
  //               0,
  //               ChatMessage(
  //                   user: bot,
  //                   text: chats["appResponse"] ?? "Response didn't load",
  //                   createdAt: time,
  //                   status: MessageStatus.read),
  //             );
  //           }
  //         }
  //         if (chats["userInput"] != "") {
  //           if (chats["messageType"] != "text") {
  //             allMessage.insert(
  //               0,
  //               ChatMessage(
  //                 user: myself,
  //                 // text: chats["userInput"] ?? "Prompt Loading",
  //                 medias: [
  //                   ChatMedia(
  //                     url: chats["userInput"],
  //                     fileName: "",
  //                     type: messageType(messageType: chats["messageType"]),
  //                   )
  //                 ],
  //                 createdAt: time,
  //                 status: MessageStatus.read,
  //               ),
  //             );
  //           } else {
  //             allMessage.insert(
  //               0,
  //               ChatMessage(
  //                 user: myself,
  //                 text: chats["userInput"] ?? "Prompt Loading",
  //                 createdAt: time,
  //                 status: MessageStatus.read,
  //               ),
  //             );
  //           }
  //         }
  //       } else {
  //         if (chats["userInput"] != "") {
  //           if (chats["messageType"] != "text") {
  //             allMessage.insert(
  //               0,
  //               ChatMessage(
  //                 user: bot,
  //                 // text: chats["userInput"] ?? "Prompt Loading",
  //                 medias: [
  //                   ChatMedia(
  //                     url: chats["userInput"],
  //                     fileName: "",
  //                     type: messageType(messageType: chats["messageType"]),
  //                   )
  //                 ],
  //                 createdAt: time,
  //                 status: MessageStatus.read,
  //               ),
  //             );
  //           } else {
  //             allMessage.insert(
  //               0,
  //               ChatMessage(
  //                 user: bot,
  //                 text: chats["userInput"] ?? "Prompt Loading",
  //                 createdAt: time,
  //                 status: MessageStatus.read,
  //               ),
  //             );
  //           }
  //         }
  //         if (chats["appResponse"] != "") {
  //           if (chats["appResponse"].contains('{"generatedType":"image"}')) {
  //             String cleanedInput =
  //                 chats["appResponse"].replaceAllMapped(regExp, (match) {
  //               String jsonString = match.group(0)!;
  //               Map<String, dynamic> jsonObject = jsonDecode(jsonString);
  //               keyValuePairs.add(jsonObject);
  //               return ""; // Replace with empty string
  //             });
  //             allMessage.insert(
  //               0,
  //               ChatMessage(
  //                   user: myself,
  //                   text: cleanedInput,
  //                   createdAt: time,
  //                   medias: [
  //                     ChatMedia(
  //                         url: keyValuePairs[0]["generatedUrl"],
  //                         fileName: "",
  //                         type: messageType(
  //                             messageType: keyValuePairs[1]["generatedType"]))
  //                   ],
  //                   status: MessageStatus.read),
  //             );
  //           } else {
  //             allMessage.insert(
  //               0,
  //               ChatMessage(
  //                   user: myself,
  //                   text: chats["appResponse"] ?? "Response didn't load",
  //                   createdAt: time,
  //                   status: MessageStatus.read),
  //             );
  //           }
  //         }
  //       }
  //     }
  //   }
  //   // print("This are all chats ${currentUserChats}");
  // }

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
