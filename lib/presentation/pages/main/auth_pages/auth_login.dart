import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_prompts.dart';
import 'package:servervanilla2026/data/firebase/admin/settings/firebase_settings.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';

import 'package:servervanilla2026/data/functions/chat/default_chat.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/main/auth/auth_model.dart';
import 'package:servervanilla2026/domain/models/user/posts/post_model.dart';

import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/models/user/users/user_model.dart';
import 'package:servervanilla2026/domain/providers/auth/auth_provider.dart';
import 'package:servervanilla2026/domain/providers/user/posts/posts_provider.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/domain/providers/user/users/firebase_users.dart';
import 'package:servervanilla2026/l10n/l1On.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/custom_button.dart';

class AuthLogin extends ConsumerStatefulWidget {
  const AuthLogin({super.key});

  @override
  ConsumerState<AuthLogin> createState() => _AuthLoginState();
}

class _AuthLoginState extends ConsumerState<AuthLogin> {
  final TextEditingController authemailcontroller = TextEditingController();
  final TextEditingController authPasswordcontroller = TextEditingController();
  bool isEmailCheck = false;
  bool isPasswordCheck = false;
  bool passwordVisible = false;
  bool isLoading = false;
  bool isLoadingGoogle = false;

  String validatePassword(String value) {
    if (!(value.length > 5) && value.isNotEmpty) {
      return getLocalizedPageName(
        context,
        "Password should contain more than 5 characters",
      );
    }
    return "";
  }

