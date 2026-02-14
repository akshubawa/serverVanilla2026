import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_search.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';

class UpdateUserNameDialog extends ConsumerStatefulWidget {
  UpdateUserNameDialog({
    required this.selectedUsername,
    required this.selectedUserId,
    required this.selectedUserDataId,
    required this.onUpdateUsername,
    required this.typeOfUser,
    required this.currentUserType,
    Key? key,
  }) : super(key: key);

  final primaryColor = ColorManager.vanillaPrimary;
  final accentColor = const Color(0xffffffff);
  final String selectedUserId;
  final String selectedUserDataId;
  final String currentUserType;
  final Function onUpdateUsername;
  List<String> typeOfUser;
  final String selectedUsername;

  bool isCar = false;

  @override
  ConsumerState<UpdateUserNameDialog> createState() => _AddAdminDialogState();
}

class _AddAdminDialogState extends ConsumerState<UpdateUserNameDialog> {
  bool isLoading = false;
  String selectedUserType = "";

  TextEditingController userNameController = TextEditingController();
  @override
  void initState() {
    selectedUserType = widget.currentUserType;
    userNameController.text = widget.selectedUsername;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: 300,
        height: 250,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.0),
          boxShadow: [
            BoxShadow(
              offset: const Offset(12, 26),
              blurRadius: 50,
              spreadRadius: 0,
              color: Colors.grey.withOpacity(.1),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 8),
            const Text(
              "App Vanilla",
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              width: 210,
              child: TextField(
                controller: userNameController,
                textAlign: TextAlign.left,
                textInputAction: TextInputAction.go,
                decoration: const InputDecoration(
                  hintText: "Username",
                  hintStyle: TextStyle(fontSize: 14),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(width: 1, color: Colors.black),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(left: 40.0),
                child: Text("Select the type of user :"),
              ),
            ),
            DropdownButton<String>(
              alignment: Alignment.center,
              value: selectedUserType,
              onChanged: (String? newValue) async {
                setState(() {
                  selectedUserType = newValue!;
                });
              },
              items: widget.typeOfUser.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            if (isLoading) CircularProgressIndicator(),
            if (!isLoading)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SimpleBtn1(
                    text: "Cancel",
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    invertedColors: true,
                  ),
                  SimpleBtn1(
                    text: "Update",
                    onPressed: () async {
                      try {
                        setState(() {
                          isLoading = true;
                        });
                        await FirebaseUser.updateUserNameforall(
                          userId: widget.selectedUserId,
                          userDataId: widget.selectedUserDataId,
                          newUserName: userNameController.text,
                        );

                        await FirebaseSearch.updateSearchedUser(
                          userDataId: widget.selectedUserDataId,
                          newSearchedUserValue: userNameController.text,
                        );

                        await FirebaseSearch.updateSearchingUserDataId(
                          searchingUserDataId: widget.selectedUserDataId,
                          newSearchingUserValue: userNameController.text,
                        );

                        await FirebaseUserData.updateUserType(
                          newUserType: selectedUserType,
                          userDataId: widget.selectedUserDataId,
                        );

                        widget.onUpdateUsername(userNameController.text);
                        setState(() {
                          isLoading = false;
                        });
                        Navigator.of(context).pop();
                        CustomToast.successToast(
                          context,
                          "Updated the userName",
                          "Update to ${userNameController.text}",
                        );
                      } catch (e) {
                        print("An error occured on update");
                        CustomToast.failureToast(
                          context,
                          "Failed to update the userName ${userNameController.text}",
                          e.toString(),
                        );
                      }
                    },
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class SimpleBtn1 extends StatelessWidget {
  final String text;
  final Function() onPressed;
  final bool invertedColors;
  const SimpleBtn1({
    required this.text,
    required this.onPressed,
    this.invertedColors = false,
    super.key,
  });
  final primaryColor = ColorManager.vanillaPrimary;
  final accentColor = const Color(0xffffffff);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ButtonStyle(
        elevation: WidgetStateProperty.all(0),
        alignment: Alignment.center,
        side: WidgetStateProperty.all(
          BorderSide(width: 1, color: primaryColor),
        ),
        padding: WidgetStateProperty.all(
          const EdgeInsets.only(right: 25, left: 25, top: 0, bottom: 0),
        ),
        backgroundColor: WidgetStateProperty.all(
          invertedColors ? accentColor : primaryColor,
        ),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        ),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(
          color: invertedColors ? primaryColor : accentColor,
          fontSize: 16,
        ),
      ),
    );
  }
}
