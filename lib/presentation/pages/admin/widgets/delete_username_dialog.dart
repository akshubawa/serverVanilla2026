import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_search.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/firebase/user/details/firebase_userdetails.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/domain/providers/user/posts/posts_provider.dart';
import 'package:servervanilla2026/domain/providers/user/prompts/firebase_prompts.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';

class DeleteUserNameDialog extends ConsumerStatefulWidget {
  DeleteUserNameDialog({
    Key? key,
    required this.selectedUser,
    required this.userId,
    required this.userDataId,
    required this.userUserData,
    this.onDelete,
  }) : super(key: key);
  String selectedUser;
  final String userId;
  final String userDataId;

  final List<String> userUserData;
  final Function()? onDelete;

  final primaryColor = const Color(0xff4338CA);
  final accentColor = const Color(0xffffffff);

  @override
  ConsumerState<DeleteUserNameDialog> createState() =>
      _DeleteUserNameDialogState();
}

class _DeleteUserNameDialogState extends ConsumerState<DeleteUserNameDialog> {
  bool isLoading = false;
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
            const CircleAvatar(
              backgroundColor: Colors.red,
              radius: 25,
              child: Icon(IconlyBold.danger, size: 36, color: Colors.white),
            ),
            const SizedBox(height: 15),
            const Text(
              "Are you sure?",
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              textAlign: TextAlign.center,
              "This will delete the ${widget.selectedUser} details",
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                if (isLoading) CircularProgressIndicator(),
                if (!isLoading)
                  SimpleBtn1(
                    text: "Delete",
                    onPressed: () async {
                      setState(() {
                        isLoading = true;
                      });
                      try {
                        UserData? userInfoData =
                            await FirebaseUserData.getUserDataWithUserId(
                              userDataId: widget.userDataId,
                              expectedUserId: widget.userId,
                            );

                        if (userInfoData == null) {
                          await FirebaseUser.deleteUserName(
                            userDataId: widget.userDataId,
                            userId: widget.userId,
                          );

                          if (widget.userUserData.isNotEmpty) {
                            widget.userUserData.remove(widget.selectedUser);
                            widget.selectedUser = widget.userUserData.first;
                          }
                          if (widget.onDelete != null) {
                            widget.onDelete!();
                          }
                          CustomToast.successToast(
                            context,
                            "UserName deleted",
                            "Successfully deleted just from users ${widget.selectedUser}",
                          );
                        }

                        if (userInfoData != null) {
                          await ref.read(
                            deleteUserDataPromptsProvider(
                              userDataId: widget.userDataId,
                            ).future,
                          );
                          await ref.read(
                            deleteUserDataPostsProvider(
                              userDataId: widget.userDataId,
                            ).future,
                          );

                          await ref.read(
                            deleteUserDataSubcollectionProvider(
                              userDataId: widget.userDataId,
                              subCollection: "following",
                            ).future,
                          );
                          await ref.read(
                            deleteUserDataSubcollectionProvider(
                              userDataId: widget.userDataId,
                              subCollection: "followers",
                            ).future,
                          );
                          await ref.read(
                            deleteUserDataSubcollectionProvider(
                              userDataId: widget.userDataId,
                              subCollection: "otherslikedProfile",
                            ).future,
                          );

                          await ref.read(
                            deleteUserDataSubcollectionProvider(
                              userDataId: widget.userDataId,
                              subCollection: "likedChats",
                            ).future,
                          );

                          await ref.read(
                            deleteUserDataSubcollectionProvider(
                              userDataId: widget.userDataId,
                              subCollection: "followers",
                            ).future,
                          );
                          await ref.read(
                            deleteUserDataSubcollectionProvider(
                              userDataId: widget.userDataId,
                              subCollection: "systemPrompts",
                            ).future,
                          );

                          await ref.read(
                            deleteUserDataSubcollectionProvider(
                              userDataId: widget.userDataId,
                              subCollection: "userRoles",
                            ).future,
                          );
                          await ref.read(
                            deleteUserDataSubcollectionProvider(
                              userDataId: widget.userDataId,
                              subCollection: "roleMap",
                            ).future,
                          );

                          await ref.read(
                            deleteUserDataProvider(
                              userDataId: widget.userDataId,
                            ).future,
                          );
                          await FirebaseUserDetails.deleteUserDataCollection(
                            userDataId: widget.userDataId,
                          );

                          await FirebaseUser.deleteUserName(
                            userDataId: widget.userDataId,
                            userId: widget.userId,
                          );

                          await NewFirebaseChats.deleteChatUser(
                            userDataId: widget.userDataId,
                          );

                          await NewFirebaseChats.deletePages(
                            pageDocumentId: userInfoData.userDataId,
                          );
                          await FirebaseSearch.deleteSearchByUserDataId(
                            userDataId: widget.userDataId,
                          );

                          if (widget.userUserData.isNotEmpty) {
                            widget.userUserData.remove(widget.selectedUser);
                            widget.selectedUser = widget.userUserData.first;
                          }
                          if (widget.onDelete != null) {
                            widget.onDelete!();
                          }
                          CustomToast.successToast(
                            context,
                            "UserName deleted",
                            "Successfully deleted ${widget.selectedUser}",
                          );
                        }

                        setState(() {});
                      } catch (e) {
                        CustomToast.failureToast(
                          context,
                          "failed to delete",
                          e.toString(),
                        );
                      }
                      setState(() {
                        isLoading = false;
                      });

                      Navigator.of(context).pop();
                    },
                  ),
                if (!isLoading)
                  SimpleBtn1(
                    text: "Cancel",
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    invertedColors: true,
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
  final primaryColor = ColorManager.alertColor;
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
