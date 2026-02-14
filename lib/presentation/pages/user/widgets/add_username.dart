import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_prompts.dart';
import 'package:servervanilla2026/data/firebase/admin/settings/firebase_settings.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/functions/chat/default_chat.dart';
import 'package:servervanilla2026/domain/models/user/posts/post_model.dart';

import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/user/posts/posts_provider.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/add_dialog.dart';

class AddUserName extends ConsumerStatefulWidget {
  const AddUserName({
    super.key,
    required this.onPress,
    required this.userNameController,
    this.isEditUserName = false,
    required this.typeOfUser,
    required this.usersDataList,
  });
  final Function onPress;
  final bool isEditUserName;
  final TextEditingController userNameController;
  final List<String> typeOfUser;
  final List<Map<String, dynamic>> usersDataList;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AddUserNameState();
}

class _AddUserNameState extends ConsumerState<AddUserName> {
  String selectedUserType = "system";

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: 300,
        height: 240,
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
            const SizedBox(height: 6),
            SizedBox(
              width: 210,
              child: TextField(
                controller: widget.userNameController,
                textAlign: TextAlign.left,
                textInputAction: TextInputAction.go,
                onChanged: (value) {},
                decoration: InputDecoration(
                  hintText: widget.isEditUserName
                      ? "Edit userName"
                      : "Add userName",
                  hintStyle: const TextStyle(fontSize: 14),
                  enabledBorder: const UnderlineInputBorder(
                    borderSide: BorderSide(width: 1, color: Colors.black),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: EdgeInsets.only(left: 40.0),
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
                setState(() {});
              },
              items: widget.typeOfUser.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
            const SizedBox(height: 20),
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
                  text: widget.isEditUserName ? "Edit" : "Add",
                  onPressed: () async {
                    if (widget.userNameController.text.isEmpty) {
                      // Provide feedback to the user (e.g., show a Snackbar or a dialog)
                      CustomToast.failureToast(
                        context,
                        "Failed to add",
                        "Empty username",
                      );
                      return;
                    }
                    String defaultBackStory = "";
                    String defaultProfilePic = "";
                    String defaultBackText = "";
                    String defaultPost = "";
                    List<Map<String, dynamic>> getDefaultPrompts = [];
                    try {
                      defaultBackStory =
                          await FirebaseSettings.getDefaultBackstory();
                      defaultProfilePic =
                          await FirebaseSettings.getDefaultPersonProfile();
                      getDefaultPrompts =
                          await FirebaseSettings.fetchDefaultPersonPrompts();
                      defaultBackText =
                          await FirebaseSettings.getUserPostBackText();
                      defaultPost = await FirebaseSettings.getUserDefaultPost();
                      if (selectedUserType == 'system') {
                        defaultBackStory =
                            await FirebaseSettings.getSystemBackStory();
                        defaultProfilePic =
                            await FirebaseSettings.getDefaultSystemProfile();
                        getDefaultPrompts =
                            await FirebaseSettings.fetchDefaultSystemPrompts();
                        defaultBackText =
                            await FirebaseSettings.getSystemPostBackText();

                        defaultPost =
                            await FirebaseSettings.getSystemDefaultPost();
                      }

                      String newUserDataId = await ref.read(
                        addUserDataProvider(
                          userInfo: UserData(
                            userId: FirebaseAuth.instance.currentUser!.uid,
                            userName: widget.userNameController.text,
                            userProfilePic: defaultProfilePic,
                            tagLine: "",
                            description: "",
                            userDataId: "",
                            timeStamp: Timestamp.now(),
                            userType: selectedUserType,
                          ),
                        ).future,
                      );

                      await FirebaseUserData.addSystemPrompt(
                        newUserDataId,
                        'backStory',
                        defaultBackStory,
                      );

                      await FirebasePrompts.addDefaultPrompts(
                        userDataId: newUserDataId,
                        userName: widget.userNameController.text,
                        prompts: getDefaultPrompts,
                      );

                      await DefaultChat.addDefaultPersonChat(
                        myUserDataId: newUserDataId,
                        myUserName: widget.userNameController.text,
                        userType: selectedUserType,
                      );
                      await FirebaseUser.addUserName(
                        userId: FirebaseAuth.instance.currentUser!.uid,
                        userDataId: newUserDataId,
                        userName: widget.userNameController.text,
                      );

                      PostModel newPost = PostModel(
                        imageUrl: defaultPost,
                        videoUrl: '',
                        isVideo: false,
                        language: 'en',
                        isVisible: true,
                        position: 1,
                        postId: '',
                        text: defaultBackText,
                        timeStamp: Timestamp.now(),
                      );
                      await ref.read(
                        addPostCollectionProvider(
                          userDataId: newUserDataId,
                          userName: widget.userNameController.text,
                          postCollection: newPost,
                        ).future,
                      );

                      widget.onPress(newUserDataId);
                      setState(() {});

                      Navigator.of(context).pop();
                      CustomToast.successToast(
                        context,
                        "Success",
                        "Created username",
                      );
                    } catch (e) {
                      CustomToast.failureToast(
                        context,
                        "Failed to add",
                        "Error :${e.toString()}",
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
