import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/chats/systemprompts/system_prompt_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/domain/providers/admin/admin_provider/firebase_admin.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/domain/providers/user/users/firebase_users.dart';

class AdminSearch extends ConsumerStatefulWidget {
  const AdminSearch({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AdminSearchState();
}

class _AdminSearchState extends ConsumerState<AdminSearch> {
  final FocusNode _focusNode = FocusNode();
  List<Map<String, dynamic>> userNames = [];
  bool sortByEmailAsc = true;
  bool sortByTimestampAsc = true;
  UserData? myUserData;
  bool isAdmin = false;

  final TextEditingController personaController = TextEditingController();
  final TextEditingController knowledgeBaseController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  final TextEditingController backStoryController = TextEditingController();
  final TextEditingController taglineController = TextEditingController();
  @override
  void initState() {
    super.initState();
    checkAdmin();
  }

  @override
  void dispose() {
    _focusNode.dispose();
    _searchController.dispose();

    super.dispose();
  }

  String selectedUserName = "Not selected";
  String selectedUserId = "";
  String selectedSearchUser = "Not selected";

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
    final search = ref.watch(streamSearchProvider);

    if (!isAdmin) {
      return const Scaffold(
        body: Center(child: Text("You don't have access to this page")),
      );
    } else {
      return Scaffold(
        drawer: startDrawer(screenHeight, allUsers),
        endDrawer: endDrawer(screenHeight, search),
        body: SingleChildScrollView(
          primary: true,
          child: SizedBox(
            width: screenWidth,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (screenWidth < 700)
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
                if (screenWidth < 700)
                  Container(
                    width: screenWidth - 80,
                    height: screenHeight,
                    decoration: const BoxDecoration(
                      // borderRadius: BorderRadius.only(
                      //     topLeft: Radius.circular(40),
                      //     bottomLeft: Radius.circular(40)),
                      shape: BoxShape.rectangle,
                      color: ColorManager.white,
                    ),
                    child: search.when(
                      data: (search) {
                        print("This is selectedsearched $selectedSearchUser");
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
                                  color: Colors.black,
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
                                      color: Colors.black,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ),
                            if (filteredSearchResults.isNotEmpty)
                              SizedBox(
                                width: screenWidth - 40,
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
                                                  padding: const EdgeInsets.all(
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
                                                                      right: 10,
                                                                    ),
                                                                child: Icon(
                                                                  Icons.search,
                                                                  size: 14,
                                                                  color: Colors
                                                                      .black,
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
                                                                        .black,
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
                                                              color:
                                                                  Colors.black,
                                                              size: 14,
                                                            ),
                                                          ),
                                                          Text(
                                                            formattedDate,
                                                            style:
                                                                const TextStyle(
                                                                  fontSize: 12,
                                                                  color: Colors
                                                                      .black,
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
                                                              color:
                                                                  Colors.black,
                                                            ),
                                                          ),
                                                          Text(
                                                            formattedTime,
                                                            style:
                                                                const TextStyle(
                                                                  fontSize: 12,
                                                                  color: Colors
                                                                      .black,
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
                if (screenWidth < 700)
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
                                padding: EdgeInsets.only(top: 20.0, left: 5),
                                child: Icon(IconlyLight.search),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                if (screenWidth > 700)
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
                            InkWell(
                              onTap: () {},
                              child: const Icon(
                                IconlyLight.profile,
                                color: ColorManager.vanillaSecondry,
                                size: 60,
                              ),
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
                                          selectedUserId =
                                              userNames[index]["userId"];
                                          final selectedUser = data.firstWhere(
                                            (user) =>
                                                user['userId'] ==
                                                selectedUserId,
                                            orElse: () => {},
                                          );

                                          await getUserName(
                                            userId: selectedUser['userId'],
                                          );

                                          userUsernameData = userData
                                              .map(
                                                (userData) => userData
                                                    .values
                                                    .first
                                                    .toString(),
                                              )
                                              .toList();

                                          currentUserId = selectedUserId;

                                          selectedUserName =
                                              userUsernameData.first;
                                          final selectedUserDataId = userData
                                              .firstWhere(
                                                (data) =>
                                                    data.values.first
                                                        .toString() ==
                                                    userUsernameData.first,
                                              )
                                              .keys
                                              .first;

                                          myUserData = await ref.read(
                                            getUserDataUsingDataIdProvider(
                                              userDataId: selectedUserDataId,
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
                                            selectedUserName =
                                                myUserData!.userName;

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
                                          print(
                                            "This is selectedUsername $selectedUserName",
                                          );

                                          setState(() {});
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
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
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
                if (screenWidth > 700)
                  SingleChildScrollView(
                    child: SizedBox(
                      height: screenHeight - 10,
                      width: 240,
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: userUsernameData.length,
                        scrollDirection: Axis.vertical,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(vertical: 4.0),
                            child: InkWell(
                              onTap: () async {
                                selectedUserName = userUsernameData[index];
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
                                        userDataId: myUserData!.userDataId,
                                      );
                                  userProfile = myUserData!.userProfilePic;
                                  userTagline = myUserData!.tagLine;
                                  userName = myUserData!.userName;

                                  personaController.text = systemPrompt.persona;
                                  knowledgeBaseController.text =
                                      systemPrompt.knowledgeBase;
                                  backStoryController.text =
                                      systemPrompt.backStory;
                                  descriptionController.text =
                                      myUserData!.description;
                                  taglineController.text = myUserData!.tagLine;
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
                if (screenWidth > 700)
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
                            uniqueFilteredResults[0]["searchedUser"].toString();
                      }

                      return SingleChildScrollView(
                        child: Column(
                          children: [
                            if (uniqueFilteredResults.isEmpty)
                              SizedBox(
                                height: screenHeight / 2 - 50,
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
                                    final user = uniqueFilteredResults[index];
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
                                                selectedSearchUser == userName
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
                                                    overflow:
                                                        TextOverflow.ellipsis,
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
                if (screenWidth > 700)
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
                        print("This is selectedsearched $selectedSearchUser");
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
                                                MainAxisAlignment.spaceAround,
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
                                                  padding: const EdgeInsets.all(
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
                                                                      right: 10,
                                                                    ),
                                                                child: Icon(
                                                                  Icons.search,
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
                                                              color:
                                                                  Colors.white,
                                                              size: 14,
                                                            ),
                                                          ),
                                                          Text(
                                                            formattedDate,
                                                            style:
                                                                const TextStyle(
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
                                                              color:
                                                                  Colors.white,
                                                            ),
                                                          ),
                                                          Text(
                                                            formattedTime,
                                                            style:
                                                                const TextStyle(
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
          ),
        ),
      );
    }
  }

  Future<void> getUserName({required String userId}) async {
    userData = await FirebaseUser.fetchUsernames(userId);
    userData = userData.map((item) => item).toList();
    setState(() {});
  }

  Container startDrawer(
    double screenHeight,
    AsyncValue<List<Map<String, dynamic>>> allUsers,
  ) {
    return Container(
      height: screenHeight,
      width: 310,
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

          userNames = sortedData.map((user) {
            final userId = user['userId'];
            final email = user['email'];
            return {'userId': userId, 'email': email};
          }).toList();

          return Column(
            children: [
              const SizedBox(height: 30),
              InkWell(
                onTap: () {},
                child: const Icon(
                  IconlyLight.profile,
                  color: ColorManager.vanillaSecondry,
                  size: 60,
                ),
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
                      final userMap = userNames[index];
                      final userId = userMap['userId'];
                      final email = userMap['email'];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: InkWell(
                          onTap: () async {
                            selectedUserId = userNames[index]["userId"];

                            userData = await FirebaseUser.fetchUsernames(
                              selectedUserId,
                            );
                            userData = userData.map((item) => item).toList();

                            userUsernameData = userData
                                .map(
                                  (userData) =>
                                      userData.values.first.toString(),
                                )
                                .toList();

                            currentUserId = selectedUserId;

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
                              knowledgeBaseController.text =
                                  systemPrompt.knowledgeBase;
                              backStoryController.text = systemPrompt.backStory;
                              descriptionController.text =
                                  myUserData!.description;
                              taglineController.text = myUserData!.tagLine;
                            }
                            print("This is selectedUsername $selectedUserName");

                            setState(() {});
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
                                children: [
                                  Text(
                                    "Email: $email\nUserId: $userId",
                                    style: TextStyle(
                                      color: selectedUserId == userId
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

  Container endDrawer(
    double screenHeight,
    AsyncValue<List<DocumentSnapshot<Object?>>> search,
  ) {
    return Container(
      height: screenHeight,
      width: 310,
      decoration: const BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(40),
          bottomLeft: Radius.circular(40),
        ),
        shape: BoxShape.rectangle,
        color: ColorManager.sourcingLight,
      ),
      child: Column(
        children: [
          SingleChildScrollView(
            child: SizedBox(
              height: screenHeight / 2 - 10,
              width: 240,
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: userUsernameData.length,
                scrollDirection: Axis.vertical,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: InkWell(
                      onTap: () async {
                        selectedUserName = userUsernameData[index];
                        final selectedUserDataId = userData
                            .firstWhere(
                              (data) =>
                                  data.values.first.toString() ==
                                  selectedUserName,
                            )
                            .keys
                            .first;

                        currentUserDataId = selectedUserDataId;
                        myUserData =
                            await FirebaseUserData.getUserDataUsingDataId(
                              currentUserDataId,
                            );
                        if (myUserData != null) {
                          SystemPrompt systemPrompt =
                              await FirebaseUserData.fetchPromptsForUser(
                                userDataId: myUserData!.userDataId,
                              );
                          userProfile = myUserData!.userProfilePic;
                          userTagline = myUserData!.tagLine;
                          userName = myUserData!.userName;

                          personaController.text = systemPrompt.persona;
                          knowledgeBaseController.text =
                              systemPrompt.knowledgeBase;
                          backStoryController.text = systemPrompt.backStory;
                          descriptionController.text = myUserData!.description;
                          taglineController.text = myUserData!.tagLine;
                        }
                        setState(() {});
                      },
                      child: Container(
                        width: 300,
                        decoration: BoxDecoration(
                          color: selectedUserName == userUsernameData[index]
                              ? ColorManager.vanillaPrimary
                              : Colors.white,
                          border: Border.all(color: Colors.black, width: 0.5),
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
                                    selectedUserName == userUsernameData[index]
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
          search.when(
            data: (search) {
              final filteredSearchingResults = search.where((searchItem) {
                return searchItem["searchingUser"] ==
                    selectedUserName.toLowerCase();
              }).toList();

              final Set<String> uniqueSearchedUsers = {};
              final uniqueFilteredResults = filteredSearchingResults.where((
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

              if (selectedSearchUser == "Not selected" &&
                  uniqueFilteredResults.isNotEmpty) {
                selectedSearchUser = uniqueFilteredResults[0]["searchedUser"]
                    .toString();
              }

              return SingleChildScrollView(
                child: Column(
                  children: [
                    if (uniqueFilteredResults.isEmpty)
                      SizedBox(
                        height: screenHeight / 2 - 50,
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
                            final user = uniqueFilteredResults[index];
                            final userName = user["searchedUser"].toString();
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
                                    color: selectedSearchUser == userName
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
                                          color: selectedSearchUser == userName
                                              ? Colors.white
                                              : Colors.black,
                                        ),
                                        const SizedBox(width: 10),
                                        SizedBox(
                                          width: 189,
                                          child: Text(
                                            userName,
                                            overflow: TextOverflow.ellipsis,
                                            style: TextStyle(
                                              color:
                                                  selectedSearchUser == userName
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
            error: (error, stackTrace) => Text('Error: $error $stackTrace'),
            loading: () => const Center(child: CircularProgressIndicator()),
          ),
        ],
      ),
    );
  }
}
