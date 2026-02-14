import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';

class UpdateAdminDialog extends ConsumerStatefulWidget {
  UpdateAdminDialog({
    Key? key,
    required this.previousMail,
    required this.oldUserId,
  }) : super(key: key);
  final primaryColor = ColorManager.vanillaPrimary;
  final accentColor = const Color(0xffffffff);

  bool isCar = false;

  final String previousMail;
  final String oldUserId;

  @override
  ConsumerState<UpdateAdminDialog> createState() => _UpdateAdminDialogState();
}

class _UpdateAdminDialogState extends ConsumerState<UpdateAdminDialog> {
  bool isLoading = false;
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();
  @override
  void initState() {
    emailController.text = widget.previousMail;
    passwordController.text = "SomeThing";
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: 300,
        height: 450,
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
              "Vanilla Internet",
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              height: 40,
              child: Text(
                textAlign: TextAlign.center,
                "Previous mail :\n${widget.previousMail}",
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: 210,
              child: TextField(
                controller: emailController,
                textAlign: TextAlign.left,
                textInputAction: TextInputAction.go,
                onChanged: (value) {},
                decoration: const InputDecoration(
                  hintText: "Email ",
                  hintStyle: TextStyle(fontSize: 14),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(width: 1, color: Colors.black),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const SizedBox(height: 20),
            SizedBox(
              width: 210,
              child: TextFormField(
                controller: passwordController,
                textAlign: TextAlign.left,
                textInputAction: TextInputAction.go,
                onChanged: (value) {},
                decoration: const InputDecoration(
                  hintText: "Password",
                  hintStyle: TextStyle(fontSize: 14),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(width: 1, color: Colors.black),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                if (isLoading) CircularProgressIndicator(),
                if (!isLoading)
                  SimpleBtn1(
                    text: "Cancel",
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    invertedColors: true,
                  ),
                if (!isLoading)
                  SimpleBtn1(
                    text: " Update ",
                    onPressed: () async {
                      setState(() {
                        isLoading = true;
                      });
                      print("Old User ID: ${widget.oldUserId}");
                      print("tapped on admin");

                      if (emailController.text.contains("@") &&
                          passwordController.text.length >= 6) {
                        try {
                          UserCredential userCredential = await FirebaseAuth
                              .instance
                              .createUserWithEmailAndPassword(
                                email: emailController.text,
                                password: passwordController.text,
                              );

                          String? userUid = userCredential.user?.uid;
                          print("Thisis new userId $userUid");
                          await FirebaseUser.changeEmailDeleteUser(
                            oldDocId: widget.oldUserId,
                            newDocId: userUid ??'',
                            newEmail: emailController.text,
                          );

                          await FirebaseUserData.updateUserIdInUserData(
                            newDocId: userUid ??'',
                            oldDocId: widget.oldUserId,
                          );

                          Navigator.of(context).pop();
                          CustomToast.successToast(
                            context,
                            "Successfuly updated mail",
                            "Mail is now ${emailController.text}",
                          );
                        } catch (e) {
                          CustomToast.failureToast(
                            context,
                            "Error creating user",
                            e.toString(),
                          );
                        }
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
  final primaryColor = ColorManager.primaryColor;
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
