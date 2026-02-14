import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';

import 'package:servervanilla2026/data/firebase/chats/firebase_search.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/chats/chat_models/session.dart';
import 'package:servervanilla2026/domain/models/chats/search/search_model.dart';

import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/l10n/l1On.dart';
import 'package:servervanilla2026/presentation/pages/main/auth_pages/widget/anonymous_dialog.dart';

class LandingHeroSection extends ConsumerStatefulWidget {
  const LandingHeroSection({
    required this.focusNode,
    required this.headLine,
    required this.subHeadLine,
    required this.screenWidth,
    required this.searchTextHint,
    required this.otherUserDataId,
    required this.anonymousUserDataId,
    required this.heroRoleId,
    required this.myUserData,
    // required this.otherUserData,
    super.key,
  });
  final FocusNode focusNode;

  final String headLine;
  final String subHeadLine;
  final String otherUserDataId;
  final String searchTextHint;
  final double screenWidth;
  final String anonymousUserDataId;
  final String heroRoleId;
  final UserData? myUserData;
  // final UserData? otherUserData;

  @override
  ConsumerState<LandingHeroSection> createState() => _LandingHeroSectionState();
}

class _LandingHeroSectionState extends ConsumerState<LandingHeroSection> {
  // bool isAnonymous = true;
  UserData? myUserData;
  UserData? otherUserData;

