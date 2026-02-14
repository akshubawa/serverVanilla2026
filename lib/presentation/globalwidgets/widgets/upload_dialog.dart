import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';

import 'package:file_picker/_internal/file_picker_web.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_excel/excel.dart';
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

class UploadXlsDialog extends ConsumerStatefulWidget {
  UploadXlsDialog({super.key});
  final primaryColor = const Color(0xff4338CA);
  final accentColor = const Color(0xffffffff);

  bool isCar = false;

  @override
  ConsumerState<UploadXlsDialog> createState() => _UploadXlsDialogState();
}

class _UploadXlsDialogState extends ConsumerState<UploadXlsDialog> {
  Uint8List? _fileBytes;
  String _fileName = "";

  final List<String> _firstColumnData = [];
  final List<String> _secondColumnData = [];
  final List _thirdColumnData = [];
  @override
  void initState() {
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
              "Vanilla Internet",
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            SizedBox(
              height: 100,
              child: Center(
                child: Text(_fileName.isEmpty ? "Not uploaded yet" : _fileName),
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
                  text: " Upload ",
                  onPressed: () async {
                    try {
                      FilePickerResult? result = await FilePicker.platform
                          .pickFiles();

                      if (result != null) {
                        setState(() {
                          _fileBytes = result.files.single.bytes!;
                          _fileName = result.files.single.name;
                        });
                        print("This the fileBytes");
                        print(_fileBytes);

                        try {
                          await _extractFirstColumnData();
                        } catch (e) {
                          CustomToast.failureToast(
                            context,
                            "Failed Extraction",
                            e.toString(),
                          );
                        }
                        if (_firstColumnData.length > 300 ||
                            _thirdColumnData.length > 300) {
                          CustomToast.failureToast(
                            context,
                            "Too many user",
                            "Limit to add user is 300",
                          );
                        } else {
                          await _createUser(_firstColumnData, _thirdColumnData);
                          await _uploadFile();
                        }
                      }
                    } catch (e) {
                      CustomToast.failureToast(context, "Failed", e.toString());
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

  Future<void> _createUser(List emails, List phones) async {
    for (int i = 1; i < emails.length; i++) {
      String email = emails[i];
      String phoneStr = phones[i].toString().replaceAll(RegExp(r'\D'), '');
      int phoneNumber = 0;

      try {
        phoneNumber = int.parse(phoneStr);
      } catch (e) {
        print("Failed to parse phone number: $phoneNumber");
        CustomToast.failureToast(
          context,
          "Invalid phone number",
          "$phoneNumber is not a valid number",
        );
        continue;
      }

      try {
        final String? user = await createUserWithEmailAndPassword(email);
        final userInfo = UserModel(
          userId: user ?? "",
          email: email,
          timeStamp: Timestamp.now(),
          phoneNumber: phoneNumber,
        );
        await ref.read(AddUserProvider(userInfo: userInfo).future);

        String getDefaultBackstory =
            await FirebaseSettings.getDefaultBackstory();
        String defaultProfilePic =
            await FirebaseSettings.getDefaultPersonProfile();
        List<Map<String, dynamic>> getDefaultPrompts =
            await FirebaseSettings.fetchDefaultPersonPrompts();

        String userDataId = await ref.read(
          addUserDataProvider(
            userInfo: UserData(
              userId: userInfo.userId,
              userName: email.isNotEmpty
                  ? email.split("@").first
                  : phoneNumber.toString(),
              userProfilePic: defaultProfilePic,
              tagLine: "",
              description: "",
              userDataId: "",
              userType: 'person',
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
          userName: email.isNotEmpty
              ? email.split("@").first
              : phoneNumber.toString(),
          prompts: getDefaultPrompts,
        );
        await DefaultChat.addDefaultPersonChat(
          myUserDataId: userDataId,
          myUserName: email.isNotEmpty
              ? email.split("@").first
              : phoneNumber.toString(),
          userType: "person",
        );

        await FirebaseUser.addUserName(
          userId: userInfo.userId,
          userDataId: userDataId,
          userName: email.isNotEmpty
              ? email.split("@").first
              : phoneNumber.toString(),
        );

        CustomToast.successToast(
          context,
          "Successfully created a user",
          "$email is created",
        );
      } catch (e) {
        CustomToast.failureToast(
          context,
          "Error storing user data for $email",
          e.toString(),
        );
      }
    }
  }

  Future<void> _extractFirstColumnData() async {
    if (_fileBytes != null) {
      var excel = Excel.decodeBytes(_fileBytes!);
      for (var table in excel.tables.keys) {
        for (var row in excel.tables[table]!.rows) {
          _firstColumnData.add(row[0]?.value ?? "");
          _secondColumnData.add(row[1]?.value ?? "");
          _thirdColumnData.add(row[2]?.value ?? "");
        }
      }
      setState(() {});
    }
  }

  Future<String?> createUserWithEmailAndPassword(String email) async {
    try {
      UserCredential userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: email,
            password: "1234@servervanilla2026.com",
          );

      String? userUid = userCredential.user?.uid;
      CustomToast.successToast(context, "User Created", email);
      return userUid;
    } catch (e) {
      CustomToast.failureToast(context, "Error creating user", e.toString());
      return null;
    }
  }

  Future<void> _uploadFile() async {
    if (_fileBytes == null) {
      print('No file selected');
      return;
    }

    try {
      FirebaseStorage storage = FirebaseStorage.instance;
      Reference ref = storage.ref().child('xls/$_fileName');
      UploadTask uploadTask = ref.putData(_fileBytes!);
      TaskSnapshot snapshot = await uploadTask.whenComplete(() {
        CustomToast.successToast(
          context,
          "File is uploaded to Storage",
          "Success",
        );
      });
    } catch (e) {
      CustomToast.failureToast(context, "File uploading failed", e.toString());
    }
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