  @override
  void initState() {
    passwordVisible = false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: ColorManager.vanillaPrimary,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32.0),
            child: Container(
              height: 623,
              width: 400,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black, width: 0.1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.white.withOpacity(0.3),
                    blurRadius: 25.0,
                  ),
                ],
                color: ColorManager.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(32.0),
                child: AutofillGroup(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 20),
                      Text(
                        getLocalizedPageName(context, "Login"),
                        style: const TextStyle(
                          color: ColorManager.vanillaPrimary,
                          fontSize: 40,
                        ),
                      ),
                      const SizedBox(height: 40),
                      isLoadingGoogle
                          ? const CircularProgressIndicator()
                          : Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                borderRadius: const BorderRadius.all(
                                  Radius.circular(16),
                                ),
                                color: Colors.grey[200],
                                border: Border.all(color: Colors.white),
                              ),
                              child: InkWell(
                                onTap: () async {
                                  try {
                                    setState(() {
                                      isLoadingGoogle = true;
                                    });
                                    final User? user = await ref.read(
                                      googleSignInProvider.future,
                                    );

                                    if (FirebaseAuth.instance.currentUser !=
                                        null) {
                                      final DocumentSnapshot userSnapshot =
                                          await FirebaseFirestore.instance
                                              .collection('users')
                                              .doc(user!.uid)
                                              .get();
                                      if (userSnapshot.exists) {
                                        try {
                                          List<Map<String, dynamic>>?
                                          usersDataList =
                                              await FirebaseUser.fetchUsernames(
                                                FirebaseAuth
                                                    .instance
                                                    .currentUser!
                                                    .uid,
                                              );
                                          print(
                                            "This is userDataList $usersDataList",
                                          );
                                          UserData? userData = await ref.read(
                                            getUserDataUsingDataIdProvider(
                                              userDataId:
                                                  usersDataList[0].keys.first,
                                            ).future,
                                          );

                                          if (userData != null) {
                                            await ref.read(
                                              setCurrentUserDataIdProvider(
                                                currentUserId:
                                                    userData.userDataId,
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
                                          } else {
                                            CustomToast.failureToast(
                                              context,
                                              "Data saving failed",
                                              "",
                                            );
                                          }
                                        } catch (e) {
                                          CustomToast.failureToast(
                                            context,
                                            "User Data failed",
                                            e.toString(),
                                          );

                                          print(
                                            "User Data failed ${e.toString()}",
                                          );
                                        }

                                        TextInput.finishAutofillContext();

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

                                        setState(() {
                                          isLoadingGoogle = false;
                                        });

                                        context.go("/");
                                      } else {
                                        setState(() {
                                          isLoadingGoogle = true;
                                        });
                                        final FirebaseAuth firestore =
                                            FirebaseAuth.instance;

                                        final userInfo = UserModel(
                                          email:
                                              firestore.currentUser?.email ??
                                              "",
                                          timeStamp: Timestamp.now(),
                                          userId:
                                              FirebaseAuth
                                                  .instance
                                                  .currentUser
                                                  ?.uid ??
                                              "",
                                          phoneNumber: 0,
                                        );
                                        await ref.read(
                                          AddUserProvider(
                                            userInfo: userInfo,
                                          ).future,
                                        );

                                        String getDefaultBackstory =
                                            await FirebaseSettings.getDefaultBackstory();
                                        String defaultProfilePic =
                                            await FirebaseSettings.getDefaultPersonProfile();
                                        List<Map<String, dynamic>>
                                        getDefaultPrompts =
                                            await FirebaseSettings.fetchDefaultPersonPrompts();

                                        String userDataId = await ref.read(
                                          addUserDataProvider(
                                            userInfo: UserData(
                                              userType: "person",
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

                                        context.go("/");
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
                                      }
                                    }
                                  } catch (e) {
                                    CustomToast.failureToast(
                                      context,
                                      "failed",
                                      "Error $e",
                                    );
                                  }

                                  setState(() {
                                    isLoadingGoogle = false;
                                  });
                                },
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(
                                      'assets/google_logo.png',
                                      height: 30,
                                    ),
                                    const SizedBox(width: 10),
                                    Text(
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
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8.0,
                            ),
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
                      const SizedBox(height: 30),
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
                          enabledBorder: UnderlineInputBorder(
                            borderSide: BorderSide(
                              width: 1,
                              color: Colors.black.withOpacity(0.3),
                            ),
                          ),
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
                                    getLocalizedPageName(
                                      context,
                                      "Reset password link unsuccesful",
                                    ),
                                    "Error : $e",
                                  );
                                }
                              } else {
                                CustomToast.failureToast(
                                  context,
                                  getLocalizedPageName(
                                    context,
                                    "Invalid email",
                                  ),
                                  getLocalizedPageName(
                                    context,
                                    "please enter the correct mail",
                                  ),
                                );
                              }
                            },
                            child: Text(
                              textAlign: TextAlign.center,
                              getLocalizedPageName(
                                context,
                                "forgot password ?",
                              ),
                              style: TextStyle(
                                color: ColorManager.vanillaPrimary.withOpacity(
                                  0.8,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      isLoading
                          ? const CircularProgressIndicator()
                          : CustomButton(
                              width: 400,
                              text: getLocalizedPageName(context, "Login"),
                              bgColor: ColorManager.vanillaPrimary,
                              onPressed: () async {
                                if (authemailcontroller.text.contains("@") &&
                                    authPasswordcontroller.text.length >= 6) {
                                  try {
                                    setState(() {
                                      isLoading = true;
                                    });
                                    final user = await ref.read(
                                      loginUserProvider(
                                        userInfo: Auth(
                                          email: authemailcontroller.text,
                                          password: authPasswordcontroller.text,
                                        ),
                                      ).future,
                                    );
                                    try {
                                      List<Map<String, dynamic>>?
                                      usersDataList =
                                          await FirebaseUser.fetchUsernames(
                                            FirebaseAuth
                                                .instance
                                                .currentUser!
                                                .uid,
                                          );
                                      print(
                                        "This is userDataList $usersDataList",
                                      );

                                      UserData? userData = await ref.read(
                                        getUserDataUsingDataIdProvider(
                                          userDataId:
                                              usersDataList[0].keys.first,
                                        ).future,
                                      );

                                      if (userData != null) {
                                        await ref.read(
                                          setCurrentUserDataIdProvider(
                                            currentUserId: userData.userDataId,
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
                                      } else {
                                        CustomToast.failureToast(
                                          context,
                                          "Data saving failed",
                                          "",
                                        );
                                      }
                                    } catch (e) {
                                      CustomToast.failureToast(
                                        context,
                                        "User Data failed",
                                        e.toString(),
                                      );

                                      print("User Data failed ${e.toString()}");
                                    }

                                    TextInput.finishAutofillContext();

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

                                    setState(() {
                                      isLoading = false;
                                    });

                                    context.go("/");
                                  } catch (e) {
                                    CustomToast.failureToast(
                                      context,
                                      "Login Error",
                                      e.toString(),
                                    );
                                  }
                                  setState(() {
                                    isLoading = false;
                                  });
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
                      TextButton(
                        onPressed: () {
                          context.goNamed("signUp");
                        },
                        child: Text(
                          getLocalizedPageName(
                            context,
                            "don't have an account?",
                          ),
                          style: const TextStyle(
                            color: ColorManager.vanillaPrimary,
                          ),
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
      ),
    );
  }
}
