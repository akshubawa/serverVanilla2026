import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';

class EditRouteUsersDialog extends ConsumerStatefulWidget {
  const EditRouteUsersDialog({
    super.key,
    required this.onEdit,
    required this.previousUser,
    required this.previousPosition,
  });
  final String previousUser;
  final int previousPosition;
  final Function(String, String, int) onEdit;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _EditRouteUsersDialogState();
}

class _EditRouteUsersDialogState extends ConsumerState<EditRouteUsersDialog> {
  List<Map<String, dynamic>> userDataDetails = [];
  List<String> userNames = [];
  List<String> userIds = [];
  List<Map<String, dynamic>> userDataSelected = [];
  String doesEmailExsist = "Select UserId to check";

  String selectedUserId2 = "Not selected";
  String selectedUserDataUserName = "Not selected";
  String selectedUserDataId = "";

  final TextEditingController _usersPositionController =
      TextEditingController();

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

  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SizedBox(
        width: 460,
        height: 400,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("Current selected user is :", textAlign: TextAlign.center),
            Text(
              "${widget.previousUser} : ${widget.previousPosition} ",
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 10),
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

                  selectedUserDataId =
                      await FirebaseUserData.getDocIdByUserNameAndUserId(
                        userName: selectedUserDataUserName,
                        userId: selectedId!,
                      );

                  setState(() {
                    selectedUserId2 = selectedId;
                  });
                },
                selectedItem: selectedUserId2,
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: 120,
              child: TextField(
                controller: _usersPositionController,
                decoration: InputDecoration(hintText: "Enter Position"),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              ),
            ),
            const SizedBox(height: 40),
            isLoading
                ? CircularProgressIndicator()
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () async {
                          setState(() {
                            isLoading = true;
                          });
                          int position = int.parse(
                            _usersPositionController.text,
                          );
                          widget.onEdit(
                            selectedUserDataUserName,
                            selectedUserDataId,
                            position,
                          );
                          setState(() {
                            isLoading = false;
                          });
                          Navigator.of(context).pop();
                        },
                        child: const Text("Confirm"),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text("Cancel"),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
