import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/domain/models/chats/chat_models/session.dart';
import 'package:servervanilla2026/domain/providers/auth/auth_provider.dart';
import 'package:servervanilla2026/l10n/l1On.dart';

class MenuPopOver extends ConsumerStatefulWidget {
  const MenuPopOver({
    super.key,
    required this.isAdmin,
    required this.isChat,
    required this.isHome,
  });
  final bool isAdmin;
  final bool isChat;
  final bool isHome;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MenuPopOverState();
}

class _MenuPopOverState extends ConsumerState<MenuPopOver> {
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 4),
        InkWell(
          onTap: () {
            context.go('/');
          },
          child: SizedBox(
            width: 180,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(IconlyLight.home, color: Colors.white),
                const SizedBox(width: 60),
                Text(
                  textAlign: TextAlign.left,
                  getLocalizedPageName(context, "Home"),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
        if (widget.isAdmin) const SizedBox(height: 4),
        if (widget.isAdmin)
          InkWell(
            onTap: () {
              context.go('/admin');
            },
            child: SizedBox(
              width: 180,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(IconlyLight.profile, color: Colors.white),
                  const SizedBox(width: 60),
                  Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      textAlign: TextAlign.left,
                      getLocalizedPageName(context, "Admin"),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        if (!widget.isChat) const SizedBox(height: 4),
        if (!widget.isChat)
          InkWell(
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
            },
            child: SizedBox(
              width: 180,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(IconlyLight.chat, color: Colors.white),
                  const SizedBox(width: 60),
                  Container(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      textAlign: TextAlign.left,
                      getLocalizedPageName(context, "Chat"),
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 4),
        InkWell(
          onTap: () {
            context.go('/profileadmin');
          },
          child: SizedBox(
            width: 180,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(IconlyLight.graph, color: Colors.white),
                const SizedBox(width: 60),
                Container(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    textAlign: TextAlign.left,
                    getLocalizedPageName(context, "Profile Admin"),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 4),
        InkWell(
          onTap: () {
            context.go('/profiledashboard');
          },
          child: SizedBox(
            width: 180,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Icon(IconlyLight.profile, color: Colors.white),
                const SizedBox(width: 60),
                Container(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    textAlign: TextAlign.left,
                    getLocalizedPageName(context, "Profile Dashboard"),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 4),
        InkWell(
          onTap: () {
            context.go('/profile');
          },
          child: SizedBox(
            width: 180,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(IconlyLight.profile, color: Colors.white),
                const SizedBox(width: 60),
                Text(
                  getLocalizedPageName(context, "Profile"),
                  textAlign: TextAlign.left,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 4),
        InkWell(
          onTap: () async {
            await ref.read(signOutProvider.future);

            ref.read(signUpAnonymouslyProvider);

            if (!widget.isChat) {
              Navigator.of(context).pop();
            }
            if (!widget.isHome) {
              Navigator.of(context).pop();
            }

            context.pushReplacement("/");
            setState(() {});
          },
          child: SizedBox(
            width: 180,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(IconlyLight.logout, color: ColorManager.alertColor),
                const SizedBox(width: 60),
                Text(
                  getLocalizedPageName(context, "Logout"),
                  textAlign: TextAlign.left,
                  style: const TextStyle(
                    color: ColorManager.alertColor,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
      ],
    );
  }
}
