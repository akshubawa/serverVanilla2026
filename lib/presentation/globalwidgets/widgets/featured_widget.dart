import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flip_card/flip_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:flip_card/flip_card.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:popover/popover.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/domain/models/chats/search/search_model.dart';
import 'package:servervanilla2026/domain/models/chats/chat_models/session.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/admin/admin_provider/firebase_admin.dart';
import 'package:servervanilla2026/presentation/pages/main/auth_pages/widget/anonymous_dialog.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/card_popover.dart';
import 'package:video_player/video_player.dart';
import 'package:glassmorphism_ui/glassmorphism_ui.dart';

class Featured extends StatelessWidget {
  const Featured({
    super.key,
    this.text = "No text",
    required this.userName,
    required this.userProfile,
    this.isVideo = false,
    this.imageUrl =
        "https://firebasestorage.googleapis.com/v0/b/servervanilla2026-e915e.appspot.com/o/profiles%2FsomethingVanillaProfile%2FsomethingVanilla?alt=media&token=22a271f4-c777-4b53-a1e8-2111bf151df4",
    required this.videoUrl,
    required this.myUserDataId,
    required this.otherUserDataId,
    // required this.userId,
    // this.myUserData,
    // this.otherUserData,
    this.onPressEdit,
    this.onPressDelete,
    this.showEdit = false,
    this.position = 0,
  });

  final String imageUrl;
  final String videoUrl;
  // final String userId;
  final bool isVideo;
  final String text;
  final String userName;
  final String userProfile;
  final int position;
  final String myUserDataId;
  final String otherUserDataId;
  final VoidCallback? onPressEdit;
  final VoidCallback? onPressDelete;
  final bool showEdit;

  @override
  Widget build(BuildContext context) {
    return _FeaturedState(
      imageUrl: imageUrl,
      videoUrl: videoUrl,
      isVideo: isVideo,
      text: text,
      userName: userName,
      userProfile: userProfile,
      // myUserData: myUserData,
      // otherUserData: otherUserData,
      onPressDelete: onPressDelete,
      onPressEdit: onPressEdit,
      showEdit: showEdit,
      position: position,
      myUserDataId: myUserDataId,
      otherUserDataId: otherUserDataId,
    );
  }
}

class _FeaturedState extends ConsumerStatefulWidget {
  const _FeaturedState({
    required this.imageUrl,
    required this.videoUrl,
    // required this.userId,
    required this.isVideo,
    required this.text,
    required this.userName,
    required this.userProfile,
    required this.position,
    required this.myUserDataId,
    required this.otherUserDataId,
    // this.myUserData,
    // this.otherUserData,
    this.onPressEdit,
    this.onPressDelete,
    this.showEdit = false,
  });

  final String imageUrl;
  final String videoUrl;
  // final String userId;
  final bool isVideo;
  final String text;
  final String userName;
  final String userProfile;
  final String myUserDataId;
  final String otherUserDataId;
  final VoidCallback? onPressEdit;
  final VoidCallback? onPressDelete;
  final bool showEdit;
  final int position;

  @override
  ConsumerState<_FeaturedState> createState() => __FeaturedState();
}

class __FeaturedState extends ConsumerState<_FeaturedState> {
  // late VideoPlayerController _videoController;
  final FlipCardController _flipcontroller = FlipCardController();

  final TextEditingController textEditingController = TextEditingController();

  @override
  void initState() {
    super.initState();
    // if (widget.isVideo) {
    //   _initializeVideoController();
    // }
  }

  // void _initializeVideoController() {
  //   _videoController = VideoPlayerController.network(widget.videoUrl);
  //   _videoController.addListener(() {
  //     if (mounted) setState(() {});
  //   });
  //   _videoController.setLooping(true);
  //   _videoController.initialize().then((_) {
  //     if (mounted) setState(() {});
  //   }).catchError((error) {
  //     print("Error initializing video: $error");
  //   });
  // }

