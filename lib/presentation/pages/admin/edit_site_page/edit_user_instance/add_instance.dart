import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/update_admin_user.dart';

class EditUserInstance extends ConsumerStatefulWidget {
  const EditUserInstance({super.key, required this.onEdit});

  final Function(String userDataId, String userName) onEdit;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _EditUserInstanceState();
}

class _EditUserInstanceState extends ConsumerState<EditUserInstance> {
  List<Map<String, dynamic>> userDataDetails = [];
  List<String> userNames = [];
  List<String> userIds = [];

  String selectedUserId2 = "Not selected";
  String selectedUserDataUserName = "Not selected";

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
        width: 600,
        height: 500,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            SizedBox(child: Text("Add User\n")),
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
                    selectedUserId2 = userIds.first;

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
                  // String selectedUserDataId =
                  //     await FirebaseUserData.getDocIdByUserNameAndUserId(
                  //         userName: selectedUserDataUserName,
                  //         userId: selectedId!);

                  setState(() {
                    selectedUserId2 = selectedId!;
                  });
                },
                selectedItem: selectedUserId2,
              ),
            ),
            SizedBox(height: 20),
            SizedBox(height: 10),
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
                      try {
                        String selectedUserDataId =
                            await FirebaseUserData.getDocIdByUserNameAndUserId(
                              userName: selectedUserDataUserName,
                              userId: selectedUserId2,
                            );
                        widget.onEdit(
                          selectedUserDataId,
                          selectedUserDataUserName,
                        );

                        // Navigator.of(context).pop();
                      } catch (e) {
                        // CustomToast.failureToast(
                        //     context, "Failed", "${e.toString()}");
                      }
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
