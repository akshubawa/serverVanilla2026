import 'package:dropdown_search/dropdown_search.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/providers/admin/admin_provider/firebase_admin.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';

class DataConsistencySearches extends ConsumerStatefulWidget {
  const DataConsistencySearches({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _DataConsistencySearchesState();
}

class _DataConsistencySearchesState
    extends ConsumerState<DataConsistencySearches> {
  String selectedSearch = "Not Selected";
  String inUserDataText = "";
  String selectedSearchingUser = "Not Selected";
  String inChatUsersText = "";
  String inChatUserNameText = "";
  String inChatPageNameText = "";
  bool isAdmin = false;
  Set<String> searchingUsersForSelectedUser = {};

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
      return Scaffold(
        body: Center(child: Text("You don't have access to this page")),
      );
    } else {
      return Scaffold(
        body: SizedBox(
          height: screenHeight,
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

                  final List<String> filteredUserNames =
                      uniqueSearchedFilteredResults.map((searchItem) {
                        return searchItem["searchedUser"].toString();
                      }).toList();

                  return Column(
                    children: [
                      SizedBox(height: 40),
                      SizedBox(
                        child: Text(
                          "Searched User",
                          style: TextStyle(fontSize: 30),
                        ),
                      ),
                      SizedBox(height: 40),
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
                          dropdownDecoratorProps: const DropDownDecoratorProps(
                            dropdownSearchDecoration: InputDecoration(
                              labelText: "Select SearchedUser",
                              hintText: "Search",
                            ),
                          ),
                          onChanged: (selectedSearchedUser) async {
                            inChatUserNameText = "";
                            inChatPageNameText = "";
                            selectedSearch = selectedSearchedUser!;

                            searchingUsersForSelectedUser = searches
                                .where((searchItem) {
                                  return searchItem["searchedUser"]
                                          .toString() ==
                                      selectedSearch;
                                })
                                .map((searchItem) {
                                  return searchItem["searchingUser"].toString();
                                })
                                .toSet();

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
                      SizedBox(height: 40),
                      SizedBox(
                        width: 400,
                        height: screenHeight - 230,
                        child: ListView.builder(
                          itemCount: searchingUsersForSelectedUser.length,
                          itemBuilder: (context, index) {
                            return InkWell(
                              onTap: () async {
                                inChatUserNameText =
                                    await NewFirebaseChats.checkChatsUserPageNameExists(
                                      userName: searchingUsersForSelectedUser
                                          .elementAt(index),
                                      myuserName: selectedSearch,
                                    );

                                inChatPageNameText =
                                    await NewFirebaseChats.checkChatsUserPageNameExists(
                                      userName: selectedSearch,
                                      myuserName: searchingUsersForSelectedUser
                                          .elementAt(index),
                                    );
                                setState(() {
                                  selectedSearchingUser =
                                      searchingUsersForSelectedUser.elementAt(
                                        index,
                                      );
                                });
                              },
                              child: Container(
                                margin: EdgeInsets.symmetric(vertical: 4.0),
                                decoration: BoxDecoration(
                                  color:
                                      selectedSearchingUser ==
                                          searchingUsersForSelectedUser
                                              .elementAt(index)
                                      ? Colors.blue
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(10.0),
                                  border: Border.all(color: Colors.grey),
                                ),
                                child: ListTile(
                                  leading: Icon(Icons.person),
                                  title: Text(
                                    searchingUsersForSelectedUser.elementAt(
                                      index,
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
                error: (error, stackTrace) => Text('Error: $error $stackTrace'),
                loading: () => const Center(child: CircularProgressIndicator()),
              ),
              Column(
                children: [
                  SizedBox(height: 40),
                  SizedBox(
                    child: Text(
                      "UserChats Collection",
                      style: TextStyle(fontSize: 30),
                    ),
                  ),
                  SizedBox(height: 40),
                  SizedBox(
                    child: Text("Check chat", style: TextStyle(fontSize: 20)),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    child: Text(
                      textAlign: TextAlign.center,
                      inChatUsersText.isEmpty
                          ? "Select a searchedUser to procced"
                          : inChatUsersText,
                    ),
                  ),
                  SizedBox(height: 40),
                  SizedBox(
                    child: Text(
                      "Check send chat",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    child: Text(
                      textAlign: TextAlign.center,
                      inChatUserNameText.isEmpty
                          ? "Select a searchingUser to procced"
                          : inChatUserNameText,
                    ),
                  ),
                  SizedBox(height: 40),
                  SizedBox(
                    child: Text(
                      "Check received chat",
                      style: TextStyle(fontSize: 20),
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    child: Text(
                      textAlign: TextAlign.center,
                      inChatPageNameText.isEmpty
                          ? "Select a searchingUser to procced"
                          : inChatPageNameText,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          child: Icon(Icons.refresh_rounded),
          onPressed: () {
            selectedSearch = "Not Selected";
            inUserDataText = "";
            inChatUsersText = "";
            selectedSearchingUser = "Not Selected";
            inChatUserNameText = "";
            inChatPageNameText = "";
            searchingUsersForSelectedUser.clear();
            setState(() {});
          },
        ),
      );
    }
  }
}
