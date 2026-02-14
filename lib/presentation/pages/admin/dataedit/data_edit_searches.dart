// ignore_for_file: avoid_print

import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dash_chat_2/dash_chat_2.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/chats/chat_models/message_type_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/chat/chats/chats_provider.dart';
import 'package:servervanilla2026/domain/providers/admin/admin_provider/firebase_admin.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/presentation/pages/admin/dataedit/widgets/add_userdatsearch_users.dart';
import 'package:servervanilla2026/presentation/pages/admin/dataedit/widgets/delete_searched_user.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/custom_button.dart';

class DataEditSearches extends ConsumerStatefulWidget {
  const DataEditSearches({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _DataEditSearchesState();
}

class _DataEditSearchesState extends ConsumerState<DataEditSearches> {
  String selectedSearch = "Not Selected";
  String selectedSearchingUser = "Not Selected";
  String selectedSearchingUser2 = "Not Selected";
  String selectedSearchedUser2 = "Not Selected";
  String selectedSearchDataId = "";
  String selectedSearchingDataId = "";
  String inUserDataText = "";
  String inChatUsersText = "";
  String inChatUserNameText = "";
  String inChatPageNameText = "";
  bool isAdmin = false;
  Set<String> searchingUsersForSelectedUser = {};
  Set<String> searchedUsersForSelectedUser = {};

  List<String> userNamesChat = [];
  List<String> pageNamesChat = [];
  List<String> userChatDataIds = [];
  List<String> pageChatDataIds = [];
  List<Map<String, dynamic>> userDataDetails = [];
  List<Map<String, dynamic>> userChatDetails = [];
  String? selectedChatUserName = "Not selected";
  String? selectedChatUserDataId = "Not selected";

  final bool _showUpArrow3 = false;
  final bool _showDownArrow3 = true;

  // chat users section

  bool isSent = true;

  String selectedSession = "";
  int selectedSentIndex = -1;
  int selectedReceivedIndex = -1;

  // My userDataId
  // String myUserDataId = "";

  // switch users in chats (Future feature)
  List<Map<String, String>> usersDataList = [];

  // my userData
  UserData? myUserData;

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
  // String selectedPageId = "Not selected";

  // current pages all the session
  List<Map<String, dynamic>> sessionsWithChatsReceived = [];

  // needed for rating an userChat
  List<Map<String, dynamic>> currentUserChats = [];

  String lastChatUserInput = "";

  List<Map<String, dynamic>> sessionsWithChatsSent = [];

  List<Map<String, dynamic>> userChatSession = [];

  ChatUser myself = ChatUser(id: "1", firstName: "");
  ChatUser bot = ChatUser(id: "2", firstName: "");
  List<ChatUser> botTyping = <ChatUser>[];
  List<ChatMessage> allMessage = <ChatMessage>[];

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
  void initState() {
    super.initState();
    checkAdmin();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    final allSearches = ref.watch(streamSearchProvider);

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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                allSearches.when(
                  data: (searches) {
                    final Set<String> uniqueSearchedUsers = {};
                    final uniqueSearchedFilteredResults = searches.where((
                      searchItem,
                    ) {
                      final userName = searchItem["searchedUser"].toString();
                      if (uniqueSearchedUsers.contains(userName)) {
                        return false;
                      } else {
                        uniqueSearchedUsers.add(userName);
                        return true;
                      }
                    }).toList();

                    final Set<String> uniqueSearchingUsers = {};
                    final uniqueSearchingFilteredResults = searches.where((
                      searchItem,
                    ) {
                      final userName = searchItem["searchingUser"].toString();
                      if (uniqueSearchingUsers.contains(userName)) {
                        return false;
                      } else {
                        uniqueSearchingUsers.add(userName);
                        return true;
                      }
                    }).toList();

                    final List<String> filteredSearchingUserNames =
                        uniqueSearchingFilteredResults.map((searchItem) {
                          return searchItem["searchingUser"].toString();
                        }).toList();

                    // Convert to a list of strings
                    final List<String> filteredUserNames =
                        uniqueSearchedFilteredResults.map((searchItem) {
                          return searchItem["searchedUser"].toString();
                        }).toList();

                    return Column(
                      children: [
                        const SizedBox(height: 40),
                        const SizedBox(
                          // width: 400,
                          child: Text(
                            "Searched User",
                            style: TextStyle(fontSize: 30),
                          ),
                        ),
                        const SizedBox(height: 40),
                        SizedBox(
                          width: 400,
                          height: 60,
                          child: DropdownSearch<String>(
                            popupProps: const PopupProps.menu(
                              showSearchBox: true,
                              searchFieldProps: TextFieldProps(),
                              showSelectedItems: true,
                            ),
                            items: filteredUserNames,
                            dropdownDecoratorProps:
                                const DropDownDecoratorProps(
                                  dropdownSearchDecoration: InputDecoration(
                                    labelText: "Select SearchedUser",
                                    hintText: "Search",
                                  ),
                                ),
                            onChanged: (selectedSearchedUser) async {
                              sessionsWithChatsSent.clear();
                              sessionsWithChatsReceived.clear();
                              allMessage.clear();
                              selectedSearchingUser = "Not Selected";
                              inChatUserNameText = "";
                              inChatPageNameText = "";
                              selectedSearch = selectedSearchedUser!;
                              // searchingUsersForSelectedUser =
                              //     searches.where((searchItem) {
                              //   return searchItem["searchedUser"].toString() ==
                              //       selectedSearch;
                              // }).map((searchItem) {
                              //   return searchItem["searchingUser"].toString();
                              // }).toList();

                              searchingUsersForSelectedUser = searches
                                  .where((searchItem) {
                                    return searchItem["searchedUser"]
                                            .toString() ==
                                        selectedSearch;
                                  })
                                  .map((searchItem) {
                                    return searchItem["searchingUser"]
                                        .toString();
                                  })
                                  .toSet(); // Convert to a Set to ensure uniqueness

                              inUserDataText =
                                  await FirebaseUserData.checkUserDataUserNameExists(
                                    selectedSearch,
                                  );

                              inChatUsersText =
                                  await NewFirebaseChats.checkChatsUserNameExists(
                                    selectedSearch,
                                  );
                              setState(() {});
                            },
                            selectedItem: selectedSearch,
                          ),
                        ),

                        const SizedBox(height: 40),

                        if (selectedSearch != "Not Selected")
                          CustomButton(
                            text: "Delete searched",
                            height: 60,
                            width: 180,
                            bgColor: ColorManager.alertColor,
                            borderRadius: 12,
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return DeleteSearchedUserName(
                                    searchedUsername: selectedSearch,
                                    onAdd: () {
                                      selectedSearch = "Not Selected";
                                      inUserDataText = "";
                                      inChatUsersText = "";
                                      selectedSearchingUser = "Not Selected";
                                      inChatUserNameText = "";
                                      inChatPageNameText = "";
                                      searchingUsersForSelectedUser.clear();
                                      setState(() {});
                                    },
                                  );
                                },
                              );
                            },
                            fontSize: 14,
                            textColor: Colors.white,
                          ),

                        // if (searchingUsersForSelectedUser.isNotEmpty)
                        //   Column(
                        //     children: searchingUsersForSelectedUser
                        //         .map((searchingUser) {
                        //       return Text(searchingUser);
                        //     }).toList(),
                        //   ),
                        const SizedBox(height: 40),

                        SizedBox(
                          width: 400,
                          height: screenHeight / 2 - 230,
                          child: ListView.builder(
                            itemCount: searchingUsersForSelectedUser.length,
                            itemBuilder: (context, index) {
                              return InkWell(
                                onTap: () async {
                                  String? selectedSearched =
                                      await getSearchedUserDataIdBySearchedUser(
                                        searches,
                                        selectedSearch,
                                      );
                                  String? selectedSearching =
                                      await getSearchingUserDataIdBySearchedAndSearchingUser(
                                        searchedUser: selectedSearch,
                                        searchingUser:
                                            searchingUsersForSelectedUser
                                                .elementAt(index),
                                        snapshots: searches,
                                      );
                                  selectedSearchedUser2 = "Not Selected";
                                  print(
                                    "after $selectedSearched : $selectedSearching",
                                  );
                                  if (selectedSearched != null &&
                                      selectedSearching != null) {
                                    myUserData =
                                        await FirebaseUserData.getUserDataUsingDataId(
                                          selectedSearching,
                                        );

                                    otherUserData =
                                        await FirebaseUserData.getUserDataUsingDataId(
                                          selectedSearched,
                                        );

                                    await fetchSessions(
                                      myUserPassedDataId:
                                          myUserData!.userDataId,
                                      selectedPageId: otherUserData!.userDataId,
                                    );

                                    print("This is session $userChatSession");

                                    if (userChatSession.isEmpty) {
                                      CustomToast.failureToast(
                                        context,
                                        "No chats",
                                        "",
                                      );
                                    } else {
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
                                    }
                                  } else {
                                    if (selectedSearched == null) {
                                      CustomToast.failureToast(
                                        context,
                                        "Searched UserDataId is Empty",
                                        "",
                                      );
                                    }

                                    if (selectedSearching == null) {
                                      CustomToast.failureToast(
                                        context,
                                        "Searching UserDataId doesn't exsist",
                                        "",
                                      );
                                    }
                                  }

                                  selectedSearchingUser =
                                      searchingUsersForSelectedUser.elementAt(
                                        index,
                                      );
                                  setState(() {});
                                },
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 4.0,
                                  ), // Add some vertical margin between items
                                  decoration: BoxDecoration(
                                    color:
                                        selectedSearchingUser ==
                                            searchingUsersForSelectedUser
                                                .elementAt(index)
                                        ? ColorManager.vanillaPrimary
                                        : Colors.white,
                                    borderRadius: BorderRadius.circular(10.0),
                                    border: Border.all(
                                      color: Colors.grey,
                                    ), // Border color
                                  ),
                                  child: ListTile(
                                    leading: const Icon(Icons.person),
                                    title: Text(
                                      searchingUsersForSelectedUser.elementAt(
                                        index,
                                      ),
                                      style: TextStyle(
                                        color:
                                            selectedSearchingUser ==
                                                searchingUsersForSelectedUser
                                                    .elementAt(index)
                                            ? Colors.white
                                            : Colors.black,
                                      ),
                                    ),
                                    trailing: InkWell(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return AddSearchingUserData(
                                              dataEditSearchedUserName:
                                                  selectedSearch,
                                              dataEditSearchingUserName:
                                                  searchingUsersForSelectedUser
                                                      .elementAt(index),
                                            );
                                          },
                                        );
                                      },
                                      child: const Icon(
                                        IconlyLight.edit,
                                        color: ColorManager.white,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),

                        SizedBox(
                          width: 400,
                          height: 60,
                          child: DropdownSearch<String>(
                            popupProps: const PopupProps.menu(
                              showSearchBox: true,
                              searchFieldProps: TextFieldProps(),
                              showSelectedItems: true,
                            ),
                            items: filteredSearchingUserNames,
                            dropdownDecoratorProps:
                                const DropDownDecoratorProps(
                                  dropdownSearchDecoration: InputDecoration(
                                    labelText: "Select SearchingUser",
                                    hintText: "Search",
                                  ),
                                ),
                            onChanged: (selectedSearchingUser) async {
                              inChatUserNameText = "";
                              inChatPageNameText = "";
                              selectedSearchingUser2 = selectedSearchingUser!;

                              searchedUsersForSelectedUser = searches
                                  .where((searchItem) {
                                    return searchItem["searchingUser"]
                                            .toString() ==
                                        selectedSearchingUser;
                                  })
                                  .map((searchItem) {
                                    return searchItem["searchedUser"]
                                        .toString();
                                  })
                                  .toSet(); // Convert to a Set to ensure uniqueness

                              setState(() {});
                            },
                            selectedItem: selectedSearchingUser2,
                          ),
                        ),

                        if (selectedSearchingUser2 != "Not Selected")
                          CustomButton(
                            text: "Delete searching",
                            height: 60,
                            width: 180,
                            bgColor: ColorManager.alertColor,
                            borderRadius: 12,
                            onPressed: () {
                              showDialog(
                                context: context,
                                builder: (context) {
                                  return DeleteSearchedUserName(
                                    isSearchedSection: false,
                                    searchedUsername: selectedSearchingUser2,
                                    onAdd: () {
                                      inUserDataText = "";
                                      inChatUsersText = "";
                                      inChatUserNameText = "";
                                      inChatPageNameText = "";
                                      selectedSearchingUser = "Not Selected";
                                      selectedSearchingUser2 = "Not Selected";
                                      searchedUsersForSelectedUser.clear();

                                      setState(() {});
                                    },
                                  );
                                },
                              );
                            },
                            fontSize: 14,
                            textColor: Colors.white,
                          ),

                        SizedBox(
                          width: 400,
                          height: screenHeight / 2 - 160,
                          child: ListView.builder(
                            itemCount: searchedUsersForSelectedUser.length,
                            itemBuilder: (context, index) {
                              return InkWell(
                                onTap: () async {
                                  // inChatUserNameText = await FirebaseChats
                                  //     .checkChatsUserPageNameExists(
                                  //         userName:
                                  //             searchingUsersForSelectedUser
                                  //                 .elementAt(index),
                                  //         pageName: selectedSearch);

                                  // inChatPageNameText = await FirebaseChats
                                  //     .checkChatsUserPageNameExists(
                                  //         userName: selectedSearch,
                                  //         pageName:
                                  //             searchingUsersForSelectedUser
                                  //                 .elementAt(index));
                                  print("before");
                                  selectedSearchingUser = "Not Selected";

                                  selectedSearchedUser2 =
                                      searchedUsersForSelectedUser.elementAt(
                                        index,
                                      );

                                  String? selectedSearched =
                                      await getSearchedUserDataIdBySearchedUser(
                                        searches,
                                        searchedUsersForSelectedUser.elementAt(
                                          index,
                                        ),
                                      );

                                  print("before 2 $selectedSearched");

                                  String? selectedSearching =
                                      await getSearchingUserDataIdBySearchedAndSearchingUser(
                                        searchedUser:
                                            searchedUsersForSelectedUser
                                                .elementAt(index),
                                        searchingUser: selectedSearchingUser2,
                                        snapshots: searches,
                                      );
                                  print(
                                    "after $selectedSearched : $selectedSearching",
                                  );
                                  if (selectedSearched != null &&
                                      selectedSearching != null) {
                                    myUserData =
                                        await FirebaseUserData.getUserDataUsingDataId(
                                          selectedSearching,
                                        );

                                    otherUserData =
                                        await FirebaseUserData.getUserDataUsingDataId(
                                          selectedSearched,
                                        );

                                    await fetchSessions(
                                      myUserPassedDataId:
                                          myUserData!.userDataId,
                                      selectedPageId: otherUserData!.userDataId,
                                    );

                                    print("This is session $userChatSession");

                                    if (userChatSession.isEmpty) {
                                      CustomToast.failureToast(
                                        context,
                                        "No chats",
                                        "",
                                      );
                                    } else {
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
                                    }
                                  } else {
                                    if (selectedSearched == null) {
                                      CustomToast.failureToast(
                                        context,
                                        "Searched UserDataId is Empty",
                                        "",
                                      );
                                    }

                                    if (selectedSearching == null) {
                                      CustomToast.failureToast(
                                        context,
                                        "Searching UserDataId doesn't exsist",
                                        "",
                                      );
                                    }
                                  }

                                  setState(() {});
                                },
                                child: Container(
                                  margin: const EdgeInsets.symmetric(
                                    vertical: 4.0,
                                  ), // Add some vertical margin between items
                                  decoration: BoxDecoration(
                                    color:
                                        selectedSearchedUser2 ==
                                            searchedUsersForSelectedUser
                                                .elementAt(index)
                                        ? ColorManager.vanillaPrimary
                                        : Colors.white, // Fill color on click
                                    borderRadius: BorderRadius.circular(
                                      10.0,
                                    ), // Rounded corners
                                    border: Border.all(
                                      color: Colors.grey,
                                    ), // Border color
                                  ),
                                  child: ListTile(
                                    leading: const Icon(Icons.person),
                                    title: Text(
                                      searchedUsersForSelectedUser.elementAt(
                                        index,
                                      ),
                                      style: TextStyle(
                                        color:
                                            selectedSearchedUser2 ==
                                                searchedUsersForSelectedUser
                                                    .elementAt(index)
                                            ? ColorManager.white
                                            : Colors.black,
                                      ),
                                    ),
                                    trailing: InkWell(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          builder: (context) {
                                            return AddSearchingUserData(
                                              dataEditSearchedUserName:
                                                  selectedSearch,
                                              dataEditSearchingUserName:
                                                  searchedUsersForSelectedUser
                                                      .elementAt(index),
                                            );
                                          },
                                        );
                                      },
                                      child: const Icon(
                                        IconlyLight.edit,
                                        color: ColorManager.white,
                                      ),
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
                Column(
                  children: [
                    const SizedBox(height: 40),
                    const SizedBox(
                      // width: 400,
                      child: Text(
                        "Chats Collection",
                        style: TextStyle(fontSize: 30),
                      ),
                    ),
                    Column(
                      children: [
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
                                  allMessage.clear();
                                  isSent = true;
                                  await fetchSessions(
                                    myUserPassedDataId: myUserData!.userDataId,
                                    selectedPageId: otherUserData!.userDataId,
                                  );
                                  if (sessionsWithChatsSent.isNotEmpty) {
                                    await addPreviousChats(
                                      userDataId: myUserData!.userDataId,
                                      otherUserDataId:
                                          otherUserData!.userDataId,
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
                                  try {
                                    isSent = false;
                                    allMessage.clear();
                                    // sessionsWithChatsSent.clear();

                                    await fetchSessions(
                                      myUserPassedDataId:
                                          myUserData!.userDataId,
                                      selectedPageId: otherUserData!.userDataId,
                                    );
                                    selectedSentIndex = -1;
                                    selectedReceivedIndex = 0;
                                    // setState(() {});
                                    if (sessionsWithChatsReceived.isNotEmpty) {
                                      await addPreviousChats(
                                        userDataId: myUserData!.userDataId,
                                        otherUserDataId:
                                            otherUserData!.userDataId,
                                        sessionId: sessionsWithChatsReceived
                                            .first["sessionId"],
                                      );
                                      selectedSession =
                                          sessionsWithChatsReceived
                                              .first["sessionId"];
                                    }
                                  } catch (e) {
                                    print("an error occured ${e.toString()}");
                                  }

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
                            height: screenHeight / 2 - 140,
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
                                                  onTap: () async {
                                                    setState(() {
                                                      selectedReceivedIndex =
                                                          -1;
                                                      selectedSentIndex = index;
                                                      selectedSession =
                                                          sessionId;
                                                    });

                                                    await addPreviousChats(
                                                      userDataId: myUserData!
                                                          .userDataId,
                                                      otherUserDataId:
                                                          otherUserData!
                                                              .userDataId,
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
                                                                  : Colors
                                                                        .black,
                                                            ),
                                                          ),
                                                        ),
                                                        Builder(
                                                          builder: (context) {
                                                            return InkWell(
                                                              onTap: () {},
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
                            height: screenHeight / 2 - 140,
                            width: 240,
                            child: sessionsWithChatsReceived.isEmpty
                                ? const Center(child: Text("No chats"))
                                : SingleChildScrollView(
                                    // controller: _scrollController3,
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
                                                        : Colors.transparent,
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

                                                      await addPreviousChats(
                                                        userDataId: myUserData!
                                                            .userDataId,
                                                        otherUserDataId:
                                                            otherUserData!
                                                                .userDataId,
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
                    Column(
                      children: [
                        Container(
                          width: 400,
                          height: screenHeight / 2,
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
                              // textController: _dashChatTextController,
                              cursorStyle: const CursorStyle(
                                color: ColorManager.vanillaPrimary,
                              ),
                            ),
                            messageListOptions: const MessageListOptions(
                              // scrollController: _scrollControllerChat,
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
                            onSend: (ChatMessage message) async {},

                            // }
                            // },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          child: const Icon(Icons.refresh_rounded),
          onPressed: () {
            selectedSearch = "Not Selected";
            inUserDataText = "";
            inChatUsersText = "";
            selectedSearchingUser = "Not Selected";
            inChatUserNameText = "";

            inChatPageNameText = "";
            selectedSearchingUser2 = "Not Selected";
            searchedUsersForSelectedUser.clear();
            searchingUsersForSelectedUser.clear();
            sessionsWithChatsSent.clear();
            sessionsWithChatsReceived.clear();
            allMessage.clear();
            setState(() {});
          },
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

  Future<void> fetchSessions({
    required String? myUserPassedDataId,
    required String? selectedPageId,
  }) async {
    userChatSession = await ref.read(
      getNewSessionChatsProvider(
        userId: myUserPassedDataId!,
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

  Future<String?> getSearchingUserDataIdBySearchedAndSearchingUser({
    required List<DocumentSnapshot<Object?>> snapshots,
    required String searchedUser,
    required String searchingUser,
  }) async {
    for (var snapshot in snapshots) {
      var data = snapshot.data() as Map<String, dynamic>;

      // First check if the searchedUser matches
      if (data['searchedUser'] == searchedUser) {
        // Then check if the searchingUser matches
        if (data['searchingUser'] == searchingUser) {
          return data['searchingUserDataId'] as String?;
        }
      }
    }
    return null; // Return null if no match is found
  }

  Future<String?> getSearchedUserDataIdBySearchedUser(
    List<DocumentSnapshot<Object?>> snapshots,
    String searchedUser,
  ) async {
    print("Iside $searchedUser");
    for (var snapshot in snapshots) {
      var data = snapshot.data() as Map<String, dynamic>;

      if (data['searchedUser'] == searchedUser) {
        return data['userDataId'] as String?;
      }
    }

    return null;
  }
}
