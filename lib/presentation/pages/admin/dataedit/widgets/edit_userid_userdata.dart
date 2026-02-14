import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/domain/providers/user/users/firebase_users.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/update_username_dialog.dart';

class EditUserIdUserData extends ConsumerStatefulWidget {
  const EditUserIdUserData({
    super.key,
    required this.dataEditUserDataId,
    required this.onEdit,
    this.userName = "",
  });

  final String dataEditUserDataId;
  final Function(String userDataId, String userId) onEdit;

  final String userName;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _EditUserIdUserDataState();
}

class _EditUserIdUserDataState extends ConsumerState<EditUserIdUserData> {
  List<Map<String, dynamic>> userEmails = [];
  List<Map<String, dynamic>> filteredUsers = [];
  String? selectedEmail = "Not selected";
  String? selectedUserId = "Not selected";
  List<Map<String, dynamic>> userDataInUser = [];
  bool isLoading1 = false;
  @override
  Widget build(BuildContext context) {
    final allUsers = ref.watch(streamAllUsersProvider);
    return Dialog(
      child: SizedBox(
        width: 400,
        height: 400,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            allUsers.when(
              data: (data) {
                userEmails = data.map((user) {
                  final userId = user['userId'];
                  final email = user['email'];
                  return {'userId': userId, 'email': email};
                }).toList();

                filteredUsers = selectedEmail != null
                    ? userEmails
                          .where((user) => user['email'] == selectedEmail)
                          .toList()
                    : [];

                List<String> emails = userEmails
                    .map((user) => user['email'] as String)
                    .toSet()
                    .toList();

                return Column(
                  children: [
                    SizedBox(height: 40),
                    Center(
                      child: Text(
                        "Edit userId for \n${widget.userName}",
                        style: TextStyle(fontSize: 24, color: Colors.black),
                      ),
                    ),
                    SizedBox(height: 40),
                    SizedBox(
                      width: 300,
                      child: DropdownSearch<String>(
                        popupProps: const PopupProps.menu(
                          showSearchBox: true,
                          searchFieldProps: TextFieldProps(),
                          showSelectedItems: true,
                        ),
                        items: emails,
                        dropdownDecoratorProps: const DropDownDecoratorProps(
                          dropdownSearchDecoration: InputDecoration(
                            labelText: "Select Email",
                            hintText: "Search email",
                          ),
                        ),
                        onChanged: (selectedEmail) {
                          setState(() {
                            this.selectedEmail = selectedEmail;
                            selectedUserId = null;
                            userDataInUser.clear();
                          });
                        },
                        selectedItem: selectedEmail,
                      ),
                    ),
                    SizedBox(height: 20),
                    if (filteredUsers.isNotEmpty)
                      SizedBox(
                        width: 300,
                        child: DropdownSearch<String>(
                          popupProps: const PopupProps.menu(
                            showSearchBox: true,
                            searchFieldProps: TextFieldProps(),
                            showSelectedItems: true,
                          ),
                          items: filteredUsers
                              .map((user) => user['userId'] as String)
                              .toList(),
                          dropdownDecoratorProps: const DropDownDecoratorProps(
                            dropdownSearchDecoration: InputDecoration(
                              labelText: "Select User ID",
                              hintText: "Search user ID",
                            ),
                          ),
                          onChanged: (selectedUserId) async {
                            setState(() {
                              isLoading1 = true;
                            });

                            final selectedUser = data.firstWhere(
                              (user) => user['userId'] == selectedUserId,
                              orElse: () => {},
                            );

                            // final selectedUserData =
                            //     selectedUser['userData'] as List<dynamic>;

                            // userDataInUser = selectedUserData
                            //     .map((item) => item as Map<String, dynamic>)
                            //     .toList();

                            print("This is userData $userDataInUser");

                            if (selectedUser != null) {
                              final userId = selectedUser['userId'];

                              setState(() {
                                this.selectedUserId = userId;
                                selectedUserId = selectedUserId;
                                isLoading1 = false;
                              });
                            }
                          },
                          selectedItem: selectedUserId,
                        ),
                      ),
                    SizedBox(height: 40),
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
                        SimpleBtn1(
                          text: "Update",
                          onPressed: () async {
                            try {
                              await FirebaseUser.addUserName(
                                userId: selectedUserId!,
                                userDataId: widget.dataEditUserDataId,
                                userName: widget.userName,
                              );
                              await FirebaseUserData.updateUserIdWithUserDataIdInUserData(
                                newDocId: selectedUserId!,
                                userDataId: widget.dataEditUserDataId,
                              );

                              widget.onEdit(
                                widget.dataEditUserDataId,
                                selectedUserId!,
                              );
                              Navigator.of(context).pop();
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
                          },
                          invertedColors: false,
                        ),
                      ],
                    ),
                  ],
                );
              },
              error: (error, stackTrace) => Text('Error: $error $stackTrace'),
              loading: () => const Center(child: CircularProgressIndicator()),
            ),
          ],
        ),
      ),
    );
  }
}
