import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:popover/popover.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
// import 'package:servervanilla2026/domain/models/chat/chat_message.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/chat/chats/chats_provider.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/presentation/pages/admin/dataedit/widgets/delete_chat.dart';
import 'package:servervanilla2026/presentation/pages/admin/dataedit/widgets/delete_session.dart';
import 'package:servervanilla2026/presentation/pages/admin/dataedit/widgets/edit_chats_userdata.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/custom_button.dart';

class DataEditChats extends ConsumerStatefulWidget {
  const DataEditChats({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _DataEditChatsState();
}

class _DataEditChatsState extends ConsumerState<DataEditChats> {
  final ScrollController _scrollController3 = ScrollController();
  final ScrollController _scrollControllerChat = ScrollController();
  bool isAdmin = false;

  List<String> userNamesChat = [];
  List<String> pageNamesChat = [];
  List<String> userChatDataIds = [];
  List<String> pageChatDataIds = [];
  List<Map<String, dynamic>> userDataDetails = [];
  List<Map<String, dynamic>> userChatDetails = [];
  String? selectedChatUserName = "Not selected";
  String? selectedChatUserDataId = "Not selected";

  bool _showUpArrow3 = false;
  bool _showDownArrow3 = true;

  // chat users section

  bool isSent = true;

  String selectedSession = "";
  int selectedSentIndex = -1;
  int selectedReceivedIndex = -1;

  // My userDataId
  String myUserDataId = "";

  // switch users in chats (Future feature)
  List<Map<String, String>> usersDataList = [];

  // my userData
  // UserData? myUserData;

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
  String? selectedChatUserPage = "Not selected";
  String selectedPageId = "Not selected";

  // current pages all the session
  List<Map<String, dynamic>> sessionsWithChatsReceived = [];

  // needed for rating an userChat
  List<Map<String, dynamic>> currentUserChats = [];

  String lastChatId = "";

  List<Map<String, dynamic>> sessionsWithChatsSent = [];

  List<Map<String, dynamic>> userChatSession = [];

  ChatUser myself = ChatUser(id: "1", firstName: "");
  ChatUser bot = ChatUser(id: "2", firstName: "");
  List<ChatUser> botTyping = <ChatUser>[];
  List<ChatMessage> allMessage = <ChatMessage>[];

  @override
  void initState() {
    super.initState();
    checkAdmin();
    _fetchChatData();
    _scrollController3.addListener(_scrollListener3);
  }

  Future<void> _fetchChatData() async {
    try {
      CollectionReference userDataCollection = FirebaseFirestore.instance
          .collection('userChats');
      QuerySnapshot querySnapshot = await userDataCollection.get();

      setState(() {
        userChatDetails = querySnapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          final userDataId =
              data['userDataId'] ??
              ''; // Provide a default empty string if null
          final userName =
              data['userName'] ?? ''; // Provide a default empty string if null

          return {'userDataId': userDataId, 'userName': userName};
        }).toList();

        // Filter out users with empty or null user names
        userNamesChat = userChatDetails
            .map((user) => user['userName'] as String)
            .where((name) => name.isNotEmpty) // Filter out empty names
            .toList()
            .toSet()
            .toList();

        // Similarly, filter out users with empty or null userDataId
        // userDataIdChat = userChatDetails
        //     .map((user) => user['userDataId'] as String)
        //     .where((id) => id.isNotEmpty) // Filter out empty IDs
        //     .toList();
      });
    } catch (e) {
      print('Error fetching user data: $e');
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

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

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
                    // borderRadius: BorderRadius.only(
                    //     topRight: Radius.circular(40),
                    //     bottomRight: Radius.circular(40)),
                    shape: BoxShape.rectangle,
                    // color: ColorManager.vanillaPrimary,
                  ),
                  child: Stack(
                    children: [
                      Column(
                        children: [
                          const SizedBox(height: 40),
                          // Center(
                          //   child: Text(
                          //     "UserData Inconsistency",
                          //     style: TextStyle(fontSize: 24, color: Colors.black),
                          //   ),
                          // ),
                          // SizedBox(
                          //   height: 40,
                          // ),
                          const Center(
                            child: Text(
                              "UserChats Collection",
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
                            items: userNamesChat,
                            dropdownDecoratorProps:
                                const DropDownDecoratorProps(
                                  dropdownSearchDecoration: InputDecoration(
                                    labelText: "Select chat user",
                                    hintText: "Search user",
                                  ),
                                ),
                            onChanged: (selectedName) async {
                              userChatDataIds.clear();
                              userPageNames.clear();
                              sessionsWithChatsSent.clear();
                              sessionsWithChatsReceived.clear();
                              selectedChatUserPage = "Not selected";
                              selectedPageId = "Not selected";
                              setState(() {});
                              final temporary = userChatDetails
                                  .where(
                                    (user) => user['userName'] == selectedName,
                                  )
                                  .toList();

                              userChatDataIds = temporary
                                  .map((user) => user['userDataId'] as String)
                                  .toList();

                              print("This are chatUserDataId $userChatDataIds");

                              setState(() {});

                              // selectedChatUserDataId =

                              selectedChatUserName = selectedName;
                              selectedChatUserDataId = userChatDataIds.first;
                              // myUserData =
                              //     await FirebaseUserData.getUserNameAdminData(
                              //         userName: selectedChatUserName!,
                              //         userDataId: selectedChatUserDataId!);
                              await fetchPages(selectedChatUserDataId!);
                              myUserDataId = userChatDataIds.first;

                              setState(() {});
                            },
                            selectedItem: selectedChatUserName,
                          ),

                          DropdownSearch<String>(
                            popupProps: const PopupProps.menu(
                              showSearchBox: true,
                              searchFieldProps: TextFieldProps(),
                              showSelectedItems: true,
                            ),
                            items: userChatDataIds,
                            dropdownDecoratorProps:
                                const DropDownDecoratorProps(
                                  dropdownSearchDecoration: InputDecoration(
                                    labelText: "Select UserDataId",
                                    hintText: "Search user",
                                  ),
                                ),
                            onChanged: (selectedUserChatId) async {
                              userPageNames.clear();
                              selectedChatUserPage = "Not selected";
                              sessionsWithChatsSent.clear();
                              sessionsWithChatsReceived.clear();
                              // myUserData =
                              //     await FirebaseUserData.getUserNameAdminData(
                              //         userName: selectedChatUserName!,
                              //         userDataId: selectedUserChatId!);
                              // myUserDataId = myUserData!.userDataId;

                              await fetchPages(selectedUserChatId!);

                              selectedChatUserDataId = selectedUserChatId;

                              setState(() {});
                            },
                            selectedItem: selectedChatUserDataId,
                          ),

                          DropdownSearch<String>(
                            popupProps: const PopupProps.menu(
                              showSearchBox: true,
                              searchFieldProps: TextFieldProps(),
                              showSelectedItems: true,
                            ),
                            items: userPageNames,
                            dropdownDecoratorProps:
                                const DropDownDecoratorProps(
                                  dropdownSearchDecoration: InputDecoration(
                                    labelText: "Select Other Chat user",
                                    hintText: "Search user",
                                  ),
                                ),
                            onChanged: (selectedUserChatPageName) async {
                              // // await ref.read(
                              // //     getUserNamesDataProvider(userName: userName ?? "")
                              // // .future);
                              // selectedChatUserPage = selectedUserChatPageName;
                              // if (otherUserData != null) {
                              //   selectedPageId = otherUserData!.pageId;
                              // }
                              // setState(() {});
                              final temporary = userChatPages
                                  .where(
                                    (user) =>
                                        user['userName'] ==
                                        selectedUserChatPageName,
                                  )
                                  .toList();

                              pageChatDataIds = temporary
                                  .map((user) => user['userDataId'] as String)
                                  .toList();

                              selectedPage = selectedUserChatPageName;
                              selectedPageId = pageChatDataIds.first;
                              setState(() {});
                              print("selected page $selectedPage");
                              allMessage.clear();

                              print("Before session ");
                              await fetchSessions(isSent);

                              setState(() {});

                              selectedSession =
                                  sessionsWithChatsSent.first["sessionId"];

                              selectedSentIndex = 0;
                              selectedReceivedIndex = -1;

                              print("after selected session ");

                              await addPreviousChats(
                                userDataId: myUserDataId,
                                pageId: selectedPageId,
                                sessionId: selectedSession,
                              );

                              print("after previous chats ");
                              setState(() {});
                            },
                            selectedItem: selectedChatUserPage,
                          ),

                          DropdownSearch<String>(
                            popupProps: const PopupProps.menu(
                              showSearchBox: true,
                              searchFieldProps: TextFieldProps(),
                              showSelectedItems: true,
                            ),
                            items: pageChatDataIds,
                            dropdownDecoratorProps:
                                const DropDownDecoratorProps(
                                  dropdownSearchDecoration: InputDecoration(
                                    labelText: "Select Other Chat user Id",
                                    hintText: "Search user",
                                  ),
                                ),
                            onChanged: (selectedUserChatPageName) async {
                              setState(() {});
                            },
                            selectedItem: selectedPageId,
                          ),
                          const SizedBox(height: 40),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              CustomButton(
                                text: "Change UserDataId",
                                bgColor: ColorManager.vanillaPrimary,
                                width: 180,
                                height: 40,
                                onPressed: () async {
                                  if (selectedChatUserName == "Not selected" ||
                                      selectedChatUserDataId ==
                                          "Not selected") {
                                    if (selectedChatUserName ==
                                        "Not selected") {
                                      CustomToast.failureToast(
                                        context,
                                        "Select ChatUsername",
                                        "To procced ahead",
                                      );
                                    }
                                    if (selectedChatUserDataId ==
                                        "Not selected") {
                                      CustomToast.failureToast(
                                        context,
                                        "Select ChatUserId to procced",
                                        "To procced ahead",
                                      );
                                    }
                                  } else {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return EditChatUserDataId(
                                          onAdd: (userDataId, userName) async {
                                            selectedChatUserName =
                                                "Not selected";
                                            selectedChatUserDataId =
                                                "Not selected";
                                            selectedChatUserPage =
                                                "Not selected";
                                            userChatsNames.clear();
                                            userChatDataIds.clear();
                                            userPageNames.clear();
                                            sessionsWithChatsSent.clear();
                                            sessionsWithChatsReceived.clear();
                                            _fetchChatData();
                                            setState(() {});
                                          },
                                          dataEditUserDataId:
                                              selectedChatUserDataId!,
                                        );
                                      },
                                    );
                                  }
                                },
                                textColor: Colors.white,
                              ),
                              CustomButton(
                                text: "Delete chat",
                                bgColor: ColorManager.alertColor,
                                width: 180,
                                height: 40,
                                onPressed: () async {
                                  if (selectedChatUserName == "Not selected" ||
                                      selectedChatUserDataId ==
                                          "Not selected") {
                                    if (selectedChatUserName ==
                                        "Not selected") {
                                      CustomToast.failureToast(
                                        context,
                                        "Select ChatUsername",
                                        "To procced ahead",
                                      );
                                    }
                                    if (selectedChatUserDataId ==
                                        "Not selected") {
                                      CustomToast.failureToast(
                                        context,
                                        "Select ChatUserId to procced",
                                        "To procced ahead",
                                      );
                                    }
                                  } else {
                                    // CustomToast.successToast(
                                    //     context, "Coming soon...", "");
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return DeleteChat(
                                          chatUsername: selectedChatUserName!,
                                          onAdd: () {
                                            selectedChatUserName =
                                                "Not selected";
                                            selectedChatUserDataId =
                                                "Not selected";
                                            selectedChatUserPage =
                                                "Not selected";
                                            userChatsNames.clear();
                                            userChatDataIds.clear();
                                            userPageNames.clear();
                                            sessionsWithChatsSent.clear();
                                            sessionsWithChatsReceived.clear();
                                            _fetchChatData();
                                          },
                                          userDataId: selectedChatUserDataId!,
                                          pageId: selectedPageId,
                                        );
                                      },
                                    );
                                  }
                                },
                                textColor: Colors.white,
                              ),
                            ],
                          ),
                          const SizedBox(height: 40),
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
                                    await fetchSessions(isSent);
                                    if (sessionsWithChatsSent.isNotEmpty) {
                                      await addPreviousChats(
                                        userDataId: selectedChatUserDataId!,
                                        pageId: selectedPageId,
                                        sessionId: sessionsWithChatsSent
                                            .first["sessionId"],
                                      );
                                      selectedSession = sessionsWithChatsSent
                                          .first["sessionId"];
                                    }
                                    selectedSentIndex = 0;
                                    selectedReceivedIndex = -1;

