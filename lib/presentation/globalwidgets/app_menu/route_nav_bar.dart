import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/presentation/globalwidgets/app_menu/route_menu.dart';
import 'package:servervanilla2026/main.dart'; // Assuming this file has localeProvider and necessary logic

class RouteNavBar extends ConsumerStatefulWidget
    implements PreferredSizeWidget {
  const RouteNavBar({
    super.key,
    required this.screenWidth,
    required this.onTapMenu,
    required this.menuItems,
    required this.onLanguageMenu,
    required this.selectedSection,
  });

  final double screenWidth;
  final String selectedSection;
  final Function(String selectedMenu) onTapMenu;
  final Function(String selectedLanguage) onLanguageMenu;
  final List<Map<String, dynamic>> menuItems;

  @override
  Size get preferredSize {
    double appBarHeight = 80; // Default for larger screens
    if (screenWidth < 800) {
      appBarHeight = 60; // Smaller for tablets
    } else if (screenWidth < 560) {
      appBarHeight = 50; // Smallest for mobile
    }
    return Size.fromHeight(appBarHeight);
  }

  @override
  ConsumerState<RouteNavBar> createState() => _RouteNavBarState();
}

class _RouteNavBarState extends ConsumerState<RouteNavBar> {
  String selectedSide = "Demand Side";
  @override
  Widget build(BuildContext context) {
    double logoHeight = 60;
    double logoWeight = 160;
    double iconPadding = 22;

    if (widget.screenWidth < 800) {
      logoHeight = 50;
      logoWeight = 60;
      iconPadding = 16;
    } else if (widget.screenWidth < 560) {
      logoHeight = 40;
      logoWeight = 50;
      iconPadding = 12;
    }

    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      actions: [
        SizedBox(
          width: widget.screenWidth,
          height: widget.preferredSize.height,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Logo Section
              Center(
                child: GestureDetector(
                  onTap: () {
                    context.go("/");
                  },
                  child: Padding(
                    padding: EdgeInsets.only(top: 28.0, left: iconPadding),
                    child: SizedBox(
                      width: logoWeight,
                      child: SvgPicture.asset(
                        "./assets/icon/vanilla_logo.svg",
                        height: logoHeight,
                      ),
                    ),
                  ),
                ),
              ),
              // Menu Section
              Align(
                alignment: Alignment.center,
                child: RouteMenu(
                  selectedSection: widget.selectedSection,
                  screenWidth: widget.screenWidth,
                  onTapMenu: (selectedMenu) {
                    widget.onTapMenu(selectedMenu);
                  },
                  menuItems: widget.menuItems,
                ),
              ),

              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 20.0, top: 24),
                    child: PopupMenuButton<String>(
                      onSelected: (String newValue) {
                        print("Selected Side: $newValue");
                        if (newValue == "Supply Side") {
                          context.go("/supply");
                        } else if (newValue == "Demand Side") {
                          context.go("/demand");
                        } else if (newValue == "Network Side") {
                          context.go("/network");
                        }
                        setState(() {
                          selectedSide = newValue;
                        });
                      },
                      itemBuilder: (BuildContext context) => [
                        PopupMenuItem(
                          value: "Demand Side",
                          child: Text("Demand Side"),
                        ),
                        PopupMenuItem(
                          value: "Supply Side",
                          child: Text("Supply Side"),
                        ),
                        PopupMenuItem(
                          value: "Network Side",
                          child: Text("Network Side"),
                        ),
                      ],
                      child: Row(
                        children: [
                          const Text(
                            "Side",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Icon(
                            Icons.arrow_drop_down,
                            color: Colors.black,
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Language Switcher Popover
                  Padding(
                    padding: const EdgeInsets.only(top: 24.0, right: 0),
                    child: Consumer(
                      builder: (context, ref, child) {
                        // Get the current locale
                        Locale currentLocale = ref.watch(localeProvider);

                        // Determine the language code to show
                        String languageLabel =
                            currentLocale.languageCode == 'en' ? 'En' : 'हिं';

                        return Text(
                          languageLabel,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        );
                      },
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 22.0, right: 0),
                    child: PopupMenuButton<Locale>(
                      icon: const Icon(Icons.language),
                      onSelected: (Locale selectedLocale) {
                        ref.read(localeProvider.notifier).state =
                            selectedLocale;

                        ref.read(saveLanguageProvider(selectedLocale));

                        ref.read(
                          saveLanguageCodeProvider(selectedLocale.languageCode),
                        );

                        widget.onLanguageMenu(selectedLocale.languageCode);

                        print(
                          "This is current language ${selectedLocale.languageCode}",
                        );
                      },
                      itemBuilder: (BuildContext context) {
                        return [
                          const PopupMenuItem<Locale>(
                            value: Locale('en'),
                            child: Text('English'),
                          ),
                          const PopupMenuItem<Locale>(
                            value: Locale('hi'),
                            child: Text('हिंदी'),
                          ),
                        ];
                      },
                    ),
                  ),

                  // Menu Icon
                  Padding(
                    padding: const EdgeInsets.only(top: 22.0, right: 4),
                    child: IconButton(
                      icon: const Icon(Icons.menu),
                      onPressed: () {
                        Scaffold.of(context).openEndDrawer();
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
