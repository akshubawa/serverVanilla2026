import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/domain/models/chats/chat_models/session.dart';
import 'package:servervanilla2026/domain/providers/auth/auth_provider.dart';

class ProfilePopOver extends ConsumerStatefulWidget {
  const ProfilePopOver({super.key, this.isAdminCheck = false});
  final bool isAdminCheck;

  @override
  ConsumerState<ProfilePopOver> createState() => _ProfilePopOverState();
}

class _ProfilePopOverState extends ConsumerState<ProfilePopOver> {
  @override
  Widget build(BuildContext context) {
    if (FirebaseAuth.instance.currentUser!.isAnonymous) {
      return Column(
        children: [
          GestureDetector(
            onTap: () {
              context.go("/");
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("Home"), Icon(IconlyLight.home)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              context.go("/search");
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("Search"), Icon(IconlyLight.search)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              context.go("/login");
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("Login"), Icon(IconlyLight.login)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              context.go("/signUp");
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "SignUp",
                      style: TextStyle(color: ColorManager.secondaryColor),
                    ),
                    Icon(
                      IconlyLight.addUser,
                      color: ColorManager.secondaryColor,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    } else if (widget.isAdminCheck) {
      return Column(
        children: [
          GestureDetector(
            onTap: () {
              context.go("/");
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("Home"), Icon(IconlyLight.home)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              context.go("/search");
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("Search"), Icon(IconlyLight.search)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              context.go(
                "/chat",
                extra: Session(
                  isPost: false,
                  myUserDataId: "",
                  promptOrPost: "",
                  trigger: false,
                  otherUserDataId: '',
                  backText: '',
                ),
              );
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("Chat"), Icon(IconlyLight.message)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () async {
              context.go("/aboutme");
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("About Me"), Icon(IconlyLight.profile)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () async {
              context.go("/posts");
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("Post"), Icon(IconlyLight.plus)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () async {
              context.go("/prompts");
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("Prompt"), Icon(IconlyLight.plus)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () async {
              context.go("/profile");

              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("Profile"), Icon(IconlyLight.user2)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () async {
              await ref.read(signOutProvider.future);

              Navigator.of(context).pop();
              setState(() {});
              context.pushReplacement("/");
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "SignOut",
                      style: TextStyle(color: ColorManager.alertColor),
                    ),
                    Icon(IconlyLight.logout, color: ColorManager.alertColor),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    } else {
      return Column(
        children: [
          GestureDetector(
            onTap: () {
              context.go("/");
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [Text("Home"), Icon(IconlyLight.home)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              context.go("/@home");
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [Text("@Home"), Icon(IconlyLight.home)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              context.go("/search");
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("Search"), Icon(IconlyLight.search)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              context.go(
                "/chat",
                extra: Session(
                  isPost: false,
                  myUserDataId: "",
                  promptOrPost: "",
                  trigger: false,
                  otherUserDataId: '',
                  backText: '',
                ),
              );
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("Chat"), Icon(IconlyLight.message)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () async {
              context.go("/aboutme");
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("About Me"), Icon(IconlyLight.profile)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () async {
              context.go("/posts");
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("Post"), Icon(IconlyLight.plus)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () async {
              context.go("/prompts");
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("Prompt"), Icon(IconlyLight.plus)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () async {
              context.go("/profile");
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("Profile"), Icon(IconlyLight.user2)],
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () async {
              await ref.read(signOutProvider.future);

              context.pushReplacement("/");
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "SignOut",
                      style: TextStyle(color: ColorManager.alertColor),
                    ),
                    Icon(IconlyLight.logout, color: ColorManager.alertColor),
                  ],
                ),
              ),
            ),
          ),
        ],
      );
    }
  }
}
