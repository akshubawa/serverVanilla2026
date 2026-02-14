import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';

class DataChatsConsistency extends ConsumerStatefulWidget {
  const DataChatsConsistency({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _DataChatsConsistencyState();
}

class _DataChatsConsistencyState extends ConsumerState<DataChatsConsistency> {
  String inUserDataText = "";
  String? selectedChatUserName = "Not selected";
  String? selectedChatUserDataId = "Not selected";
  List<String> userNamesChat = [];
  List<Map<String, dynamic>> userChatDetails = [];
  List<String> userChatDataIds = [];

  @override
  void initState() {
    super.initState();
    _fetchChatData();
    checkAdmin();
  }

  bool isAdmin = false;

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

  Future<void> _fetchChatData() async {
    try {
      CollectionReference userDataCollection = FirebaseFirestore.instance
          .collection('userChats');
      QuerySnapshot querySnapshot = await userDataCollection.get();

      setState(() {
        userChatDetails = querySnapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return {
            'userDataId': data['userDataId'],
            'userName': data['userName'],
          };
        }).toList();

        userNamesChat = userChatDetails
            .map((user) => user['userName'] as String)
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
    if (!isAdmin) {
      return Scaffold(
        body: Center(child: Text("You don't have access to this page")),
      );
    } else {
      return Scaffold(
        body: SingleChildScrollView(
          child: SizedBox(
            height: screenHeight,
            width: screenWidth,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    SizedBox(height: 40),
                    SizedBox(
                      child: Text(
                        "UserData Collection",
                        style: TextStyle(fontSize: 30),
                      ),
                    ),
                    SizedBox(height: 40),
                    SizedBox(
                      child: Text(
                        textAlign: TextAlign.center,
                        inUserDataText.isEmpty
                            ? "Select a userDataId to procced"
                            : inUserDataText,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    SizedBox(height: 40),
                    SizedBox(
                      child: Text(
                        "User Chats Collection",
                        style: TextStyle(fontSize: 30),
                      ),
                    ),
                    SizedBox(height: 40),
                    SizedBox(
                      height: 60,
                      width: 300,
                      child: DropdownSearch<String>(
                        popupProps: const PopupProps.menu(
                          showSearchBox: true,
                          searchFieldProps: TextFieldProps(),
                          showSelectedItems: true,
                        ),
                        items: userNamesChat,
                        dropdownDecoratorProps: const DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            labelText: "Select chat user",
                            hintText: "Search user",
                          ),
                        ),
                        onChanged: (selectedName) async {
                          final temporary = userChatDetails
                              .where((user) => user['userName'] == selectedName)
                              .toList();

                          userChatDataIds = temporary
                              .map((user) => user['userDataId'] as String)
                              .toList();
                          setState(() {});
                        },
                        selectedItem: selectedChatUserName,
                      ),
                    ),
                    SizedBox(
                      height: 60,
                      width: 300,
                      child: DropdownSearch<String>(
                        popupProps: const PopupProps.menu(
                          showSearchBox: true,
                          searchFieldProps: TextFieldProps(),
                          showSelectedItems: true,
                        ),
                        items: userChatDataIds,
                        dropdownDecoratorProps: const DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            labelText: "Select UserDataId",
                            hintText: "Search user",
                          ),
                        ),
                        onChanged: (selectedUserChatId) async {
                          inUserDataText =
                              await FirebaseUserData.checkUserDataIdExists(
                                selectedUserChatId!,
                              );

                          setState(() {});
                        },
                        selectedItem: selectedChatUserDataId,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          child: Icon(Icons.refresh_rounded),
          onPressed: () {
            selectedChatUserName = "Not Selected";
            selectedChatUserDataId = "Not Selected";
            inUserDataText = "";
            setState(() {});
          },
        ),
      );
    }
  }
}
