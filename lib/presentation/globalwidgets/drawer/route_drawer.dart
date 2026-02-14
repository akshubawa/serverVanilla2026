import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:popover/popover.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:skeleton_text/skeleton_text.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/l10n/l1On.dart';
import 'package:servervanilla2026/presentation/globalwidgets/popover/menu_popover.dart';
import 'package:servervanilla2026/presentation/pages/chat/convo_chat.dart';

class RouteDrawer extends ConsumerStatefulWidget {
  final double screenHeight;
  final double screenWidth;
  final String agentsRoute;
  final List<Map<String, dynamic>> buttonData;
  final List<Map<String, dynamic>> searchDrawer;
  final bool showCities;
  final bool showBlocks;
  final String colonyName;

  const RouteDrawer({
    super.key,
    required this.screenHeight,
    required this.screenWidth,
    required this.agentsRoute,
    required this.buttonData,
    required this.searchDrawer,
    required this.showCities,
    required this.showBlocks,
    this.colonyName = "",
  });

  @override
  ConsumerState<RouteDrawer> createState() => _RouteDrawerState();
}

class _RouteDrawerState extends ConsumerState<RouteDrawer> {
  List<BoxShadow> shadowList = [
    BoxShadow(
      color: Colors.grey[300]!,
      blurRadius: 30,
      offset: const Offset(0, 10),
    ),
  ];

  UserData? myUserData;
  bool isAnonymous = true;
  bool isLoadingPage = false;

  TextEditingController searchController = TextEditingController();
  String searchQuery = "";

  Future<void> getMyUserData() async {
    if (!FirebaseAuth.instance.currentUser!.isAnonymous) {
      String selectedUserDataId = ref.read(getCurrentUserDataIdProvider);

      if (selectedUserDataId.isNotEmpty) {
        myUserData = await ref.read(
          getUserDataUsingDataIdProvider(userDataId: selectedUserDataId).future,
        );
      } else {
        myUserData = await ref.read(
          getUserDataUsingUserIdProvider(
            userId: FirebaseAuth.instance.currentUser!.uid,
          ).future,
        );
      }
      isAnonymous = false;
    }
    isLoadingPage = false;
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getMyUserData();
  }

  @override
  Widget build(BuildContext context) {
    final displayedData = searchQuery.isEmpty
        ? widget.buttonData
        : widget.searchDrawer
              .where(
                (button) =>
                    button['buttonText']?.toLowerCase().contains(
                      searchQuery.toLowerCase(),
                    ) ??
                    false,
              )
              .toList();
    return Drawer(
      child: Container(
        height: widget.screenHeight,
        width: 280,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(40),
            bottomRight: Radius.circular(40),
          ),
          shape: BoxShape.rectangle,
          color: ColorManager.sourcingLight,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.6),
              offset: const Offset(-2, 2),
              blurRadius: 4,
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              color: ColorManager.vanillaPrimary,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: TextField(
                  controller: searchController,
                  onChanged: (value) {
                    setState(() {
                      searchQuery = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: widget.showBlocks
                        ? '${getLocalizedPageName(context, "Search")} in ${getLocalizedPageName(context, widget.colonyName)}..'
                        : widget.showCities
                        ? getLocalizedPageName(context, "Search")
                        : "Search Colonies..",
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              searchController.clear();
                              setState(() {
                                searchQuery = "";
                              });
                            },
                          )
                        : null,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12.0),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: displayedData.map((button) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 0.0),
                      child: Container(
                        color: ColorManager.vanillaPrimary,
                        height: 50,
                        child: InkWell(
                          onTap: () {
                            context.go(button['url']!);
                          },
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const SizedBox(width: 20),
                              const Icon(IconlyLight.home, color: Colors.white),
                              const SizedBox(width: 40),
                              Text(
                                getLocalizedPageName(
                                  context,
                                  button['buttonText'] ?? "",
                                ),
                                style: GoogleFonts.raleway(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 16,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 4),
            // const Spacer(flex: 4),
            if (!isAnonymous)
              myUserData == null
                  ? SizedBox(
                      width: 280,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          SkimmeEffect(
                            shadowList: shadowList,
                            height: 40,
                            weight: 40,
                            isCircular: true,
                          ),
                          SkeletonAnimation(
                            shimmerColor: Colors.grey.withOpacity(0.2),
                            child: ClipRRect(
                              child: Container(
                                height: 12,
                                width: 120,
                                decoration: BoxDecoration(
                                  color: Colors.grey[300],
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: shadowList,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    )
                  : Builder(
                      builder: (context) {
                        return SizedBox(
                          width: 200,
                          child: InkWell(
                            onTap: () {
                              bool adminCheck = ref.read(getIsAdminProvider);
                              showPopover(
                                context: context,
                                radius: 12,
                                backgroundColor: ColorManager.vanillaPrimary,
                                bodyBuilder: (context) {
                                  return MenuPopOver(
                                    isAdmin: adminCheck,
                                    isChat: false,
                                    isHome: widget.screenWidth < 500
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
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
                                    child: CircleAvatar(
                                      backgroundImage: NetworkImage(
                                        myUserData!.userProfilePic,
                                      ),
                                    ),
                                  ),
                                  Text(
                                    myUserData!.userName ?? "",
                                    style: GoogleFonts.raleway(
                                      textStyle: const TextStyle(
                                        fontSize: 16,
                                        color:
                                            ColorManager.vanillaLightTextColor,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  const Icon(IconlyLight.arrowUp2),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
            if (!isAnonymous) const SizedBox(height: 20),
            if (isAnonymous)
              Column(
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: ColorManager.vanillaPrimary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      minimumSize: const Size(170, 40),
                    ),
                    onPressed: () {
                      context.go('/login');
                    },
                    child: Text(
                      getLocalizedPageName(context, "Login"),
                      style: GoogleFonts.raleway(
                        textStyle: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      backgroundColor: const Color(0xffFFF4F4).withOpacity(0.3),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                        side: BorderSide(
                          width: 2.0,
                          color: Colors.grey.withOpacity(0.3),
                        ),
                      ),
                      minimumSize: const Size(170, 40),
                    ),
                    onPressed: () {
                      context.go('/signup');
                    },
                    child: Text(
                      getLocalizedPageName(context, "Sign up"),
                      style: GoogleFonts.raleway(
                        textStyle: TextStyle(
                          color: Colors.black.withOpacity(0.8),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  final String text;
  final double height;
  final double width;
  final Color bgColor;
  final double borderRadius;
  final VoidCallback onPressed;
  final Color textColor;

  const CustomButton({
    super.key,
    required this.text,
    required this.height,
    required this.width,
    required this.bgColor,
    required this.borderRadius,
    required this.onPressed,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        minimumSize: Size(width, height),
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: GoogleFonts.raleway(textStyle: TextStyle(color: textColor)),
      ),
    );
  }
}
