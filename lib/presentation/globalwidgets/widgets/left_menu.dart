import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/app_bar.dart';

class LeftMenu extends StatelessWidget {
  const LeftMenu({super.key, this.appNavBar, required this.isAdminCheck});

  final AppNavBar? appNavBar;

  final bool isAdminCheck;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (isAdminCheck)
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
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("@Home"), Icon(IconlyLight.home)],
                ),
              ),
            ),
          ),
        if (isAdminCheck)
          GestureDetector(
            onTap: () {
              context.go("/@adminchat");
              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("@chat"), Icon(IconlyLight.message)],
                ),
              ),
            ),
          ),
        if (isAdminCheck)
          GestureDetector(
            onTap: () {
              context.go("/adminusers");

              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("Admin"), Icon(IconlyLight.home)],
                ),
              ),
            ),
          ),
        if (isAdminCheck)
          GestureDetector(
            onTap: () {
              context.go("/homesettings");

              Navigator.of(context).pop();
            },
            child: const SizedBox(
              height: 50,
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [Text("home"), Icon(IconlyLight.home)],
                ),
              ),
            ),
          ),
        if (appNavBar != null)
          SizedBox(
            height: 50,
            width: 80,
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(IconlyLight.user2),
                  Expanded(
                    child: FittedBox(
                      fit: BoxFit.fitWidth,
                      child: Container(
                        child: Text(
                          appNavBar!.userName,
                          overflow: TextOverflow.fade,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (appNavBar != null)
          SizedBox(
            height: 50,
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(IconlyLight.chat),
                  Text(appNavBar!.totalChatUser.toString()),
                ],
              ),
            ),
          ),
        if (appNavBar != null)
          SizedBox(
            height: 50,
            child: Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(IconlyLight.heart),
                  Text(appNavBar!.totalLikeUser.toString()),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
