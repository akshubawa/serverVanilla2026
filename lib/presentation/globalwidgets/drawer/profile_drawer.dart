import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/domain/models/chats/chat_models/session.dart';
import 'package:servervanilla2026/domain/providers/auth/auth_provider.dart';
import 'package:servervanilla2026/l10n/l1On.dart';

class ProfileDrawer extends ConsumerWidget {
  final bool isAdmin;
  final bool isChat;
  final bool isHome;
  final bool isAnonymous;
  final String userProfile;
  final String homeUserName;
  final String userTagline;
  final String otherUserDataId, myUserDataId;
  final bool isUpdateProfile;
  final Function() updateProfile;

  final Function() onLogOut;

  const ProfileDrawer({
    super.key,
    required this.isAdmin,
    required this.isChat,
    required this.isHome,
    required this.isAnonymous,
    required this.onLogOut,
    required this.updateProfile,
    this.isUpdateProfile = false,
    this.userProfile = "",
    this.homeUserName = "",
    this.userTagline = "",
    this.myUserDataId = "",
    this.otherUserDataId = "",
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const iconPadding = 16.0;

    return Drawer(
      elevation: 10,
      child: Container(
        child: Column(
          children: [
            // Add the profile header
            if (!isAnonymous)
              Container(
                // color: Colors.grey[200],
                padding: const EdgeInsets.symmetric(
                  vertical: 20,
                  horizontal: 16,
                ),
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.bottomRight,
                      children: [
                        Container(
                          width: 100,
                          height: 100,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: ColorManager.vanillaPrimary,
                              width: 3,
                            ),
                          ),
                          child: CircleAvatar(
                            radius: 80,
                            backgroundImage: NetworkImage(userProfile),
                          ),
                        ),
                        if (isUpdateProfile)
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: CircleAvatar(
                              radius: 12,
                              backgroundColor: ColorManager.vanillaPrimary,
                              child: InkWell(
                                onTap: () {
                                  updateProfile();
                                },
                                child: const Icon(
                                  Icons.edit,
                                  color: Colors.white,
                                  size: 16,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          homeUserName,
                          style: GoogleFonts.raleway(
                            textStyle: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          userTagline,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(0),
                children: [
                  _buildListTile(
                    context,
                    IconlyLight.home,
                    getLocalizedPageName(context, "Home"),
                    onTap: () => context.go('/'),
                    isActive: isHome,
                  ),
                  if (isAdmin && !isAnonymous)
                    _buildListTile(
                      context,
                      IconlyLight.user2,
                      getLocalizedPageName(context, "Admin"),
                      onTap: () => context.go('/admin'),
                      isActive: false,
                    ),
                  if (!isChat && !isAnonymous)
                    _buildListTile(
                      context,
                      IconlyLight.chat,
                      "Chat",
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
                      isActive: false,
                    ),
                  if (!isAnonymous)
                    _buildListTile(
                      context,
                      IconlyLight.profile,
                      getLocalizedPageName(context, "Profile"),
                      onTap: () => context.go('/profile'),
                      isActive: false,
                    ),
                  if (!isAnonymous)
                    _buildListTile(
                      context,
                      IconlyLight.password,
                      getLocalizedPageName(context, "Profile Admin"),
                      onTap: () => context.go('/profileadmin'),
                      isActive: false,
                    ),

                  if (!isAnonymous)
                    _buildListTile(
                      context,
                      IconlyLight.graph,
                      getLocalizedPageName(context, "Profile Dashboard"),
                      onTap: () => context.go('/profiledashboard'),
                      isActive: false,
                    ),
                  if (!isAnonymous)
                    _buildListTile(
                      context,
                      IconlyLight.logout,
                      getLocalizedPageName(context, "Logout"),
                      iconColor: ColorManager.alertColor,
                      onTap: () async {
                        await ref.read(signOutProvider.future);

                        Navigator.of(context).pop();
                        onLogOut();
                      },
                      isActive: false,
                      textStyle: const TextStyle(
                        color: ColorManager.alertColor,
                      ),
                    ),
                  if (isAnonymous)
                    _buildListTile(
                      context,
                      IconlyLight.profile,
                      getLocalizedPageName(context, "Login"),
                      onTap: () => context.go('/login'),
                      isActive: false,
                      iconColor: ColorManager.vanillaPrimary,
                      textStyle: const TextStyle(
                        color: ColorManager.vanillaPrimary,
                      ),
                    ),
                  if (isAnonymous)
                    _buildListTile(
                      context,
                      IconlyLight.addUser,
                      getLocalizedPageName(context, "Sign Up"),
                      onTap: () => context.go('/signUp'),
                      isActive: false,
                      iconColor: ColorManager.vanillaPrimary,
                      textStyle: const TextStyle(
                        color: ColorManager.vanillaPrimary,
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListTile(
    BuildContext context,
    IconData icon,
    String label, {
    required VoidCallback onTap,
    bool isActive = false,
    Color iconColor = Colors.black,
    TextStyle textStyle = const TextStyle(),
  }) {
    return ListTile(
      leading: Icon(icon, color: iconColor),
      title: Text(
        getLocalizedPageName(context, label),
        style: textStyle.copyWith(
          fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
          color: isActive ? ColorManager.vanillaPrimary : Colors.black,
        ),
      ),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
    );
  }
}
