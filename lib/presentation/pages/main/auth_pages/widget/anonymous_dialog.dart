import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flip_card/flip_card.dart';
import 'package:flip_card/flip_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_prompts.dart';
import 'package:servervanilla2026/data/firebase/admin/settings/firebase_settings.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';

import 'package:servervanilla2026/data/functions/chat/default_chat.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/main/auth/auth_model.dart';

import 'package:servervanilla2026/domain/models/chats/search/search_model.dart';
import 'package:servervanilla2026/domain/models/chats/chat_models/session.dart';
import 'package:servervanilla2026/domain/models/user/posts/post_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/models/user/users/user_model.dart';
import 'package:servervanilla2026/domain/providers/user/posts/posts_provider.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/domain/providers/auth/auth_provider.dart';
import 'package:servervanilla2026/domain/providers/admin/admin_provider/firebase_admin.dart';

import 'package:servervanilla2026/domain/providers/user/users/firebase_users.dart';
import 'package:servervanilla2026/l10n/l1On.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/custom_button.dart';

class AnonymousDialog extends ConsumerStatefulWidget {
  AnonymousDialog({
    super.key,
    this.prompt = "",
    this.otherUserDataId = "",
    // this.otherUserName = "",
    this.isFollow = false,
    this.isPost = false,
    this.backText = "",
    this.roleId = "",
    required this.isAnonymous,
    required this.isHomeChat,
  });
  final String prompt;
  final String otherUserDataId;
  // final String otherUserDataId;
  final String roleId;

  bool isFollow;
  final bool isPost;
  final String backText;

  bool isAnonymous;
  bool isHomeChat;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AnonymousDialogState();
}