                                    setState(() {});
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
                                    await fetchSessions(isSent);
                                    if (sessionsWithChatsReceived.isNotEmpty) {
                                      await addPreviousChats(
                                        userDataId: selectedChatUserDataId!,
                                        pageId: selectedPageId,
                                        sessionId: sessionsWithChatsReceived
                                            .first["sessionId"],
                                      );
                                      selectedSession =
                                          sessionsWithChatsReceived
                                              .first["sessionId"];
                                    }
                                    selectedSentIndex = -1;
                                    selectedReceivedIndex = 0;

                                    setState(() {});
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

                          if (isSent)
                            SizedBox(
                              height: screenHeight - 362 - 80 - 56,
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
                                                      print(
                                                        "Tapped on session",
                                                      );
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

                                                      print(
                                                        "After tapped on session",
                                                      );

                                                      // Map<String, dynamic>
                                                      //     tempSystemPrompt =
                                                      //     await FirebaseChats
                                                      //         .fetchSessionPrompt(
                                                      //   userDataId:
                                                      //       myUserDataId,
                                                      //   pageId: selectedPageId,
                                                      //   sessionId:
                                                      //       selectedSession,
                                                      // );

                                                      // systemPrompt =
                                                      //     tempSystemPrompt[
                                                      //         "system_prompt"];
                                                      // isBackStory =
                                                      //     tempSystemPrompt[
                                                      //         "isBackStory"];
                                                      print(
                                                        "before selecting session ${selectedChatUserDataId!}, $selectedPageId, $selectedSession",
                                                      );

                                                      await addPreviousChats(
                                                        userDataId:
                                                            selectedChatUserDataId!,
                                                        pageId: selectedPageId,
                                                        sessionId: sessionId,
                                                      );

                                                      print(
                                                        "after selecting session",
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
                                                          Builder(
                                                            builder: (context) {
                                                              return InkWell(
                                                                onTap: () {
                                                                  showPopover(
                                                                    context:
                                                                        context,
                                                                    radius: 12,
                                                                    backgroundColor:
                                                                        Colors
                                                                            .white,
                                                                    bodyBuilder: (context) {
                                                                      return Column(
                                                                        children: [
                                                                          InkWell(
                                                                            onTap: () {
                                                                              showDialog(
                                                                                context: context,
                                                                                builder:
                                                                                    (
                                                                                      context,
                                                                                    ) => DeleteSessionDialog(
                                                                                      sessionText: sessionPrompt,
                                                                                      sessionTime: getTimestamp(
                                                                                        sessionTime,
                                                                                      ),
                                                                                      onDelete: () async {
                                                                                        await NewFirebaseChats.markSessionAsDeleted(
                                                                                          userDataId: myUserDataId,
                                                                                          otherUserDataId: selectedPageId,
                                                                                          sessionId: sessionId,
                                                                                        );

                                                                                        // await FirebaseChats.markSessionAsDeleted(userDataId: otherUserData!.userDataId, pageId: myUserData!.pageId, sessionId: sessionId);

                                                                                        await fetchSessions(
                                                                                          isSent,
                                                                                        );

                                                                                        final selectedUser = userChatPages.firstWhere(
                                                                                          (
                                                                                            user,
                                                                                          ) =>
                                                                                              user['userName'] ==
                                                                                              otherUserData!.userName,
                                                                                          orElse: () => {},
                                                                                        );

                                                                                        setState(
                                                                                          () {
                                                                                            selectedPageId = selectedUser["userDataId"];

                                                                                            selectedSession = sessionsWithChatsSent.first["sessionId"];

                                                                                            // selectedSessionTimeStamp = sessionsWithChatsSent.first["timeStamp"] as Timestamp;

                                                                                            selectedSentIndex = 0;
                                                                                            selectedReceivedIndex = -1;
                                                                                          },
                                                                                        );
                                                                                        await addPreviousChats(
                                                                                          userDataId: myUserDataId,
                                                                                          pageId: selectedUser["userDataId"],
                                                                                          sessionId: selectedSession,
                                                                                        );

                                                                                        Navigator.of(
                                                                                          context,
                                                                                        ).pop();
                                                                                        Navigator.of(
                                                                                          context,
                                                                                        ).pop();

                                                                                        CustomToast.successToast(
                                                                                          context,
                                                                                          "Session Deleted",
                                                                                          "We have successfuly deleted your session!",
                                                                                        );
                                                                                        setState(
                                                                                          () {},
                                                                                        );
                                                                                      },
                                                                                    ),
                                                                              );
                                                                            },
                                                                            child: const SizedBox(
                                                                              height: 50,
                                                                              width: 140,
                                                                              child: Column(
                                                                                mainAxisAlignment: MainAxisAlignment.spaceAround,
                                                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                                                children: [
                                                                                  SizedBox(
                                                                                    width: 100,
                                                                                    child: Row(
                                                                                      // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                                                      crossAxisAlignment: CrossAxisAlignment.start,
                                                                                      children: [
                                                                                        Icon(
                                                                                          IconlyLight.delete,
                                                                                          color: Colors.red,
                                                                                        ),
                                                                                        SizedBox(
                                                                                          width: 10,
                                                                                        ),
                                                                                        Text(
                                                                                          "Delete",
                                                                                          textAlign: TextAlign.left,
                                                                                          style: TextStyle(
                                                                                            color: ColorManager.vanillaLightTextColor,
                                                                                            fontWeight: FontWeight.w400,
                                                                                          ),
                                                                                        ),
                                                                                      ],
                                                                                    ),
                                                                                  ),
                                                                                ],
                                                                              ),
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      );
                                                                    },
                                                                    onPop: () =>
                                                                        print(
                                                                          'Popover was popped!',
                                                                        ),
                                                                    direction:
                                                                        PopoverDirection
                                                                            .bottom,
                                                                    width: 140,
                                                                    height: 50,
                                                                    arrowHeight:
                                                                        15,
                                                                    arrowWidth:
                                                                        30,
                                                                  );
                                                                },
                                                                child: const Icon(
                                                                  Icons
                                                                      .more_horiz_outlined,
                                                                  color: Colors
                                                                      .white,
                                                                ),
                                                              );
                                                            },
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
                              height: screenHeight - 362 - 140,
                              child: sessionsWithChatsReceived.isEmpty
                                  ? const Center(child: Text("No chats"))
                                  : SingleChildScrollView(
                                      controller: _scrollController3,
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
                                                        color: Colors.white,
                                                      ),
                                                      color:
                                                          selectedReceivedIndex ==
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

                                                        await addPreviousChats(
                                                          userDataId:
                                                              selectedChatUserDataId!,
                                                          pageId:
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
                                                            Icon(
                                                              Icons
                                                                  .more_horiz_outlined,
                                                              color:
                                                                  selectedReceivedIndex ==
                                                                      index
                                                                  ? Colors.white
                                                                  : Colors
                                                                        .black,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      tileColor:
                                                          selectedReceivedIndex ==
                                                              index
                                                          ? Colors.white
                                                          : Colors.black,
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
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (_showUpArrow3)
                                IconButton(
                                  icon: const Icon(IconlyLight.arrowUpCircle),
                                  onPressed: _scrollUp3,
                                  tooltip: 'Arrow Up',
                                ),
                              if (_showDownArrow3)
                                IconButton(
                                  icon: const Icon(IconlyLight.arrowDownCircle),
                                  onPressed: _scrollDown3,
                                  tooltip: 'Arrow Down',
                                ),
                              const SizedBox(height: 10),
                              IconButton(
                                icon: const Icon(Icons.refresh),
                                onPressed: () {
                                  setState(() {
                                    selectedChatUserName = "Not selected";
                                    selectedChatUserDataId = "Not selected";
                                    selectedUserDataName = "Not selected";
                                    selectedPageId = "Not selected";

                                    userChatsNames.clear();
                                    userChatDataIds.clear();
                                    userPageNames.clear();
                                    allMessage.clear();
                                    sessionsWithChatsSent.clear();
                                    sessionsWithChatsReceived.clear();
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
                Container(
                  width: 600,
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
                      // textController: _dashChatTextController,
                      cursorStyle: const CursorStyle(
                        color: ColorManager.vanillaPrimary,
                      ),
                    ),
                    messageListOptions: MessageListOptions(
                      scrollController: _scrollControllerChat,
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
                                color: ColorManager.vanillaPrimary.withOpacity(
                                  0.6,
                                ),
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
                                color:
                                    ColorManager.vanillaPrimary, // Border color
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
      );
    }
  }

  void _scrollUp3() {
    _scrollController3.animateTo(
      _scrollController3.offset - 100, // Scroll up by 100 pixels
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void _scrollListener3() {
    setState(() {
      // Show or hide the up arrow
      _showUpArrow3 = _scrollController3.offset > 0;

      // Show or hide the down arrow
      _showDownArrow3 =
          _scrollController3.offset <
          _scrollController3.position.maxScrollExtent;
    });
  }

  void _scrollDown3() {
    _scrollController3.animateTo(
      _scrollController3.offset + 100, // Scroll down by 100 pixels
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  Future<List<Map<String, dynamic>>> fetchPages(String myUserDataId) async {
    userChatPages = await ref.read(
      getNewPageChatsProvider(userId: myUserDataId).future,
    );

    print("userchat page $userChatPages");

    userPageNames = userChatPages
        .map((user) => user['userName'] as String)
        .toList();

    setState(() {});

    return userChatPages;
  }

  Future<void> fetchSessions(bool isSent) async {
    userChatSession = await ref.read(
      getNewSessionChatsProvider(
        userId: myUserDataId,
        otherUserDataId: selectedPageId,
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

  Future<void> addPreviousChats({
    required String userDataId,
    required String pageId,
    required String sessionId,
  }) async {
    final userChat = await ref.read(
      getNewFutureChatsProvider(
        isSent: isSent,
        userId: userDataId,
        otherUserDataId: pageId,
        sessionId: sessionId,
      ).future,
    );

    allMessage.clear();

    currentUserChats = userChat;
    currentUserChats.sort((a, b) => a["timeStamp"].compareTo(b["timeStamp"]));

    lastChatId = userChat.last["chatId"];
    String lastChatUserInput = userChat.last["userInput"];
    // print("This the last chatId $lastChatUserInput");
    for (final Map<String, dynamic> chats in userChat) {
      final Timestamp timeStamp = chats["timeStamp"] ?? Timestamp.now();
      final DateTime time = timeStamp.toDate();

      if (isSent) {
        if (lastChatUserInput.isEmpty) {
          if (chats["appResponse"] != "") {
            if (chats["appResponse"].startsWith('http')) {
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  text: chats["appResponse"] ?? "Response didn't load",
                  createdAt: time,
                  medias: [
                    ChatMedia(
                      url: chats["appResponse"],
                      fileName: "",
                      type: MediaType.image,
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
            if (chats["userInput"].startsWith("http")) {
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
                      type: MediaType.image,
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
            if (chats["userInput"].startsWith("http")) {
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  // text: chats["userInput"] ?? "Prompt Loading",
                  medias: [
                    ChatMedia(
                      url: chats["userInput"],
                      fileName: "",
                      type: MediaType.image,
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

          if (chats["appResponse"].startsWith('http')) {
            allMessage.insert(
              0,
              ChatMessage(
                user: bot,
                // text: chats["appResponse"] ?? "Response didn't load",
                medias: [
                  ChatMedia(
                    url: chats["appResponse"],
                    fileName: "",
                    type: MediaType.image,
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
            if (chats["appResponse"].startsWith('http')) {
              allMessage.insert(
                0,
                ChatMessage(
                  user: bot,
                  // text: chats["appResponse"] ?? "Response didn't load",
                  medias: [
                    ChatMedia(
                      url: chats["appResponse"],
                      fileName: "",
                      type: MediaType.image,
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
                  text: chats["appResponse"] ?? "Response didn't load",
                  createdAt: time,
                  status: MessageStatus.read,
                ),
              );
            }
          }
          if (chats["userInput"] != "") {
            if (chats["userInput"].startsWith("http")) {
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  // text: chats["userInput"] ?? "Prompt Loading",
                  medias: [
                    ChatMedia(
                      url: chats["userInput"],
                      fileName: "",
                      type: MediaType.image,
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
            if (chats["userInput"].startsWith("http")) {
              allMessage.insert(
                0,
                ChatMessage(
                  user: bot,
                  // text: chats["userInput"] ?? "Prompt Loading",
                  medias: [
                    ChatMedia(
                      url: chats["userInput"],
                      fileName: "",
                      type: MediaType.image,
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
            if (chats["appResponse"].startsWith('http')) {
              allMessage.insert(
                0,
                ChatMessage(
                  user: myself,
                  // text: chats["appResponse"] ?? "Response didn't load",
                  medias: [
                    ChatMedia(
                      url: chats["appResponse"],
                      fileName: "",
                      type: MediaType.image,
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
}
