import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_search.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/update_admin_user.dart';

class AddSearchingUserData extends ConsumerStatefulWidget {
  const AddSearchingUserData({
    super.key,
    required this.dataEditSearchingUserName,
    required this.dataEditSearchedUserName,
  });

  final String dataEditSearchingUserName;
  final String dataEditSearchedUserName;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddSearchingUserDataState();
}

class _AddSearchingUserDataState extends ConsumerState<AddSearchingUserData> {
  List<Map<String, dynamic>> userDataDetails = [];
  List<String> userNames = [];
  List<String> userIds = [];
  List<Map<String, dynamic>> userDataSelected = [];
  String doesEmailExsist = "Select UserId to check";

  String selectedUserId2 = "Not selected";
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

      doesEmailExsist = "Select UserId to check";
      setState(() {
        final something = userDataDetails
            .where(
              (user) => user['userName'] == widget.dataEditSearchingUserName,
            )
            .toList();
        selectedUserId2 = "Not selected";
        userIds.clear();

        userIds = something.map((user) => user['userId'] as String).toList();

        setState(() {});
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
            SizedBox(
              child: Text(
                textAlign: TextAlign.center,
                "Add UserDataId for\nSearched: ${widget.dataEditSearchedUserName} \nSearching: ${widget.dataEditSearchingUserName}",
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
                            user['userName'] ==
                                widget.dataEditSearchingUserName &&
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
                  if (selectedUserId2 != "Not selected")
                    SimpleBtn1(
                      text: "Update",
                      onPressed: () async {
                        setState(() {
                          isLoading = true;
                        });
                        try {
                          String selectedUserDataId =
                              await FirebaseUserData.getDocIdByUserNameAndUserId(
                                userName: widget.dataEditSearchingUserName,
                                userId: selectedUserId2,
                              );
                          await FirebaseSearch.updateSearchDocuments(
                            searchedUser: widget.dataEditSearchedUserName,
                            searchingUser: widget.dataEditSearchingUserName,
                            newSearchingUserDataId: selectedUserDataId,
                          );

                          CustomToast.successToast(
                            context,
                            "Successful",
                            "Updated UserDataId",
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
