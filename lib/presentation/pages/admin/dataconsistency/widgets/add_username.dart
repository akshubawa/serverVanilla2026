import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_prompts.dart';
import 'package:servervanilla2026/data/firebase/admin/settings/firebase_settings.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';

import 'package:servervanilla2026/data/functions/chat/default_chat.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/update_admin_user.dart';

class AddUserDataUsername extends ConsumerStatefulWidget {
  const AddUserDataUsername({
    super.key,
    required this.userName,
    required this.onAdd,
  });

  final String userName;
  final Function onAdd;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AddUserDataUsernameState();
}

class _AddUserDataUsernameState extends ConsumerState<AddUserDataUsername> {
  final TextEditingController userNameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    userNameController.text = widget.userName;
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: SizedBox(
        width: 300,
        height: 150,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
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
                  text: "Add",
                  onPressed: () async {
                    if (userNameController.text.isEmpty) {
                      CustomToast.failureToast(context, "type the user", "");
                    } else {
                      try {
                        String getDefaultBackstory =
                            await FirebaseSettings.getDefaultBackstory();
                        String defaultProfilePic =
                            await FirebaseSettings.getDefaultPersonProfile();
                        List<Map<String, dynamic>> getDefaultPrompts =
                            await FirebaseSettings.fetchDefaultPersonPrompts();
                        String userDataId = await ref.read(
                          addUserDataProvider(
                            userInfo: UserData(
                              userId: "defaultinsearchees",
                              userName: userNameController.text,
                              userProfilePic: defaultProfilePic,
                              tagLine: "",
                              description: "",
                              userType: 'person',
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

                        CustomToast.successToast(context, "Username added", "");
                        widget.onAdd();
                        Navigator.of(context).pop();
                      } catch (e) {
                        print("Failed ${e.toString()}");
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