  final TextEditingController textEdittingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 40),
            SizedBox(
              width: 540,
              height: 50,
              child: TextField(
                controller: textEdittingController,
                focusNode: widget.focusNode,
                autofocus: true,
                onSubmitted: (e) async {
                  try {
                    print("This is the anonymous before");
                    bool isAnonymous =
                        FirebaseAuth.instance.currentUser!.isAnonymous;
                    print("This is the anonymous $isAnonymous");
                    otherUserData =
                        await FirebaseUserData.getUserDataUsingDataId(
                          widget.otherUserDataId,
                        );
                    if (isAnonymous) {
                      // myUserData =
                      //     await FirebaseUserData.getUserDataUsingDataId(
                      //         widget.anonymousUserDataId);

                      // startChat(
                      //   prompts: textEdittingController.text.isEmpty
                      //       ? widget.searchTextHint
                      //       : textEdittingController.text,
                      //   otherUserDataId: otherUserData!.userDataId,
                      //   otherUserName: otherUserData!.userName,
                      //   myUserDataId: myUserData!.userDataId,
                      //   myUserName: myUserData!.userName,
                      // );

                      showDialog(
                        context: context,
                        builder: (context) {
                          return AnonymousDialog(
                            isHomeChat: true,
                            isAnonymous: true,
                            prompt: textEdittingController.text.isEmpty
                                ? widget.searchTextHint
                                : textEdittingController.text,
                            otherUserDataId: widget.otherUserDataId,
                            roleId: widget.heroRoleId,
                            // backText: widget.text,
                            // isPost: false,
                          );
                        },
                      );
                    } else {
                      print("in else case ${widget.myUserData!.userName}");
                      startChat(
                        prompts: textEdittingController.text.isEmpty
                            ? widget.searchTextHint
                            : textEdittingController.text,
                        otherUserDataId: otherUserData!.userDataId,
                        otherUserName: otherUserData!.userName,
                        myUserDataId: widget.myUserData!.userDataId,
                        myUserName: widget.myUserData!.userName,
                      );
                    }
                  } catch (e) {
                    print("an error 1 ${e.toString()}");
                  }
                },
                decoration: InputDecoration(
                  prefixIcon: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      onPressed: () async {
                        bool isAnonymous =
                            FirebaseAuth.instance.currentUser!.isAnonymous;
                        otherUserData =
                            await FirebaseUserData.getUserDataUsingDataId(
                              widget.otherUserDataId,
                            );
                        if (isAnonymous) {
                          myUserData =
                              await FirebaseUserData.getUserDataUsingDataId(
                                widget.anonymousUserDataId,
                              );

                          showDialog(
                            context: context,
                            builder: (context) {
                              return AnonymousDialog(
                                isHomeChat: true,
                                isAnonymous: true,
                                prompt: textEdittingController.text.isEmpty
                                    ? widget.searchTextHint
                                    : textEdittingController.text,
                                otherUserDataId: widget.otherUserDataId,
                                roleId: widget.heroRoleId,
                                // backText: widget.text,
                                // isPost: false,
                              );
                            },
                          );
                        } else {
                          startChat(
                            prompts: textEdittingController.text.isEmpty
                                ? widget.searchTextHint
                                : textEdittingController.text,
                            otherUserDataId: otherUserData!.userDataId,
                            otherUserName: otherUserData!.userName,
                            myUserDataId: widget.myUserData!.userDataId,
                            myUserName: widget.myUserData!.userName,
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ColorManager.vanillaPrimary,
                      ),
                      child: Text(
                        getLocalizedPageName(context, "Source"),
                        style: const TextStyle(color: ColorManager.white),
                      ),
                    ),
                  ),
                  suffixIcon: InkWell(
                    onTap: () async {
                      bool isAnonymous =
                          FirebaseAuth.instance.currentUser!.isAnonymous;
                      otherUserData =
                          await FirebaseUserData.getUserDataUsingDataId(
                            widget.otherUserDataId,
                          );
                      if (isAnonymous) {
                        myUserData =
                            await FirebaseUserData.getUserDataUsingDataId(
                              widget.anonymousUserDataId,
                            );

                        // startChat(
                        //   prompts: textEdittingController.text.isEmpty
                        //       ? widget.searchTextHint
                        //       : textEdittingController.text,
                        //   otherUserDataId: otherUserData!.userDataId,
                        //   otherUserName: otherUserData!.userName,
                        //   myUserDataId: myUserData!.userDataId,
                        //   myUserName: myUserData!.userName,
                        // );

                        showDialog(
                          context: context,
                          builder: (context) {
                            return AnonymousDialog(
                              isHomeChat: true,
                              isAnonymous: true,
                              prompt: textEdittingController.text.isEmpty
                                  ? widget.searchTextHint
                                  : textEdittingController.text,
                              otherUserDataId: widget.otherUserDataId,
                              roleId: widget.heroRoleId,
                              // backText: widget.text,
                              // isPost: false,
                            );
                          },
                        );
                      } else {
                        startChat(
                          prompts: textEdittingController.text.isEmpty
                              ? widget.searchTextHint
                              : textEdittingController.text,
                          otherUserDataId: otherUserData!.userDataId,
                          otherUserName: otherUserData!.userName,
                          myUserDataId: widget.myUserData!.userDataId,
                          myUserName: widget.myUserData!.userName,
                        );
                      }
                    },
                    child: const Icon(
                      Icons.send,
                      color: ColorManager.vanillaPrimary,
                    ),
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  hintText: widget.searchTextHint,
                  hintStyle: const TextStyle(color: Colors.grey),
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 10.0,
                    horizontal: 20.0,
                  ),
                  border: const OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(15.0)),
                  ),
                  enabledBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white, width: 1.0),
                    borderRadius: BorderRadius.all(Radius.circular(15.0)),
                  ),
                  focusedBorder: const OutlineInputBorder(
                    borderSide: BorderSide(color: Colors.white, width: 2.0),
                    borderRadius: BorderRadius.all(Radius.circular(15.0)),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ],
    );
  }

  void startChat({
    required String prompts,
    required String otherUserDataId,
    required String otherUserName,
    required String myUserDataId,
    required String myUserName,
  }) async {
    print("This are the otheUserName $otherUserName and id : $otherUserDataId");
    try {
      try {
        await FirebaseSearch.addToSearch(
          SearchModel(
            searchId: "",
            searchedText: prompts,
            userDataId: otherUserDataId,
            timeStamp: Timestamp.now(),
            searchingUser: myUserName,
            searchedUser: otherUserName,
            searchingUserDataId: myUserDataId,
          ),
        );
      } catch (e) {
        print("Error to search ${e.toString()}");
        CustomToast.failureToast(context, "Error to search", e.toString());
      }

      await NewFirebaseChats.addChatPage(
        myUserDataId: myUserDataId,
        myUserName: myUserName,
        otherUserName: otherUserName,
        otherUserDataId: otherUserDataId,
      );

      await NewFirebaseChats.addChatPage(
        myUserDataId: otherUserDataId,
        myUserName: otherUserName,
        otherUserName: myUserName,
        otherUserDataId: myUserDataId,
      );

      if (widget.heroRoleId.isNotEmpty) {
        Map<String, dynamic> roleDetails =
            await FirebaseUserData.getRoleDetailsbyId(
              userDataId: otherUserDataId,
              roleDocumentId: widget.heroRoleId,
            );
        if (roleDetails.isNotEmpty) {
          context.go(
            "/chat",
            extra: Session(
              isPost: false,
              otherUserDataId: otherUserDataId,
              myUserDataId: myUserDataId,
              promptOrPost: prompts,
              trigger: true,
              isHomeChat: false,
              userRole: roleDetails['roleName'],
              roleDescription: roleDetails['roleDescription'],
              backText: '',
            ),
          );
        } else {
          print("else role block ");
          context.go(
            "/chat",
            extra: Session(
              isPost: false,
              otherUserDataId: otherUserDataId,
              myUserDataId: myUserDataId,
              promptOrPost: prompts,
              trigger: true,
              isHomeChat: false,
              backText: '',
            ),
          );
        }
      } else {
        context.go(
          "/chat",
          extra: Session(
            isPost: false,
            otherUserDataId: otherUserDataId,
            myUserDataId: myUserDataId,
            promptOrPost: prompts,
            trigger: true,
            backText: '',
            isHomeChat: false,
          ),
        );
      }
    } catch (e) {
      CustomToast.failureToast(context, "Error chats", e.toString());
      print("Error to chats ${e.toString()}");
    }
  }
}
