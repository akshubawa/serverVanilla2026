import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/domain/models/chats/search/search_model.dart';
import 'package:servervanilla2026/domain/models/chats/chat_models/session.dart';
import 'package:servervanilla2026/domain/models/user/posts/post_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/admin/admin_provider/firebase_admin.dart';
import 'package:servervanilla2026/l10n/l1On.dart';
import 'package:servervanilla2026/presentation/globalwidgets/post_carousel/post_carousel.dart';
import 'package:servervanilla2026/presentation/pages/main/auth_pages/widget/anonymous_dialog.dart';

class Features extends ConsumerStatefulWidget {
  Features({
    super.key,
    required this.heading,
    required this.subheading,
    required this.text,
    this.linkText = "",
    required this.link,
    required this.isflip,
    required this.imageLink,
    required this.screenWidth,
    this.toptitle = "",
    this.featuredWidth = 1000,
    this.featuredImageWidth = 300,
    this.isFlipWidth = 90,
    this.linkImage1 = "",
    this.linkImage2 = "",
    this.linkImage3 = "",
    this.linkImageText1 = "",
    this.linkImageText2 = "",
    this.linkImageText3 = "",
    this.isMultipleFeature = false,
    this.prompt = "",
    this.startChatText = "",
    this.roleId = "",
    this.otherUserDataId = "",
    // this.otherUserName = "",
    this.otherUserProfilePic = "",
    this.otherUserName = "",
    required this.anonymousUserDataId,
    required this.myUserDataId,
    this.myUserData,
    this.posts = const [],
  });
  final String heading;
  final String subheading;
  final String text;
  final String linkText;
  final String link;
  final String imageLink;
  final String toptitle;
  final bool isflip;
  final double screenWidth;
  final double featuredWidth;
  final double featuredImageWidth;
  final double isFlipWidth;
  final bool isMultipleFeature;
  final String linkImage1;
  final String linkImage2;
  final String linkImage3;
  final String linkImageText1;
  final String linkImageText2;
  final String linkImageText3;
  final String startChatText;
  final String prompt;
  final String otherUserProfilePic;
  final String otherUserName;
  final String otherUserDataId;
  final String roleId;
  // final String otherUserName;
  List<PostModel> posts = [];
  final UserData? myUserData;
  final String anonymousUserDataId;
  final String myUserDataId;
  @override
  ConsumerState<Features> createState() => _FeaturesState();
}

class _FeaturesState extends ConsumerState<Features> {
  UserData? localFeaturedData;

  @override
  void initState() {
    super.initState();
    localFeaturedData = widget.myUserData;
  }

