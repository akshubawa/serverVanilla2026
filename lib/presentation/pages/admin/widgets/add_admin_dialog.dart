import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_prompts.dart';
import 'package:servervanilla2026/data/firebase/admin/settings/firebase_settings.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/functions/chat/default_chat.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/models/user/users/user_model.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/domain/providers/user/users/firebase_users.dart';

class AddAdminDialog extends ConsumerStatefulWidget {
  AddAdminDialog({Key? key}) : super(key: key);
  final primaryColor = const Color(0xff4338CA);
  final accentColor = const Color(0xffffffff);

  bool isCar = false;

  @override
  ConsumerState<AddAdminDialog> createState() => _AddAdminDialogState();
}

class _AddAdminDialogState extends ConsumerState<AddAdminDialog> {
  @override
  Widget build(BuildContext context) {
    final TextEditingController userNameController = TextEditingController();
    final TextEditingController emailController = TextEditingController();
    final TextEditingController phoneController = TextEditingController();
    final TextEditingController passwordController = TextEditingController();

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
              width: 210,
              child: TextField(
                controller: userNameController,
                textAlign: TextAlign.left,
                textInputAction: TextInputAction.go,
                onChanged: (value) {},
                decoration: const InputDecoration(
                  hintText: "Username",
                  hintStyle: TextStyle(fontSize: 14),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(width: 1, color: Colors.black),
                  ),
                ),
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
            SizedBox(
              width: 210,
              child: TextField(
                controller: phoneController,
                textAlign: TextAlign.left,
                textInputAction: TextInputAction.go,
                onChanged: (value) {},
                decoration: const InputDecoration(
                  hintText: "Phone no",
                  hintStyle: TextStyle(fontSize: 14),
                  enabledBorder: UnderlineInputBorder(
                    borderSide: BorderSide(width: 1, color: Colors.black),
                  ),
                ),
              ),
            ),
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
                SimpleBtn1(
                  text: "Cancel",
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  invertedColors: true,
                ),
                SimpleBtn1(
                  text: " Create ",
                  onPressed: () async {
                    if (emailController.text.contains("@") &&
                        passwordController.text.length >= 6 &&
                        userNameController.text.isNotEmpty) {
                      try {
                        UserCredential userCredential = await FirebaseAuth
                            .instance
                            .createUserWithEmailAndPassword(
                              email: emailController.text,
                              password: passwordController.text,
                            );

                        String? userUid = userCredential.user?.uid;
                        final userInfo = UserModel(
                          userId: userUid??'',
                          email: emailController.text,
                          timeStamp: Timestamp.now(),
                          phoneNumber: phoneController.text.isNotEmpty
                              ? int.parse(phoneController.text)
                              : 0,
                        );
                        await ref.read(
                          AddUserProvider(userInfo: userInfo).future,
                        );

                        String getDefaultBackstory =
                            await FirebaseSettings.getDefaultBackstory();
                        String defaultProfilePic =
                            await FirebaseSettings.getDefaultPersonProfile();
                        List<Map<String, dynamic>> getDefaultPrompts =
                            await FirebaseSettings.fetchDefaultPersonPrompts();

                        String userDataId = await ref.read(
                          addUserDataProvider(
                            userInfo: UserData(
                              userType: 'person',
                              userId: userInfo.userId,
                              userName: userNameController.text,
                              userProfilePic: defaultProfilePic,
                              tagLine: "",
                              description: "",
                              userDataId: "",
                              timeStamp: Timestamp.now(),
                            ),
                          ).future,
                        );

                        await FirebaseUserData.addSystemPrompt(
                          userDataId,
                          'backStory',
                          getDefaultBackstory,
                        );

                        await FirebasePrompts.addDefaultPrompts(
                          userDataId: userDataId,
                          userName: userNameController.text,
                          prompts: getDefaultPrompts,
                        );
                        await DefaultChat.addDefaultPersonChat(
                          myUserDataId: userDataId,
                          myUserName: userNameController.text,
                          userType: "person",
                        );

                        await FirebaseUser.addUserName(
                          userId: userInfo.userId,
                          userDataId: userDataId,
                          userName: userNameController.text,
                        );

                        Navigator.of(context).pop();
                        CustomToast.successToast(
                          context,
                          "User Created",
                          emailController.text,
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