class _AnonymousDialogState extends ConsumerState<AnonymousDialog> {
  final TextEditingController authemailcontroller = TextEditingController();
  final TextEditingController authNamecontroller = TextEditingController();
  final TextEditingController authPasswordcontroller = TextEditingController();
  bool isEmailCheck = false;
  bool isPasswordCheck = false;
  bool passwordVisible = false;
  bool isGoogleLoginLoading = false;
  bool isLoginLoading = false;
  bool isGoogleSignUpLoading = false;
  bool isSignUpLoading = false;
  final FlipCardController _flipcontroller = FlipCardController();
  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      backgroundColor: Colors.white,
      child: FlipCard(
        controller: _flipcontroller,
        front: Container(
          height: 568,
          width: 400,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black, width: 0.1),
            boxShadow: [
              BoxShadow(color: Colors.white.withOpacity(0.3), blurRadius: 25.0),
            ],
            color: ColorManager.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: SingleChildScrollView(
            // keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: AutofillGroup(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.topRight,
                      child: InkWell(
                        onTap: () {
                          return Navigator.of(context).pop();
                        },
                        child: const Icon(Icons.cancel_outlined),
                      ),
                    ),
                    Text(
                      getLocalizedPageName(context, "SignUp"),
                      style: const TextStyle(
                        color: ColorManager.vanillaPrimary,
                        fontSize: 32,
                      ),
                    ),
                    const SizedBox(height: 30),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(16),
                        ),
                        color: Colors.grey[200],
                        border: Border.all(color: Colors.white),
                      ),
                      child: GestureDetector(
                        onTap: () async {
                          setState(() {
                            isGoogleSignUpLoading = true;
                          });
                          final User? user = await ref.read(
                            googleSignInProvider.future,
                          );

                          if (FirebaseAuth.instance.currentUser != null) {
                            final DocumentSnapshot userSnapshot =
                                await FirebaseFirestore.instance
                                    .collection('users')
                                    .doc(user!.uid)
                                    .get();
                            if (userSnapshot.exists) {
                              CustomToast.successToast(
                                context,
                                getLocalizedPageName(context, "Login Success"),
                                getLocalizedPageName(
                                  context,
                                  "Welcome back to Server Vanilla",
                                ),
                              );
                              List<Map<String, dynamic>>? usersDataList =
                                  await FirebaseUser.fetchUsernames(
                                    FirebaseAuth.instance.currentUser!.uid,
                                  );

                              UserData? userData = await ref.read(
                                getUserDataUsingDataIdProvider(
                                  userDataId: usersDataList[0].keys.first,
                                ).future,
                              );

                              await ref.read(
                                setCurrentUserDataIdProvider(
                                  currentUserId: userData!.userDataId,
                                ).future,
                              );
                              await ref.read(
                                saveUserDataProvider([
                                  userData.userDataId,
                                  userData.userId,
                                  userData.userName,
                                  userData.tagLine,
                                  userData.userProfilePic,
                                ]).future,
                              );

                              if (widget.isFollow) {
                                await ref.read(
                                  followUserProvider(
                                    followingUserDataId: widget.otherUserDataId,
                                    myUserDataId: userData.userDataId,
                                  ).future,
                                );

                                widget.isFollow = true;
                                Navigator.of(context).pop();
                                setState(() {});
                              } else {
                                await createChat();

                                if (widget.roleId.isNotEmpty) {
                                  Map<String, dynamic> roleDetails =
                                      await FirebaseUserData.getRoleDetailsbyId(
                                        userDataId: widget.otherUserDataId,
                                        roleDocumentId: widget.roleId,
                                      );
                                  if (roleDetails.isNotEmpty) {
                                    print(
                                      "Used role details \n${roleDetails['roleName']} \n${roleDetails['roleDescription']}",
                                    );
                                    context.go(
                                      "/chat",
                                      extra: Session(
                                        isPost: widget.isPost,
                                        otherUserDataId: widget.otherUserDataId,
                                        myUserDataId: userData.userDataId,
                                        promptOrPost: widget.prompt,
                                        trigger: true,
                                        isHomeChat: false,
                                        userRole: roleDetails['roleName'],
                                        roleDescription:
                                            roleDetails['roleDescription'],
                                        backText: '',
                                      ),
                                    );
                                  } else {
                                    print("else role block ");
                                    context.go(
                                      "/chat",
                                      extra: Session(
                                        isPost: widget.isPost,
                                        otherUserDataId: widget.otherUserDataId,
                                        myUserDataId: userData.userDataId,
                                        promptOrPost: widget.prompt,
                                        trigger: true,
                                        backText: widget.backText,
                                        isHomeChat: widget.isHomeChat,
                                      ),
                                    );
                                  }
                                } else {
                                  context.go(
                                    "/chat",
                                    extra: Session(
                                      isPost: widget.isPost,
                                      myUserDataId: userData.userDataId,
                                      otherUserDataId: widget.otherUserDataId,
                                      promptOrPost: widget.prompt,
                                      trigger: true,
                                      // userRole: ,
                                      // roleDescription: ,
                                      backText: widget.backText,
                                      isHomeChat: widget.isHomeChat,
                                    ),
                                  );
                                }
                              }
                              setState(() {
                                isGoogleSignUpLoading = false;
                              });
                            } else {
                              final FirebaseAuth firestore =
                                  FirebaseAuth.instance;

                              final userInfo = UserModel(
                                userId:
                                    FirebaseAuth.instance.currentUser?.uid ??
                                    "",
                                email: firestore.currentUser?.email ?? "",
                                timeStamp: Timestamp.now(),
                                phoneNumber: 0,
                              );
                              await ref.read(
                                addUserProvider(userInfo: userInfo).future,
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
                                    userId: userInfo.userId,
                                    userName:
                                        firestore.currentUser!.email
                                            ?.split("@")
                                            .first ??
                                        "",
                                    userProfilePic: defaultProfilePic,
                                    tagLine: "",
                                    description: "",
                                    userDataId: "",
                                    timeStamp: Timestamp.now(),
                                    userType: 'person',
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
                                userName:
                                    firestore.currentUser!.email
                                        ?.split("@")
                                        .first ??
                                    "",
                                prompts: getDefaultPrompts,
                              );

                              await DefaultChat.addDefaultPersonChat(
                                myUserDataId: userDataId,
                                myUserName:
                                    firestore.currentUser!.email
                                        ?.split("@")
                                        .first ??
                                    "",
                                userType: "person",
                              );

                              await FirebaseUser.addUserName(
                                userId: userInfo.userId,
                                userDataId: userDataId,
                                userName:
                                    firestore.currentUser!.email
                                        ?.split("@")
                                        .first ??
                                    "",
                              );
                              String defaultBackText =
                                  await FirebaseSettings.getUserPostBackText();
                              String defaultPost =
                                  await FirebaseSettings.getUserDefaultPost();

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
                                  userDataId: userDataId,
                                  userName:
                                      firestore.currentUser!.email
                                          ?.split("@")
                                          .first ??
                                      "",
                                  postCollection: newPost,
                                ).future,
                              );

                              await ref.read(
                                setCurrentUserDataIdProvider(
                                  currentUserId: userDataId,
                                ).future,
                              );

                              if (widget.isFollow) {
                                await ref.read(
                                  followUserProvider(
                                    followingUserDataId: widget.otherUserDataId,
                                    myUserDataId: userDataId,
                                  ).future,
                                );
                                widget.isFollow = true;
                                Navigator.of(context).pop();
                                setState(() {});
                              } else {
                                await createChat();

                                if (widget.roleId.isNotEmpty) {
                                  Map<String, dynamic> roleDetails =
                                      await FirebaseUserData.getRoleDetailsbyId(
                                        userDataId: widget.otherUserDataId,
                                        roleDocumentId: widget.roleId,
                                      );
                                  if (roleDetails.isNotEmpty) {
                                    print(
                                      "Used role details \n${roleDetails['roleName']} \n${roleDetails['roleDescription']}",
                                    );
                                    context.go(
                                      "/chat",
                                      extra: Session(
                                        isPost: widget.isPost,
                                        otherUserDataId: widget.otherUserDataId,
                                        myUserDataId: userDataId,
                                        promptOrPost: widget.prompt,
                                        trigger: true,
                                        isHomeChat: false,
                                        userRole: roleDetails['roleName'],
                                        roleDescription:
                                            roleDetails['roleDescription'],
                                        backText: '',
                                      ),
                                    );
                                  } else {
                                    print("else role block ");
                                    context.go(
                                      "/chat",
                                      extra: Session(
                                        isPost: widget.isPost,
                                        otherUserDataId: widget.otherUserDataId,
                                        myUserDataId: userDataId,
                                        promptOrPost: widget.prompt,
                                        trigger: true,
                                        backText: widget.backText,
                                        isHomeChat: widget.isHomeChat,
                                      ),
                                    );
                                  }
                                } else {
                                  context.go(
                                    "/chat",
                                    extra: Session(
                                      isPost: widget.isPost,
                                      myUserDataId: userDataId,
                                      otherUserDataId: widget.otherUserDataId,
                                      promptOrPost: widget.prompt,
                                      trigger: true,
                                      backText: widget.backText,
                                      isHomeChat: widget.isHomeChat,
                                    ),
                                  );
                                }
                              }
                              setState(() {
                                isGoogleSignUpLoading = false;
                              });
                              CustomToast.successToast(
                                context,
                                getLocalizedPageName(context, "SignUp Success"),
                                getLocalizedPageName(
                                  context,
                                  "Welcome to Server Vanilla",
                                ),
                              );
                            }
                          }
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset('assets/google_logo.png', height: 30),
                            const SizedBox(width: 10),
                            isGoogleSignUpLoading
                                ? const CircularProgressIndicator()
                                : Text(
                                    getLocalizedPageName(
                                      context,
                                      "SignUp with Google",
                                    ),
                                    style: const TextStyle(
                                      color: Colors.blueGrey,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        const Expanded(
                          child: Divider(
                            color: Colors.black26,
                            indent: 2,
                            thickness: 1,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                            getLocalizedPageName(context, "or"),
                            style: const TextStyle(color: Colors.black54),
                          ),
                        ),
                        const Expanded(
                          child: Divider(
                            color: Colors.black26,
                            endIndent: 2,
                            thickness: 1,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: authNamecontroller,
                      textAlign: TextAlign.left,
                      textInputAction: TextInputAction.go,
                      onChanged: (value) {},
                      decoration: InputDecoration(
                        suffixIcon: const Icon(IconlyLight.addUser),
                        labelText: getLocalizedPageName(context, "Username"),
                        labelStyle: const TextStyle(fontSize: 14),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            color: Colors.black.withOpacity(0.3),
                          ),
                        ),
                      ),
                    ),
                    TextField(
                      controller: authemailcontroller,
                      autofillHints: const [AutofillHints.email],
                      textAlign: TextAlign.left,
                      textInputAction: TextInputAction.go,
                      onChanged: (value) {},
                      decoration: InputDecoration(
                        suffixIcon: const Icon(IconlyLight.message),
                        labelText: getLocalizedPageName(context, "Email"),
                        labelStyle: const TextStyle(fontSize: 14),
                        errorText: isEmailCheck ? "Invalid Email" : null,
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            color: Colors.black.withOpacity(0.3),
                          ),
                        ),
                      ),
                    ),
                    TextField(
                      controller: authPasswordcontroller,
                      textAlign: TextAlign.left,
                      obscureText: !passwordVisible,
                      autofillHints: const [AutofillHints.password],
                      textInputAction: TextInputAction.go,
                      onChanged: (value) {},
                      decoration: InputDecoration(
                        suffixIcon: IconButton(
                          icon: Icon(
                            passwordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              passwordVisible = !passwordVisible;
                            });
                          },
                        ),
                        labelText: getLocalizedPageName(context, "Password"),
                        labelStyle: const TextStyle(fontSize: 14),
                        errorText: isPasswordCheck ? "isPassword" : null,
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            color: Colors.black.withOpacity(0.3),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 26),
                    isSignUpLoading
                        ? const CircularProgressIndicator()
                        : CustomButton(
                            width: 400,
                            text: getLocalizedPageName(context, "SignUp"),
                            bgColor: ColorManager.vanillaPrimary,
                            onPressed: () async {
                              if (authemailcontroller.text.contains("@") &&
                                  authPasswordcontroller.text.length >= 6 &&
                                  authNamecontroller.text.isNotEmpty) {
                                setState(() {
                                  isSignUpLoading = true;
                                });
                                try {
                                  await ref.read(
                                    signUpUserProvider(
                                      userInfo: Auth(
                                        email: authemailcontroller.text,
                                        password: authPasswordcontroller.text,
                                      ),
                                    ).future,
                                  );
                                  final userInfo = UserModel(
                                    userId:
                                        FirebaseAuth
                                            .instance
                                            .currentUser
                                            ?.uid ??
                                        "",
                                    email: authemailcontroller.text,
                                    timeStamp: Timestamp.now(),
                                    phoneNumber: 0,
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
                                        userId: userInfo.userId,
                                        userName: authNamecontroller.text,
                                        userProfilePic: defaultProfilePic,
                                        userType: 'person',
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
                                    userName: authNamecontroller.text,
                                    prompts: getDefaultPrompts,
                                  );

                                  await DefaultChat.addDefaultPersonChat(
                                    myUserDataId: userDataId,
                                    myUserName: authNamecontroller.text,
                                    userType: "person",
                                  );

                                  await FirebaseUser.addUserName(
                                    userId: userInfo.userId,
                                    userDataId: userDataId,
                                    userName: authNamecontroller.text,
                                  );

                                  String defaultBackText =
                                      await FirebaseSettings.getUserPostBackText();
                                  String defaultPost =
                                      await FirebaseSettings.getUserDefaultPost();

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
                                      userDataId: userDataId,
                                      userName: authNamecontroller.text,
                                      postCollection: newPost,
                                    ).future,
                                  );

                                  await ref.read(
                                    setCurrentUserDataIdProvider(
                                      currentUserId: userDataId,
                                    ).future,
                                  );

                                  if (widget.isFollow) {
                                    await ref.read(
                                      followUserProvider(
                                        followingUserDataId:
                                            widget.otherUserDataId,
                                        myUserDataId: userDataId,
                                      ).future,
                                    );
                                    widget.isFollow = true;
                                    Navigator.of(context).pop();
                                    setState(() {});
                                  } else {
                                    await createChat();
                                    if (widget.roleId.isNotEmpty) {
                                      Map<String, dynamic> roleDetails =
                                          await FirebaseUserData.getRoleDetailsbyId(
                                            userDataId: widget.otherUserDataId,
                                            roleDocumentId: widget.roleId,
                                          );
                                      if (roleDetails.isNotEmpty) {
                                        print(
                                          "Used role details \n${roleDetails['roleName']} \n${roleDetails['roleDescription']}",
                                        );
                                        context.go(
                                          "/chat",
                                          extra: Session(
                                            isPost: widget.isPost,
                                            otherUserDataId:
                                                widget.otherUserDataId,
                                            myUserDataId: userDataId,
                                            promptOrPost: widget.prompt,
                                            trigger: true,
                                            isHomeChat: false,
                                            userRole: roleDetails['roleName'],
                                            roleDescription:
                                                roleDetails['roleDescription'],
                                            backText: '',
                                          ),
                                        );
                                      } else {
                                        context.go(
                                          "/chat",
                                          extra: Session(
                                            isPost: widget.isPost,
                                            myUserDataId: userDataId,
                                            otherUserDataId:
                                                widget.otherUserDataId,
                                            promptOrPost: widget.prompt,
                                            trigger: true,
                                            backText: widget.backText,
                                            isHomeChat: widget.isHomeChat,
                                          ),
                                        );
                                      }
                                    } else {
                                      context.go(
                                        "/chat",
                                        extra: Session(
                                          isPost: widget.isPost,
                                          myUserDataId: userDataId,
                                          otherUserDataId:
                                              widget.otherUserDataId,
                                          promptOrPost: widget.prompt,
                                          trigger: true,
                                          backText: widget.backText,
                                          isHomeChat: widget.isHomeChat,
                                        ),
                                      );
                                    }
                                  }
                                  setState(() {
                                    isSignUpLoading = false;
                                  });
                                  TextInput.finishAutofillContext();
                                  CustomToast.successToast(
                                    context,
                                    getLocalizedPageName(
                                      context,
                                      "SignUp Success",
                                    ),
                                    getLocalizedPageName(
                                      context,
                                      "Welcome to Server Vanilla",
                                    ),
                                  );
                                } catch (e) {
                                  setState(() {
                                    isSignUpLoading = false;
                                  });
                                  CustomToast.failureToast(
                                    context,
                                    "SignUp error",
                                    e.toString(),
                                  );
                                }
                              } else {
                                if (authNamecontroller.text.isEmpty) {
                                  CustomToast.failureToast(
                                    context,
                                    getLocalizedPageName(
                                      context,
                                      "No username",
                                    ),
                                    getLocalizedPageName(
                                      context,
                                      "Enter a valid username",
                                    ),
                                  );
                                }
                                if (!authemailcontroller.text.contains("@")) {
                                  CustomToast.failureToast(
                                    context,
                                    getLocalizedPageName(
                                      context,
                                      "Invalid email",
                                    ),
                                    getLocalizedPageName(
                                      context,
                                      "Enter a valid email",
                                    ),
                                  );
                                }
                                if (authPasswordcontroller.text.length < 6) {
                                  CustomToast.failureToast(
                                    context,
                                    getLocalizedPageName(
                                      context,
                                      "Invalid password",
                                    ),
                                    getLocalizedPageName(
                                      context,
                                      "Password should be higher than 6 letters",
                                    ),
                                  );
                                }
                              }
                            },
                            textColor: ColorManager.white,
                          ),
                    const SizedBox(height: 20),
                    TextButton(
                      onPressed: () {
                        _flipcontroller.toggleCard();
                      },
                      child: Text(
                        getLocalizedPageName(
                          context,
                          "already have an account?",
                        ),
                        style: const TextStyle(
                          color: ColorManager.vanillaPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        back: Container(
          height: 568,
          width: 400,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.black, width: 0.1),
            boxShadow: [
              BoxShadow(color: Colors.white.withOpacity(0.3), blurRadius: 25.0),
            ],
            color: ColorManager.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: SingleChildScrollView(
            // keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: AutofillGroup(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 10),
                    Align(
                      alignment: Alignment.topRight,
                      child: InkWell(
                        onTap: () {
                          return Navigator.of(context).pop();
                        },
                        child: const Icon(Icons.cancel_outlined),
                      ),
                    ),
                    Stack(
                      children: [
                        Center(
                          child: Text(
                            getLocalizedPageName(context, "Login"),
                            style: const TextStyle(
                              color: ColorManager.vanillaPrimary,
                              fontSize: 40,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.all(
                          Radius.circular(16),
                        ),
                        color: Colors.grey[200],
                        border: Border.all(color: Colors.white),
                      ),
                      child: InkWell(
                        onTap: () async {},
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset('assets/google_logo.png', height: 30),
                            const SizedBox(width: 10),
                            isGoogleLoginLoading
                                ? const CircularProgressIndicator()
                                : Text(
                                    getLocalizedPageName(
                                      context,
                                      "Log in with Google",
                                    ),
                                    style: const TextStyle(
                                      color: Colors.blueGrey,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Expanded(
                          child: Divider(
                            color: Colors.black26,
                            indent: 2,
                            thickness: 1,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8.0),
                          child: Text(
                            getLocalizedPageName(context, "or"),
                            style: const TextStyle(color: Colors.black54),
                          ),
                        ),
                        const Expanded(
                          child: Divider(
                            color: Colors.black26,
                            endIndent: 2,
                            thickness: 1,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Container(
                      child: TextFormField(
                        controller: authemailcontroller,
                        autofillHints: const [AutofillHints.email],
                        textAlign: TextAlign.left,
                        textInputAction: TextInputAction.go,
                        onChanged: (value) {},
                        decoration: InputDecoration(
                          suffixIcon: const Icon(IconlyLight.message),
                          focusColor: ColorManager.vanillaPrimary,
                          labelText: getLocalizedPageName(context, "Email"),
                          labelStyle: const TextStyle(fontSize: 14),
                          errorText: isEmailCheck ? "Invalid Email" : null,
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              width: 1,
                              color: Colors.black.withOpacity(0.3),
                            ),
                          ),
                        ),
                      ),
                    ),
                    TextFormField(
                      controller: authPasswordcontroller,
                      autofillHints: const [AutofillHints.password],
                      obscureText: !passwordVisible,
                      textAlign: TextAlign.left,
                      textInputAction: TextInputAction.go,
                      onChanged: (value) {},
                      decoration: InputDecoration(
                        suffixIcon: IconButton(
                          icon: Icon(
                            passwordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                          ),
                          onPressed: () {
                            setState(() {
                              passwordVisible = !passwordVisible;
                            });
                          },
                        ),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            color: Colors.black.withOpacity(0.3),
                          ),
                        ),
                        labelText: getLocalizedPageName(context, "Password"),
                        labelStyle: const TextStyle(fontSize: 14),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () async {
                            if (authemailcontroller.text.contains("@")) {
                              try {
                                await FirebaseAuth.instance
                                    .sendPasswordResetEmail(
                                      email: authemailcontroller.text,
                                    );

                                CustomToast.successToast(
                                  context,
                                  getLocalizedPageName(
                                    context,
                                    "Reset password link sent",
                                  ),
                                  getLocalizedPageName(
                                    context,
                                    "Please check your email",
                                  ),
                                );
                              } catch (e) {
                                CustomToast.failureToast(
                                  context,
                                  "Reset password link unsuccesful",
                                  "Error forgot pass : $e",
                                );
                              }
                            } else {
                              CustomToast.failureToast(
                                context,
                                getLocalizedPageName(context, "Invalid email"),
                                getLocalizedPageName(
                                  context,
                                  "please enter the correct mail",
                                ),
                              );
                            }
                          },
                          child: Text(
                            textAlign: TextAlign.center,
                            getLocalizedPageName(context, "forgot password ?"),
                            style: TextStyle(
                              color: ColorManager.vanillaPrimary.withOpacity(
                                0.8,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    isLoginLoading
                        ? const CircularProgressIndicator()
                        : CustomButton(
                            width: 400,
                            text: getLocalizedPageName(context, "Login"),
                            bgColor: ColorManager.vanillaPrimary,
                            onPressed: () async {
                              if (authemailcontroller.text.contains("@") &&
                                  authPasswordcontroller.text.length >= 6) {
                                setState(() {
                                  isLoginLoading = true;
                                });
                                try {
                                  final user = await ref.read(
                                    loginUserProvider(
                                      userInfo: Auth(
                                        email: authemailcontroller.text,
                                        password: authPasswordcontroller.text,
                                      ),
                                    ).future,
                                  );

                                  print("Login success");

                                  List<Map<String, dynamic>>? usersDataList =
                                      await FirebaseUser.fetchUsernames(
                                        FirebaseAuth.instance.currentUser!.uid,
                                      );

                                  UserData? userData = await ref.read(
                                    getUserDataUsingDataIdProvider(
                                      userDataId: usersDataList[0].keys.first,
                                    ).future,
                                  );

                                  await ref.read(
                                    setCurrentUserDataIdProvider(
                                      currentUserId: userData!.userDataId,
                                    ).future,
                                  );

                                  try {
                                    if (widget.isFollow) {
                                      await ref.read(
                                        followUserProvider(
                                          followingUserDataId:
                                              widget.otherUserDataId,
                                          myUserDataId: userData.userDataId,
                                        ).future,
                                      );

                                      widget.isFollow = true;
                                      Navigator.of(context).pop();
                                      setState(() {});
                                    } else {
                                      await createChat();
                                      if (widget.roleId.isNotEmpty) {
                                        Map<String, dynamic> roleDetails =
                                            await FirebaseUserData.getRoleDetailsbyId(
                                              userDataId:
                                                  widget.otherUserDataId,
                                              roleDocumentId: widget.roleId,
                                            );
                                        if (roleDetails.isNotEmpty) {
                                          print(
                                            "Used role details \n${roleDetails['roleName']} \n${roleDetails['roleDescription']}",
                                          );
                                          context.go(
                                            "/chat",
                                            extra: Session(
                                              isPost: widget.isPost,
                                              otherUserDataId:
                                                  widget.otherUserDataId,
                                              myUserDataId: userData.userDataId,
                                              promptOrPost: widget.prompt,
                                              trigger: true,
                                              isHomeChat: false,
                                              userRole: roleDetails['roleName'],
                                              roleDescription:
                                                  roleDetails['roleDescription'],
                                              backText: '',
                                            ),
                                          );
                                        } else {
                                          context.go(
                                            "/chat",
                                            extra: Session(
                                              isPost: widget.isPost,
                                              myUserDataId: userData.userDataId,
                                              otherUserDataId:
                                                  widget.otherUserDataId,
                                              promptOrPost: widget.prompt,
                                              trigger: true,
                                              isHomeChat: widget.isHomeChat,
                                              backText: widget.backText,
                                            ),
                                          );
                                        }
                                      } else {
                                        context.go(
                                          "/chat",
                                          extra: Session(
                                            isPost: widget.isPost,
                                            myUserDataId: userData.userDataId,
                                            otherUserDataId:
                                                widget.otherUserDataId,
                                            promptOrPost: widget.prompt,
                                            trigger: true,
                                            isHomeChat: widget.isHomeChat,
                                            backText: widget.backText,
                                          ),
                                        );
                                      }
                                    }
                                    setState(() {
                                      isLoginLoading = false;
                                    });
                                  } catch (e) {
                                    setState(() {
                                      isLoginLoading = false;
                                    });
                                    print(
                                      "Error going to chats : ${e.toString()}",
                                    );
                                  }
                                } catch (e) {
                                  setState(() {
                                    isLoginLoading = false;
                                  });
                                  CustomToast.failureToast(
                                    context,
                                    "Login Error",
                                    e.toString(),
                                  );
                                }

                                Navigator.of(context).pop();
                                CustomToast.successToast(
                                  context,
                                  getLocalizedPageName(
                                    context,
                                    "Login Success",
                                  ),
                                  getLocalizedPageName(
                                    context,
                                    "Welcome back to Server Vanilla",
                                  ),
                                );
                              } else {
                                if (!authemailcontroller.text.contains("@")) {
                                  CustomToast.failureToast(
                                    context,
                                    getLocalizedPageName(
                                      context,
                                      "Invalid email",
                                    ),
                                    getLocalizedPageName(
                                      context,
                                      "Enter a valid email",
                                    ),
                                  );
                                }
                                if (authPasswordcontroller.text.length < 6) {
                                  CustomToast.failureToast(
                                    context,
                                    getLocalizedPageName(
                                      context,
                                      "Invalid password",
                                    ),
                                    getLocalizedPageName(
                                      context,
                                      "Password should be higher than 6 letters",
                                    ),
                                  );
                                }
                              }
                            },
                            textColor: ColorManager.white,
                          ),
                    const SizedBox(height: 18),
                    GestureDetector(
                      onTap: () {
                        _flipcontroller.toggleCard();
                      },
                      child: Text(
                        getLocalizedPageName(context, "don't have an account?"),
                        style: TextStyle(color: ColorManager.vanillaPrimary),
                      ),
                    ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> createChat() async {
    try {
      UserData? myUserData;
      UserData? otherUserData;
      String selectedUserDataId = ref.read(getCurrentUserDataIdProvider);

      myUserData = await ref.read(
        getUserDataUsingDataIdProvider(userDataId: selectedUserDataId).future,
      );

      otherUserData = await ref.read(
        getUserDataUsingDataIdProvider(
          userDataId: widget.otherUserDataId,
        ).future,
      );

      await ref.read(
        addSearchProvider(
          search: SearchModel(
            searchId: "",
            searchedText: widget.prompt,
            userDataId: widget.otherUserDataId,
            searchedUser: otherUserData!.userName,
            timeStamp: Timestamp.now(),
            searchingUser: myUserData!.userName,
            searchingUserDataId: myUserData.userDataId,
          ),
        ).future,
      );

      await NewFirebaseChats.addChatPage(
        myUserDataId: myUserData.userDataId,
        myUserName: myUserData.userName,
        otherUserDataId: widget.otherUserDataId,
        otherUserName: otherUserData.userName,
      );

      await NewFirebaseChats.addChatPage(
        myUserDataId: widget.otherUserDataId,
        myUserName: otherUserData.userName,
        otherUserDataId: myUserData.userDataId,
        otherUserName: myUserData.userName,
      );
    } catch (e) {
      CustomToast.failureToast(context, "User Data failed", e.toString());

      print("User Data failed ${e.toString()}");
    }
  }
}