  final TextEditingController textEditingController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    if (widget.screenWidth > 1100) {
      return Container(
        decoration: BoxDecoration(
          color: widget.isflip
              ? ColorManager.vanillaPrimary.withOpacity(0.8)
              : ColorManager.sourcingLight,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 1),
              blurRadius: 2,
              color: Colors.black.withOpacity(0.5),
              inset: true,
            ),
          ],
        ),
        width: widget.featuredWidth,
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (widget.isflip)
                SizedBox(
                  // width: 300,
                  child: FeaturedCarousel(
                    otherUserName: widget.otherUserName,
                    imageLink: widget.imageLink,
                    myUserDataId: widget.myUserDataId,
                    otherUserDataId: widget.otherUserDataId,
                    userProfile: widget.otherUserProfilePic,
                    posts: widget.posts,
                  ),
                ),
              // Container(
              //   width: widget.featuredImageWidth,
              //   height: 200,
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(16),
              //     gradient: widget.imageLink.isEmpty
              //         ? const LinearGradient(
              //             begin: Alignment.topRight,
              //             end: Alignment.bottomLeft,
              //             colors: [
              //               Color(0xfff9ecf9),
              //               Color(0xfffaefdc),
              //             ],
              //           )
              //         : null,
              //     image: widget.imageLink.isNotEmpty
              //         ? DecorationImage(
              //             image: NetworkImage(widget.imageLink),
              //             fit: BoxFit.fitHeight,
              //           )
              //         : null,
              //   ),
              // ),
              if (widget.isflip) SizedBox(width: 200),
              SizedBox(
                // width: 400,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (widget.toptitle.isNotEmpty)
                      InkWell(
                        onTap: () {
                          context.go('/${widget.link}');
                        },
                        child: Text(
                          widget.toptitle,
                          style: GoogleFonts.raleway(
                            textStyle: TextStyle(
                              color: widget.isflip
                                  ? Colors.white
                                  : ColorManager.vanillaTextColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    InkWell(
                      onTap: () {
                        context.go('/${widget.link}');
                      },
                      child: SizedBox(
                        width: 400,
                        child: Text(
                          widget.heading,
                          softWrap: true,
                          style: GoogleFonts.raleway(
                            textStyle: TextStyle(
                              color: widget.isflip
                                  ? Colors.white
                                  : ColorManager.vanillaPrimary,
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (widget.subheading.isNotEmpty)
                      InkWell(
                        onTap: () {
                          context.go('/${widget.link}');
                        },
                        child: SizedBox(
                          width: 400,
                          child: Text(
                            widget.subheading,
                            softWrap: true,
                            style: GoogleFonts.raleway(
                              textStyle: TextStyle(
                                color: widget.isflip
                                    ? Color(0xfff0e8f4)
                                    : ColorManager.vanillaTextColor,
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: 360,
                      child: Text(
                        widget.text,
                        softWrap: true,
                        style: GoogleFonts.raleway(
                          textStyle: TextStyle(
                            color: widget.isflip
                                ? Colors.white
                                : ColorManager.vanillaTextColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    if (widget.isMultipleFeature)
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          MultiFeature(
                            linkImage: widget.linkImage1,
                            linkText: widget.linkImageText1,
                          ),
                          MultiFeature(
                            linkImage: widget.linkImage2,
                            linkText: widget.linkImageText2,
                          ),
                          MultiFeature(
                            linkImage: widget.linkImage3,
                            linkText: widget.linkImageText3,
                          ),
                        ],
                      ),
                    Padding(
                      padding: const EdgeInsets.only(top: 16.0),
                      child: SizedBox(
                        width: 360,
                        height: 40,
                        child: TextField(
                          style: const TextStyle(color: Colors.white),
                          controller: textEditingController,
                          onSubmitted: (value) async {
                            bool isAnonymous =
                                FirebaseAuth.instance.currentUser!.isAnonymous;

                            if (textEditingController.text.isEmpty) {
                              if (isAnonymous) {
                                // localFeaturedData = await FirebaseUserData
                                //     .getUserDataUsingDataId(
                                //         widget.anonymousUserDataId);
                                // setState(() {});
                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AnonymousDialog(
                                      isHomeChat: true,
                                      isAnonymous: true,
                                      prompt: textEditingController.text.isEmpty
                                          ? widget.startChatText.isNotEmpty
                                                ? widget.startChatText
                                                : "Start Chat"
                                          : textEditingController.text,
                                      otherUserDataId: widget.otherUserDataId,
                                      backText: widget.text,
                                      roleId: widget.roleId,
                                      isPost: false,
                                    );
                                  },
                                );
                                // startChat(
                                //   prompts: textEditingController.text.isEmpty
                                //       ? widget.startChatText.isNotEmpty
                                //           ? widget.startChatText
                                //           : "Start Chat"
                                //       : textEditingController.text,
                                // );
                              } else {
                                startChat(
                                  prompts: textEditingController.text.isEmpty
                                      ? widget.startChatText.isNotEmpty
                                            ? widget.startChatText
                                            : "Start Chat"
                                      : textEditingController.text,
                                );
                              }
                            } else {
                              if (isAnonymous) {
                                // localFeaturedData = await FirebaseUserData
                                //     .getUserDataUsingDataId(
                                //         widget.anonymousUserDataId);
                                // setState(() {});

                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return AnonymousDialog(
                                      isHomeChat: true,
                                      isAnonymous: true,
                                      prompt: textEditingController.text.isEmpty
                                          ? widget.startChatText.isNotEmpty
                                                ? widget.startChatText
                                                : "Start Chat"
                                          : textEditingController.text,
                                      otherUserDataId: widget.otherUserDataId,
                                      backText: widget.text,
                                      roleId: widget.roleId,
                                      isPost: false,
                                    );
                                  },
                                );
                                // startChat(
                                //   prompts: textEditingController.text.isEmpty
                                //       ? widget.startChatText.isNotEmpty
                                //           ? widget.startChatText
                                //           : "Start Chat"
                                //       : textEditingController.text,
                                // );
                              } else {
                                startChat(
                                  prompts: textEditingController.text.isEmpty
                                      ? widget.startChatText.isNotEmpty
                                            ? widget.startChatText
                                            : "Start Chat"
                                      : textEditingController.text,
                                );
                              }
                            }
                          },
                          decoration: InputDecoration(
                            suffixIcon: GestureDetector(
                              onTap: () async {
                                bool isAnonymous = FirebaseAuth
                                    .instance
                                    .currentUser!
                                    .isAnonymous;
                                if (textEditingController.text.isEmpty) {
                                  if (isAnonymous) {
                                    // localFeaturedData = await FirebaseUserData
                                    //     .getUserDataUsingDataId(
                                    //         widget.anonymousUserDataId);
                                    // setState(() {});
                                    // startChat(
                                    //   prompts:
                                    //       textEditingController.text.isEmpty
                                    //           ? widget.startChatText.isNotEmpty
                                    //               ? widget.startChatText
                                    //               : "Start Chat"
                                    //           : textEditingController.text,
                                    // );

                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return AnonymousDialog(
                                          isHomeChat: true,
                                          isAnonymous: true,
                                          prompt:
                                              textEditingController.text.isEmpty
                                              ? widget.startChatText.isNotEmpty
                                                    ? widget.startChatText
                                                    : "Start Chat"
                                              : textEditingController.text,
                                          otherUserDataId:
                                              widget.otherUserDataId,
                                          backText: widget.text,
                                          roleId: widget.roleId,
                                          isPost: false,
                                        );
                                      },
                                    );
                                  } else {
                                    startChat(
                                      prompts:
                                          textEditingController.text.isEmpty
                                          ? widget.startChatText.isNotEmpty
                                                ? widget.startChatText
                                                : "Start Chat"
                                          : textEditingController.text,
                                    );
                                  }
                                } else {
                                  if (isAnonymous) {
                                    // localFeaturedData = await FirebaseUserData
                                    //     .getUserDataUsingDataId(
                                    //         widget.anonymousUserDataId);
                                    // setState(() {});
                                    // startChat(
                                    //   prompts:
                                    //       textEditingController.text.isEmpty
                                    //           ? widget.startChatText.isNotEmpty
                                    //               ? widget.startChatText
                                    //               : "Start Chat"
                                    //           : textEditingController.text,
                                    // );
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return AnonymousDialog(
                                          isHomeChat: true,
                                          isAnonymous: true,
                                          prompt:
                                              textEditingController.text.isEmpty
                                              ? widget.startChatText.isNotEmpty
                                                    ? widget.startChatText
                                                    : "Start Chat"
                                              : textEditingController.text,
                                          otherUserDataId:
                                              widget.otherUserDataId,
                                          backText: widget.text,
                                          roleId: widget.roleId,
                                          isPost: false,
                                        );
                                      },
                                    );
                                  } else {
                                    startChat(
                                      prompts:
                                          textEditingController.text.isEmpty
                                          ? widget.startChatText.isNotEmpty
                                                ? widget.startChatText
                                                : "Start Chat"
                                          : textEditingController.text,
                                    );
                                  }
                                }
                              },
                              child: const Icon(
                                Icons.send,
                                color: ColorManager.white,
                              ),
                            ),
                            filled: true,
                            fillColor: ColorManager.vanillaPrimary,
                            hintText: getLocalizedPageName(
                              context,
                              widget.startChatText.isEmpty
                                  ? "Start Chat"
                                  : widget.startChatText,
                            ),
                            hintStyle: const TextStyle(color: Colors.white60),
                            contentPadding: const EdgeInsets.symmetric(
                              vertical: 10.0,
                              horizontal: 20.0,
                            ),
                            border: const OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(15.0),
                              ),
                            ),
                            enabledBorder: const OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.white,
                                width: 1.0,
                              ),
                              borderRadius: BorderRadius.all(
                                Radius.circular(15.0),
                              ),
                            ),
                            focusedBorder: const OutlineInputBorder(
                              borderSide: BorderSide(
                                color: Colors.white,
                                width: 2.0,
                              ),
                              borderRadius: BorderRadius.all(
                                Radius.circular(15.0),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (!widget.isflip) const SizedBox(width: 200),
              if (!widget.isflip)
                SizedBox(
                  // width: 300,
                  child: FeaturedCarousel(
                    otherUserName: widget.otherUserName,
                    imageLink: widget.imageLink,
                    myUserDataId: widget.myUserDataId,
                    otherUserDataId: widget.otherUserDataId,
                    userProfile: widget.otherUserProfilePic,
                    posts: widget.posts,
                  ),
                ),
              // Container(
              //   width: widget.featuredImageWidth,
              //   height: 200,
              //   decoration: BoxDecoration(
              //     borderRadius: BorderRadius.circular(16),
              //     gradient: widget.imageLink.isEmpty
              //         ? const LinearGradient(
              //             begin: Alignment.topRight,
              //             end: Alignment.bottomLeft,
              //             colors: [
              //               Color(0xfff9ecf9),
              //               Color(0xfffaefdc),
              //             ],
              //           )
              //         : null,
              //     image: widget.imageLink.isNotEmpty
              //         ? DecorationImage(
              //             image: NetworkImage(widget.imageLink),
              //             fit: BoxFit.fitHeight,
              //           )
              //         : null,
              //   ),
              // ),
            ],
          ),
        ),
      );
    } else {
      return Container(
        decoration: BoxDecoration(
          color: widget.isflip
              ? ColorManager.vanillaPrimary.withOpacity(0.8)
              : ColorManager.sourcingLight,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              offset: const Offset(0, 1),
              blurRadius: 2,
              color: Colors.black.withOpacity(0.5),
              inset: true,
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Center(
            child: Column(
              mainAxisAlignment: widget.isflip
                  ? MainAxisAlignment.center
                  : MainAxisAlignment.spaceBetween,
              children: [
                // Container(
                //   width: 300,
                //   height: 200,
                //   decoration: BoxDecoration(
                //     borderRadius: BorderRadius.circular(16),
                //     gradient: widget.imageLink.isEmpty
                //         ? LinearGradient(
                //             begin: Alignment.topRight,
                //             end: Alignment.bottomLeft,
                //             colors: [
                //               Color(0xfff9ecf9),
                //               Color(0xfffaefdc),
                //             ],
                //           )
                //         : null,
                //     image: widget.imageLink.isNotEmpty
                //         ? DecorationImage(
                //             image: NetworkImage(widget.imageLink),
                //             fit: BoxFit.fitHeight,
                //           )
                //         : null,
                //   ),
                // ),
                SizedBox(
                  // width: 300,
                  child: FeaturedCarousel(
                    otherUserName: widget.otherUserName,
                    imageLink: widget.imageLink,
                    myUserDataId: widget.myUserDataId,
                    otherUserDataId: widget.otherUserDataId,
                    userProfile: widget.otherUserProfilePic,
                    posts: widget.posts,
                  ),
                ),
                SizedBox(
                  width: 400,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(height: 40),
                      if (widget.toptitle.isNotEmpty)
                        InkWell(
                          onTap: () {
                            context.go('/${widget.link}');
                          },
                          child: Text(widget.toptitle),
                        ),
                      InkWell(
                        onTap: () {
                          context.go('/${widget.link}');
                        },
                        child: Text(
                          widget.heading,
                          style: GoogleFonts.raleway(
                            textStyle: TextStyle(
                              color: widget.isflip
                                  ? Colors.white
                                  : Colors.black,
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ),
                      ),
                      if (widget.subheading.isNotEmpty)
                        InkWell(
                          onTap: () {
                            context.go('/${widget.link}');
                          },
                          child: Text(
                            widget.subheading,
                            style: TextStyle(
                              color: widget.isflip
                                  ? Color(0xfff0e8f4)
                                  : Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      const SizedBox(height: 20),
                      InkWell(
                        onTap: () {
                          context.go('/${widget.link}');
                        },
                        child: Text(
                          widget.text,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: widget.isflip ? Colors.white : Colors.black,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Padding(
                        padding: const EdgeInsets.only(top: 16.0),
                        child: SizedBox(
                          width: 360,
                          height: 40,
                          child: TextField(
                            style: const TextStyle(color: Colors.white),
                            controller: textEditingController,
                            onSubmitted: (value) async {
                              bool isAnonymous = FirebaseAuth
                                  .instance
                                  .currentUser!
                                  .isAnonymous;

                              if (textEditingController.text.isEmpty) {
                                if (isAnonymous) {
                                  // localFeaturedData = await FirebaseUserData
                                  //     .getUserDataUsingDataId(
                                  //         widget.anonymousUserDataId);
                                  // setState(() {});
                                  // startChat(
                                  //   prompts: textEditingController.text.isEmpty
                                  //       ? widget.startChatText.isNotEmpty
                                  //           ? widget.startChatText
                                  //           : "Start Chat"
                                  //       : textEditingController.text,
                                  // );

                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AnonymousDialog(
                                        isHomeChat: true,
                                        isAnonymous: true,
                                        prompt:
                                            textEditingController.text.isEmpty
                                            ? widget.startChatText.isNotEmpty
                                                  ? widget.startChatText
                                                  : "Start Chat"
                                            : textEditingController.text,
                                        otherUserDataId: widget.otherUserDataId,
                                        backText: widget.text,
                                        roleId: widget.roleId,
                                        isPost: false,
                                      );
                                    },
                                  );
                                } else {
                                  startChat(
                                    prompts: textEditingController.text.isEmpty
                                        ? widget.startChatText.isNotEmpty
                                              ? widget.startChatText
                                              : "Start Chat"
                                        : textEditingController.text,
                                  );
                                }
                              } else {
                                if (isAnonymous) {
                                  // localFeaturedData = await FirebaseUserData
                                  //     .getUserDataUsingDataId(
                                  //         widget.anonymousUserDataId);
                                  // setState(() {});
                                  // startChat(
                                  //   prompts: textEditingController.text.isEmpty
                                  //       ? widget.startChatText.isNotEmpty
                                  //           ? widget.startChatText
                                  //           : "Start Chat"
                                  //       : textEditingController.text,
                                  // );
                                  showDialog(
                                    context: context,
                                    builder: (context) {
                                      return AnonymousDialog(
                                        isHomeChat: true,
                                        isAnonymous: true,
                                        prompt:
                                            textEditingController.text.isEmpty
                                            ? widget.startChatText.isNotEmpty
                                                  ? widget.startChatText
                                                  : "Start Chat"
                                            : textEditingController.text,
                                        otherUserDataId: widget.otherUserDataId,
                                        backText: widget.text,
                                        roleId: widget.roleId,
                                        isPost: false,
                                      );
                                    },
                                  );
                                } else {
                                  startChat(
                                    prompts: textEditingController.text.isEmpty
                                        ? widget.startChatText.isNotEmpty
                                              ? widget.startChatText
                                              : "Start Chat"
                                        : textEditingController.text,
                                  );
                                }
                              }
                            },
                            decoration: InputDecoration(
                              suffixIcon: GestureDetector(
                                onTap: () async {
                                  bool isAnonymous = FirebaseAuth
                                      .instance
                                      .currentUser!
                                      .isAnonymous;
                                  if (textEditingController.text.isEmpty) {
                                    if (isAnonymous) {
                                      // localFeaturedData = await FirebaseUserData
                                      //     .getUserDataUsingDataId(
                                      //         widget.anonymousUserDataId);
                                      // setState(() {});
                                      // startChat(
                                      //   prompts: textEditingController
                                      //           .text.isEmpty
                                      //       ? widget.startChatText.isNotEmpty
                                      //           ? widget.startChatText
                                      //           : "Start Chat"
                                      //       : textEditingController.text,
                                      // );
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return AnonymousDialog(
                                            isHomeChat: true,
                                            isAnonymous: true,
                                            prompt:
                                                textEditingController
                                                    .text
                                                    .isEmpty
                                                ? widget
                                                          .startChatText
                                                          .isNotEmpty
                                                      ? widget.startChatText
                                                      : "Start Chat"
                                                : textEditingController.text,
                                            otherUserDataId:
                                                widget.otherUserDataId,
                                            backText: widget.text,
                                            roleId: widget.roleId,
                                            isPost: false,
                                          );
                                        },
                                      );
                                    } else {
                                      startChat(
                                        prompts:
                                            textEditingController.text.isEmpty
                                            ? widget.startChatText.isNotEmpty
                                                  ? widget.startChatText
                                                  : "Start Chat"
                                            : textEditingController.text,
                                      );
                                    }
                                  } else {
                                    if (isAnonymous) {
                                      // localFeaturedData = await FirebaseUserData
                                      //     .getUserDataUsingDataId(
                                      //         widget.anonymousUserDataId);
                                      // setState(() {});
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return AnonymousDialog(
                                            isHomeChat: true,
                                            isAnonymous: true,
                                            prompt:
                                                textEditingController
                                                    .text
                                                    .isEmpty
                                                ? widget
                                                          .startChatText
                                                          .isNotEmpty
                                                      ? widget.startChatText
                                                      : "Start Chat"
                                                : textEditingController.text,
                                            otherUserDataId:
                                                widget.otherUserDataId,
                                            backText: widget.text,
                                            roleId: widget.roleId,
                                            isPost: false,
                                          );
                                        },
                                      );
                                    } else {
                                      startChat(
                                        prompts:
                                            textEditingController.text.isEmpty
                                            ? widget.startChatText.isNotEmpty
                                                  ? widget.startChatText
                                                  : "Start Chat"
                                            : textEditingController.text,
                                      );
                                    }
                                  }
                                },
                                child: const Icon(
                                  Icons.send,
                                  color: ColorManager.white,
                                ),
                              ),
                              filled: true,
                              fillColor: ColorManager.vanillaPrimary,
                              hintText: getLocalizedPageName(
                                context,
                                widget.startChatText.isEmpty
                                    ? "Start Chat"
                                    : widget.startChatText,
                              ),
                              hintStyle: const TextStyle(color: Colors.white60),
                              contentPadding: const EdgeInsets.symmetric(
                                vertical: 10.0,
                                horizontal: 20.0,
                              ),
                              border: const OutlineInputBorder(
                                borderRadius: BorderRadius.all(
                                  Radius.circular(15.0),
                                ),
                              ),
                              enabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.white,
                                  width: 1.0,
                                ),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(15.0),
                                ),
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderSide: BorderSide(
                                  color: Colors.white,
                                  width: 2.0,
                                ),
                                borderRadius: BorderRadius.all(
                                  Radius.circular(15.0),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }

  void startChat({required String prompts}) async {
    UserData? otherUserData = await FirebaseUserData.getUserDataUsingDataId(
      widget.otherUserDataId,
    );

    if (otherUserData != null) {
      try {
        try {
          await ref.read(
            addSearchProvider(
              search: SearchModel(
                searchId: "",
                searchedText: prompts,
                userDataId: otherUserData.userDataId,
                timeStamp: Timestamp.now(),
                searchingUser: localFeaturedData!.userName,
                searchedUser: otherUserData.userName,
                searchingUserDataId: localFeaturedData!.userDataId,
              ),
            ).future,
          );
        } catch (e) {
          CustomToast.failureToast(context, "Error chats", e.toString());
          print("Error to chats ${e.toString()}");
        }

        await NewFirebaseChats.addChatPage(
          myUserDataId: localFeaturedData!.userDataId,
          myUserName: localFeaturedData!.userName,
          otherUserName: otherUserData.userName,
          otherUserDataId: otherUserData.userDataId,
        );

        await NewFirebaseChats.addChatPage(
          myUserDataId: otherUserData.userDataId,
          myUserName: otherUserData.userName,
          otherUserName: localFeaturedData!.userName,
          otherUserDataId: localFeaturedData!.userDataId,
        );

        print("This is role Id ${widget.roleId}");

        if (widget.roleId.isNotEmpty) {
          Map<String, dynamic> roleDetails =
              await FirebaseUserData.getRoleDetailsbyId(
                userDataId: otherUserData.userDataId,
                roleDocumentId: widget.roleId,
              );
          if (roleDetails.isNotEmpty) {
            print(
              "Used role details \n${roleDetails['roleName']} \n${roleDetails['roleDescription']}",
            );
            context.go(
              "/chat",
              extra: Session(
                isPost: false,
                otherUserDataId: otherUserData.userDataId,
                myUserDataId: localFeaturedData!.userDataId,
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
                otherUserDataId: otherUserData.userDataId,
                myUserDataId: localFeaturedData!.userDataId,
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
              otherUserDataId: otherUserData.userDataId,
              myUserDataId: localFeaturedData!.userDataId,
              promptOrPost: prompts,
              trigger: true,
              isHomeChat: false,
              backText: '',
            ),
          );
        }
      } catch (e) {
        CustomToast.failureToast(context, "Error chats", e.toString());
        print("Error to chats ${e.toString()}");
      }
    } else {
      CustomToast.failureToast(context, "Error no target user", "");
    }
  }
}

class MultiFeature extends StatelessWidget {
  const MultiFeature({
    super.key,
    required this.linkImage,
    required this.linkText,
  });

  final String linkImage;
  final String linkText;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 10),
        Container(
          width: 40.0,
          height: 40.0,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.purple.withOpacity(0.4),
          ),
          child: ClipOval(child: Image.network(linkImage, fit: BoxFit.cover)),
        ),
        const SizedBox(height: 10),
        SizedBox(width: 80, child: Text(textAlign: TextAlign.center, linkText)),
      ],
    );
  }
}
