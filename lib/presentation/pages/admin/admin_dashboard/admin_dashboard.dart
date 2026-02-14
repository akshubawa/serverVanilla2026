import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_dashboard/sub_dashboards/chat_new_dashboard.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_dashboard/sub_dashboards/demands_dashboard.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_dashboard/sub_dashboards/main_dashboard.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_dashboard/sub_dashboards/search_dashboard.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_dashboard/sub_dashboards/user_dashboard.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_dashboard/sub_dashboards/username_dashboard.dart';

class AdminDashboard extends ConsumerStatefulWidget {
  AdminDashboard({super.key, this.selectedIndex = 0});

  int selectedIndex = 0;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends ConsumerState<AdminDashboard> {
  int index = 0;

  @override
  void initState() {
    super.initState();
    if (widget.selectedIndex != 0) {
      index = widget.selectedIndex;
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    // Function to handle changing of index
    void onTabTapped(int newIndex) {
      setState(() {
        index = newIndex;
      });
    }

    Widget getCurrentDashboard() {
      switch (index) {
        case 0:
          return MainDashboard(
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          );
        case 1:
          return SearchDashboard(
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          );
        case 2:
          return ChatsNewDashboard(
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          );
        case 3:
          return DemandsDashboard(
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          );
        case 4:
          return UserNameDashboard(
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          );
        case 5:
          return UsersDashboard(
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          );

        default:
          return MainDashboard(
            screenWidth: screenWidth,
            screenHeight: screenHeight,
          );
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
                                      ? IconlyBold.document
                                      : IconlyLight.document,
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
                              InkWell(
                                onTap: () => onTabTapped(5),
                                child: Icon(
                                  index == 5
                                      ? IconlyBold.paper
                                      : IconlyLight.paper,
                                  color: Colors.white,
                                ),
                              ),
                              const Spacer(flex: 1),
                            ],
                          ),
                        ),
                        const Spacer(flex: 1),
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
                          label: 'Messages',
                        ),
                        BottomNavigationBarItem(
                          icon: Icon(
                            index == 3
                                ? IconlyBold.activity
                                : IconlyLight.activity,
                          ),
                          label: 'Demands',
                        ),
                        BottomNavigationBarItem(
                          icon: Icon(
                            index == 4
                                ? IconlyBold.document
                                : IconlyLight.document,
                          ),
                          label: 'Usernames',
                        ),
                        BottomNavigationBarItem(
                          icon: Icon(
                            index == 5
                                ? IconlyBold.profile
                                : IconlyLight.profile,
                          ),
                          label: 'Users',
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