  // @override
  // void dispose() {
  //   _videoController.dispose();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // width: 200,
      // height: 300,
      child: Stack(
        children: [
          GlassContainer(
            // width: 200,
            // height: 300,
            color: const Color(0xff140d5d).withOpacity(0.6),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.blue.withOpacity(0.3),
                Colors.blue.withOpacity(0.3),
                const Color(0xff140d5d).withOpacity(0.1),
              ],
            ),
            border: Border.all(width: 0.3, color: Colors.black12),
            shadowStrength: 4,
            shape: BoxShape.rectangle,
            borderRadius: BorderRadius.circular(16),
            shadowColor: Colors.black.withOpacity(0.20),
            child: FlipCard(
              controller: _flipcontroller,
              front: widget.isVideo
                  ?
                    // _videoController.value.isInitialized
                    //     ? GestureDetector(
                    //         onTap: () {
                    //           _videoController.value.isPlaying
                    //               ? _videoController.pause()
                    //               : _videoController.play();
                    //         },
                    //         child: AspectRatio(
                    //           aspectRatio: _videoController.value.aspectRatio,
                    //           child: Padding(
                    //             padding: const EdgeInsets.all(8.0),
                    //             child: VideoPlayer(_videoController),
                    //           ),
                    //         ),
                    //       )
                    //     :
                    const SizedBox(
                      height: 20,
                      width: 20,
                      child: Center(child: CircularProgressIndicator()),
                    )
                  : Image.network(widget.imageUrl, fit: BoxFit.cover),
              back: Container(
                child: Center(
                  child: Text(
                    widget.text,
                    softWrap: true,
                    style: const TextStyle(color: Colors.black),
                  ),
                ),
              ),
            ),
          ),
          if (!widget.showEdit)
            Positioned(
              left: 10,
              bottom: 10,
              child: SizedBox(
                height: 20,
                width: 220,
                child: TextField(
                  controller: textEditingController,
                  onChanged: (val) {},
                  onSubmitted: (reply) async {
                    print("This is other userDataId ${widget.otherUserDataId}");
                    UserData? otherUserData =
                        await FirebaseUserData.getUserDataUsingDataId(
                          widget.otherUserDataId,
                        );

                    if (otherUserData != null) {
                      List<Map<String, dynamic>> roleDetails =
                          await FirebaseUserData.findUserRolesByPostPosition(
                            postPosition: widget.position,
                            userDataId: otherUserData.userDataId,
                          );

                      if (FirebaseAuth.instance.currentUser == null ||
                          FirebaseAuth.instance.currentUser!.isAnonymous) {
                        // CustomToast.failureToast(context, "Login or Sign Up",
                        //     "To start chat login or sign Up");
                        if (roleDetails.isNotEmpty) {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AnonymousDialog(
                                isHomeChat: true,
                                isAnonymous: true,
                                prompt: textEditingController.text,
                                // userRole: roleDetails.first["roleName"] ?? "",
                                // roleDescription:
                                //     roleDetails.first["roleDescription"] ?? "",
                                otherUserDataId: otherUserData.userDataId,
                                backText: widget.text,
                                isPost: true,
                              );
                            },
                          );
                        } else {
                          showDialog(
                            context: context,
                            builder: (context) {
                              return AnonymousDialog(
                                isHomeChat: true,
                                isAnonymous: true,
                                prompt: textEditingController.text,
                                otherUserDataId: otherUserData.userDataId,
                                backText: widget.text,
                                isPost: true,
                              );
                            },
                          );
                        }
                      } else {
                        if (textEditingController.text.isEmpty) {
                          CustomToast.failureToast(
                            context,
                            "Empty chat",
                            "Enter something to chat with user",
                          );
                        } else {
                          UserData? myUserData =
                              await FirebaseUserData.getUserDataUsingDataId(
                                widget.myUserDataId,
                              );
                          try {
                            await ref.read(
                              addSearchProvider(
                                search: SearchModel(
                                  searchId: "",
                                  searchedText: textEditingController.text,
                                  userDataId: otherUserData.userDataId,
                                  timeStamp: Timestamp.now(),
                                  searchingUser: myUserData!.userName,
                                  searchedUser: otherUserData.userName,
                                  searchingUserDataId: myUserData.userDataId,
                                ),
                              ).future,
                            );
                          } catch (e) {
                            print("Error to search ${e.toString()}");
                            CustomToast.failureToast(
                              context,
                              "Error to search",
                              e.toString(),
                            );
                          }
                          try {
                            await NewFirebaseChats.addChatPage(
                              myUserDataId: myUserData!.userDataId,
                              myUserName: myUserData.userName,
                              otherUserName: otherUserData.userName,
                              otherUserDataId: otherUserData.userDataId,
                            );

                            await NewFirebaseChats.addChatPage(
                              myUserDataId: otherUserData.userDataId,
                              myUserName: otherUserData.userName,
                              otherUserDataId: myUserData.userDataId,
                              otherUserName: myUserData.userName,
                            );

                            print("This is the position ${widget.position}");

                            if (roleDetails.isNotEmpty) {
                              context.go(
                                "/chat",
                                extra: Session(
                                  isPost: true,
                                  otherUserDataId: otherUserData.userDataId,
                                  myUserDataId: myUserData.userDataId,
                                  promptOrPost: textEditingController.text,
                                  userRole: roleDetails.first["roleName"] ?? "",
                                  roleDescription:
                                      roleDetails.first["roleDescription"] ??
                                      "",
                                  trigger: true,
                                  backText: widget.text,
                                ),
                              );
                            } else {
                              context.go(
                                "/chat",
                                extra: Session(
                                  isPost: true,
                                  otherUserDataId: otherUserData.userDataId,
                                  myUserDataId: myUserData.userDataId,
                                  promptOrPost: textEditingController.text,
                                  trigger: true,
                                  backText: widget.text,
                                ),
                              );
                            }
                          } catch (e) {
                            CustomToast.failureToast(
                              context,
                              "Error chats",
                              e.toString(),
                            );
                            print("Error to chats ${e.toString()}");
                          }
                        }
                      }
                    }
                  },
                  style: const TextStyle(fontSize: 14, color: Colors.black),
                  maxLines: 1,
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.only(left: 8),
                    hintText: "Start Chat",
                  ),
                ),
              ),
            ),
          Positioned(
            left: 0,
            bottom: 44,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: ColorManager.primaryColor, // Border color
                      width: 3, // Border width
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(2.0),
                    child: ClipOval(
                      child: widget.userProfile.isNotEmpty
                          ? Image.network(
                              widget.userProfile,
                              width: 30,
                              height: 30,
                              fit: BoxFit.cover,
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) {
                                  return child; // The image loaded successfully
                                }
                                // If still loading or stuck, show first letter of userName
                                return _buildInitialsPlaceholder();
                              },
                              errorBuilder: (context, error, stackTrace) {
                                // In case of an error, show first letter of userName
                                return _buildInitialsPlaceholder();
                              },
                            )
                          : _buildInitialsPlaceholder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                InkWell(
                  onTap: () {
                    context.go('/@${widget.userName}');
                  },
                  child: Text(
                    widget.userName,
                    style: GoogleFonts.raleway(
                      textStyle: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // if (widget.isVideo)
          //   Positioned(
          //     right: 10,
          //     bottom: 40,
          //     child: GestureDetector(
          //       onTap: () {
          //         if (_videoController.value.isPlaying) {
          //           _videoController.pause();
          //         } else {
          //           _videoController.play();
          //         }
          //         setState(() {});
          //       },
          //       child: Icon(
          //         _videoController.value.isPlaying
          //             ? Icons.pause
          //             : Icons.play_arrow,
          //         color: Colors.black,
          //         size: 24,
          //       ),
          //     ),
          //   ),
          Positioned(
            top: 10,
            right: 10,
            child: Row(
              children: [
                GestureDetector(
                  onTap: () {
                    _flipcontroller.toggleCard();
                  },
                  child: const Icon(
                    Icons.flip_camera_android_outlined,
                    color: Colors.black,
                    size: 24,
                  ),
                ),
                const SizedBox(width: 4),
                if (widget.showEdit)
                  Builder(
                    builder: (context) {
                      return GestureDetector(
                        onTap: () {
                          showPopover(
                            context: context,
                            bodyBuilder: (context) => CardPopOver(
                              onPressEdit: widget.onPressEdit,
                              onPressDelete: widget.onPressDelete,
                            ),
                            onPop: () => print('Popover was popped!'),
                            direction: PopoverDirection.bottom,
                            width: 100,
                            height: 100,
                            arrowHeight: 15,
                            arrowWidth: 30,
                          );
                        },
                        child: const Icon(
                          Icons.more_vert,
                          color: Colors.black,
                          size: 24,
                        ),
                      );
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaceholder() {
    return const Center(
      child: Icon(
        IconlyLight.profile, // Placeholder icon
        size: 20, // Icon size
        color: Colors.grey, // Icon color
      ),
    );
  }

  Widget _buildInitialsPlaceholder() {
    return Container(
      width: 30,
      height: 30,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: ColorManager.primaryColor.withOpacity(
          0.5,
        ), // Background color for the placeholder
      ),
      alignment: Alignment.center,
      child: Text(
        widget.userName.isNotEmpty ? widget.userName[0].toUpperCase() : '',
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.white, // Text color for the initials
        ),
      ),
    );
  }
}
