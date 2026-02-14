import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:popover/popover.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/left_menu.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/profile_pic.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/profile_popover.dart';

class AppNavBar extends ConsumerStatefulWidget {
  const AppNavBar({
    super.key,
    required this.onPressEdit,
    this.showEdit = false,
    this.showProfile = true,
    this.visitingUserId = "",
    required this.profileName,
    this.logoHeight = 100,
    this.burgerMenu = Colors.black,
    this.showMenu = false,
    this.showRightMenu = true,
    this.totalChatUser = 0,
    this.totalLikeUser = 0,
    this.userName = "",
    this.userProfile = "",
  });

  final VoidCallback onPressEdit;
  final String profileName;
  final String userProfile;
  final String visitingUserId;

  final double logoHeight;
  final Color burgerMenu;

  final bool showMenu;
  final bool showRightMenu;
  final bool showEdit;
  final bool showProfile;

  final int totalChatUser;
  final int totalLikeUser;
  final String userName;

  @override
  ConsumerState<AppNavBar> createState() => _AppNavBarState();
}

class _AppNavBarState extends ConsumerState<AppNavBar> {
  final TextEditingController emailOrPhone = TextEditingController();

  String followText = "Follow";

  @override
  void dispose() {
    emailOrPhone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.showProfile ? 200 : 140,
      width: 600,
      child: Stack(
        children: [
          Column(
            children: [
              const SizedBox(height: 20),
              if (widget.showProfile)
                ProfilePic(
                  image: widget.userProfile,
                  editFunction: widget.onPressEdit,
                  showEdit: widget.showEdit,
                ),
              if (!widget.showProfile)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 30.0),
                  child: Center(child: Text("servervanilla2026")),
                ),
            ],
          ),
          if (widget.showMenu)
            Positioned(
              top: 50,
              left: 30,
              child: SizedBox(
                width: 80,
                child: Builder(
                  builder: (context) {
                    return GestureDetector(
                      onTap: () {
                        bool adminCheck = ref.read(getIsAdminProvider);
                        if (adminCheck) {
                          showPopover(
                            context: context,
                            bodyBuilder: (context) => LeftMenu(
                              appNavBar: widget,
                              isAdminCheck: adminCheck,
                            ),
                            onPop: () => print('Popover was popped!'),
                            direction: PopoverDirection.bottom,
                            width: 100,
                            height: 350,
                            arrowHeight: 15,
                            arrowWidth: 30,
                          );
                        } else {
                          showPopover(
                            context: context,
                            bodyBuilder: (context) => LeftMenu(
                              appNavBar: widget,
                              isAdminCheck: adminCheck,
                            ),
                            onPop: () => print('Popover was popped!'),
                            direction: PopoverDirection.bottom,
                            width: 100,
                            height: 150,
                            arrowHeight: 15,
                            arrowWidth: 30,
                          );
                        }
                      },
                      child: Icon(Icons.menu_sharp, color: widget.burgerMenu),
                    );
                  },
                ),
              ),
            ),
          if (widget.profileName.isNotEmpty)
            Align(
              alignment: Alignment.center,
              child: Container(
                child: Text(
                  widget.profileName,
                  style: const TextStyle(fontSize: 42),
                ),
              ),
            ),
          if (widget.showRightMenu)
            Positioned(
              top: 50,
              right: 30,
              child: Container(
                child: Builder(
                  builder: (context) {
                    return GestureDetector(
                      onTap: () {
                        print("pressed on burger menu");
                        try {
                          bool adminCheck = ref.read(getIsAdminProvider);
                          print("after admin check $adminCheck");
                          print(
                            !FirebaseAuth.instance.currentUser!.isAnonymous,
                          );
                          if (adminCheck) {
                            showPopover(
                              context: context,
                              bodyBuilder: (context) =>
                                  ProfilePopOver(isAdminCheck: adminCheck),
                              onPop: () => print('Popover was popped!'),
                              direction: PopoverDirection.bottom,
                              width: 100,
                              height: 400,
                              arrowHeight: 15,
                              arrowWidth: 30,
                            );
                          } else if (!FirebaseAuth
                              .instance
                              .currentUser!
                              .isAnonymous) {
                            print("is anonymous");
                            showPopover(
                              context: context,
                              bodyBuilder: (context) => const ProfilePopOver(),
                              onPop: () => print('Popover was popped!'),
                              direction: PopoverDirection.bottom,
                              width: 100,
                              height: 450,
                              arrowHeight: 15,
                              arrowWidth: 30,
                            );
                          } else {
                            showPopover(
                              context: context,
                              bodyBuilder: (context) => const ProfilePopOver(),
                              onPop: () => print('Popover was popped!'),
                              direction: PopoverDirection.bottom,
                              width: 100,
                              height: 200,
                              arrowHeight: 15,
                              arrowWidth: 30,
                            );
                          }
                        } catch (e) {
                          print(e.toString());
                        }
                      },
                      child: Icon(Icons.menu_sharp, color: widget.burgerMenu),
                    );
                  },
                ),
              ),
            ),
        ],
      ),
    );
  }
}
