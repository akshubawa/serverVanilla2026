import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/update_admin_user.dart';

class EditChatUserDataId extends ConsumerStatefulWidget {
  const EditChatUserDataId({
    super.key,
    required this.onAdd,
    required this.dataEditUserDataId,
  });
  final Function(String userDataId, String userName) onAdd;
  final String dataEditUserDataId;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _EditChatUserDataIdState();
}

class _EditChatUserDataIdState extends ConsumerState<EditChatUserDataId> {
  List<Map<String, dynamic>> userDataDetails = [];
  List<String> userNames = [];
  List<String> userIds = [];
  List<Map<String, dynamic>> userDataSelected = [];
  String doesEmailExsist = "Select UserId to check";

  String selectedUserId2 = "Not selected";
  String selectedUserDataUserName = "Not selected";

  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _fetchUserData();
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
            .toList();
      });
    } catch (e) {
      print('Error fetching user data: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SizedBox(
        width: 480,
        height: 480,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            SizedBox(child: Text("Add UserName to\n")),
            SizedBox(
              width: 400,
              child: DropdownSearch<String>(
                popupProps: PopupProps.menu(
                  showSearchBox: true,
                  searchFieldProps: TextFieldProps(),
                  showSelectedItems: true,
                ),
                items: userNames,
                dropdownDecoratorProps: DropDownDecoratorProps(
                  dropdownSearchDecoration: InputDecoration(
                    labelText: "Select a Username",
                    hintText: "Search user",
                  ),
                ),
                onChanged: (selectedName) async {
                  doesEmailExsist = "Select UserId to check";
                  setState(() {
                    selectedUserId2 = "Not selected";
                    userIds.clear();
                    selectedUserDataUserName = selectedName!;

                    final something = userDataDetails
                        .where((user) => user['userName'] == selectedName)
                        .toList();
                    userIds = something
                        .map((user) => user['userId'] as String)
                        .toList();

                    setState(() {});
                  });
                },
                selectedItem: selectedUserDataUserName,
              ),
            ),
            SizedBox(height: 20),
            SizedBox(
              width: 400,
              child: DropdownSearch<String>(
                popupProps: PopupProps.menu(
                  showSearchBox: true,
                  searchFieldProps: TextFieldProps(),
                  showSelectedItems: true,
                ),
                items: userIds,
                dropdownDecoratorProps: DropDownDecoratorProps(
                  dropdownSearchDecoration: InputDecoration(
                    labelText: "Select a User ID",
                    hintText: "Search user ID",
                  ),
                ),
                onChanged: (selectedId) async {
                  userDataSelected = userDataDetails
                      .where(
                        (user) =>
                            user['userName'] == selectedUserDataUserName &&
                            user['userId'] == selectedId,
                      )
                      .toList();

                  bool userIdExist = await FirebaseUser.doesUserDocumentExist(
                    selectedId!,
                  );

                  doesEmailExsist = userIdExist
                      ? "Yes, Email exsists in the users collection"
                      : "No, Email does not exsists in users collection";

                  setState(() {
                    selectedUserId2 = selectedId;
                  });
                },
                selectedItem: selectedUserId2,
              ),
            ),
            SizedBox(height: 20),
            Text(doesEmailExsist),
            SizedBox(height: 20),
            if (isLoading) CircularProgressIndicator(),
            if (!isLoading)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SimpleBtn1(
                    text: "Cancel",
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    invertedColors: true,
                  ),
                  SizedBox(width: 40),
                  if (selectedUserId2 != "Not selected" &&
                      selectedUserDataUserName != "Not selected")
                    SimpleBtn1(
                      text: "Update",
                      onPressed: () async {
                        setState(() {
                          isLoading = true;
                        });
                        try {
                          String selectedUserDataId =
                              await FirebaseUserData.getDocIdByUserNameAndUserId(
                                userName: selectedUserDataUserName,
                                userId: selectedUserId2,
                              );
                          await NewFirebaseChats.changeChatUserDocumentId(
                            newUserDataId: selectedUserDataId,
                            newUserName: selectedUserDataUserName,
                            oldUserDataId: widget.dataEditUserDataId,
                          );

                          await NewFirebaseChats.cloneUsersInChatDocument(
                            previousUserDataId: widget.dataEditUserDataId,
                            newUserDataId: selectedUserDataId,
                          );

                          await NewFirebaseChats.deleteUserDataById(
                            prevUserDataId: widget.dataEditUserDataId,
                          );

                          widget.onAdd(
                            selectedUserDataId,
                            selectedUserDataUserName,
                          );

                          CustomToast.successToast(
                            context,
                            "Successful",
                            "UserDataId is updated",
                          );
                        } catch (e) {
                          CustomToast.failureToast(
                            context,
                            "Failed",
                            e.toString(),
                          );
                        }
                        setState(() {
                          isLoading = false;
                        });

                        Navigator.of(context).pop();
                      },
                      invertedColors: false,
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
