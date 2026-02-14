import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:popover/popover.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/presentation/globalwidgets/popover/menu_popover.dart';
import 'package:servervanilla2026/presentation/pages/user/profile/profile_dashboard/sub_dashboard/profile_chat_dashboard.dart';
import 'package:servervanilla2026/presentation/pages/user/profile/profile_dashboard/sub_dashboard/profile_demands_dashboard.dart';
import 'package:servervanilla2026/presentation/pages/user/profile/profile_dashboard/sub_dashboard/profile_main_dashboard.dart';
import 'package:servervanilla2026/presentation/pages/user/profile/profile_dashboard/sub_dashboard/profile_search_dashboard.dart';
import 'package:servervanilla2026/presentation/pages/user/profile/profile_dashboard/sub_dashboard/profile_username_dashboard.dart';

class ProfileDashboard extends ConsumerStatefulWidget {
  ProfileDashboard({super.key, this.selectedIndex = 0});

  int selectedIndex = 0;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ProfileDashboardState();
}

class _ProfileDashboardState extends ConsumerState<ProfileDashboard> {
  int index = 0;
  List<String> usersDataList = [];

  @override
  void initState() {
    fetchUserDataList();
    super.initState();
    if (widget.selectedIndex != 0) {
      index = widget.selectedIndex;
      setState(() {});
    }
  }

  void fetchUserDataList() async {
    usersDataList = await FirebaseUser.fetchOnlyUsernames(
      FirebaseAuth.instance.currentUser!.uid,
    );
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    void onTabTapped(int newIndex) {
      setState(() {
        index = newIndex;
      });
    }

    Widget getCurrentDashboard() {
      switch (index) {
        case 0:
          return ProfileMainDashboard(
            screenHeight: screenHeight,
            screenWidth: screenWidth,
            userNamesList: usersDataList,
          );
        case 1:
          return ProfileSearchDashboard(
            screenWidth: screenWidth,
            screenHeight: screenHeight,
            userNamesList: usersDataList,
          );
        case 2:
          return ProfileChatsDashboard(
            screenWidth: screenWidth,
            screenHeight: screenHeight,
            userNamesList: usersDataList,
          );
        case 3:
          return ProfileDemandsDashboard(
            screenWidth: screenWidth,
            screenHeight: screenHeight,
            userDataList: usersDataList,
          );
        case 4:
          return ProfileUserNameDashboard(
            screenWidth: screenWidth,
            screenHeight: screenHeight,
            userNamesList: usersDataList,
          );

        default:
          return Container();
      }
    }

    return Scaffold(
      body: SizedBox(
        height: screenHeight,
        width: screenWidth,
        child: screenWidth > 700
            ? Row(
                children: [
                  // Side navigation bar for larger screens
                  Container(
                    width: 120,
                    decoration: const BoxDecoration(color: Color(0xff638DF8)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const SizedBox(height: 40),
                        SvgPicture.asset(
                          "./assets/icon/vanilla_logo.svg",
                          height: 40,
                        ),
                        const Spacer(flex: 1),
                        SizedBox(
                          height: 600,
                          child: Column(
                            children: [
                              InkWell(
                                onTap: () => onTabTapped(0),
                                child: Icon(
                                  index == 0
                                      ? Icons.dashboard
                                      : Icons.dashboard_outlined,
                                  color: Colors.white,
                                ),
                              ),
                              const Spacer(flex: 1),
                              InkWell(
                                onTap: () => onTabTapped(1),
                                child: Icon(
                                  index == 1
                                      ? IconlyBold.search
                                      : IconlyLight.search,
                                  color: Colors.white,
                                ),
                              ),
                              const Spacer(flex: 1),
                              InkWell(
                                onTap: () => onTabTapped(2),
                                child: Icon(
                                  index == 2
                                      ? IconlyBold.message
                                      : IconlyLight.message,
                                  color: Colors.white,
                                ),
                              ),

                              const Spacer(flex: 1),
                              InkWell(
                                onTap: () => onTabTapped(3),
                                child: Icon(
                                  index == 3
                                      ? IconlyBold.paper
                                      : IconlyLight.paper,
                                  color: Colors.white,
                                ),
                              ),
                              const Spacer(flex: 1),
                              InkWell(
                                onTap: () => onTabTapped(4),
                                child: Icon(
                                  index == 4
                                      ? IconlyBold.profile
                                      : IconlyLight.profile,
                                  color: Colors.white,
                                ),
                              ),
                              const Spacer(flex: 1),
                            ],
                          ),
                        ),
                        const Spacer(flex: 1),
                        Builder(
                          builder: (context) {
                            return SizedBox(
                              width: 200,
                              child: InkWell(
                                onTap: () {
                                  bool adminCheck = ref.read(
                                    getIsAdminProvider,
                                  );
                                  showPopover(
                                    context: context,
                                    radius: 12,
                                    backgroundColor:
                                        ColorManager.vanillaPrimary,
                                    bodyBuilder: (context) {
                                      return MenuPopOver(
                                        isAdmin: adminCheck,
                                        isChat: false,
                                        isHome: screenWidth < 500
                                            ? true
                                            : false,
                                      );
                                    },
                                    onPop: () => print('Popover was popped!'),
                                    direction: PopoverDirection.bottom,
                                    width: 240,
                                    height: adminCheck ? 400 : 300,
                                    arrowHeight: 15,
                                    arrowWidth: 30,
                                  );
                                },
                                child: SizedBox(
                                  height: 40,
                                  width: 280,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Container(
                                        height: 40,
                                        width: 40,
                                        padding: const EdgeInsets.all(2.0),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: ColorManager.vanillaPrimary,
                                            width: 3.0,
                                          ),
                                        ),
                                        child: const CircleAvatar(
                                          child: Icon(IconlyLight.profile),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                        const SizedBox(height: 40),
                      ],
                    ),
                  ),
                  // Current dashboard content
                  Expanded(child: getCurrentDashboard()),
                ],
              )
            : Container(
                color: ColorManager.vanillaPrimary,
                child: Column(
                  children: [
                    Expanded(child: getCurrentDashboard()),
                    BottomNavigationBar(
                      backgroundColor: const Color(0xff638DF8),
                      type: BottomNavigationBarType.fixed,
                      unselectedItemColor: ColorManager.vanillaSecondry,
                      selectedItemColor: ColorManager.sourcingLight,
                      currentIndex: index,
                      onTap: onTabTapped,
                      items: [
                        BottomNavigationBarItem(
                          icon: Icon(
                            index == 0
                                ? Icons.dashboard
                                : Icons.dashboard_outlined,
                          ),
                          label: 'Dashboard',
                        ),
                        BottomNavigationBarItem(
                          icon: Icon(
                            index == 1 ? IconlyBold.search : IconlyLight.search,
                          ),
                          label: 'Search',
                        ),
                        BottomNavigationBarItem(
                          icon: Icon(
                            index == 2
                                ? IconlyBold.message
                                : IconlyLight.message,
                          ),
                          label: 'Chats',
                        ),
                        BottomNavigationBarItem(
                          icon: Icon(
                            index == 3 ? IconlyBold.paper : IconlyLight.paper,
                          ),
                          label: 'Demands',
                        ),
                        BottomNavigationBarItem(
                          icon: Icon(
                            index == 4
                                ? IconlyBold.profile
                                : IconlyLight.profile,
                          ),
                          label: 'Username',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
