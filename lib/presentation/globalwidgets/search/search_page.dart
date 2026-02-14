import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/presentation/globalwidgets/drawer/profile_drawer.dart';

class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  List<String> userNames = [];

  bool adminCheck = false;
  bool isAnonymous = true;

  @override
  void initState() {
    fetchUsernames();
    super.initState();
  }

  Future<void> fetchUsernames() async {
    print("in search ");
    userNames = await ref.read(fetchUsernamesProvider.future);
    adminCheck = ref.read(getIsAdminProvider);
    isAnonymous = FirebaseAuth.instance.currentUser!.isAnonymous;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    // final allUsers = ref.watch(streamAllUsersProvider);

    return Scaffold(
      endDrawer: ProfileDrawer(
        updateProfile: () {},
        onLogOut: () {
          setState(() {});
        },
        isAdmin: adminCheck,
        isChat: false,
        isHome: true,
        isAnonymous: isAnonymous,
      ),
      // backgroundColor: ColorManager.white,
      body: SizedBox(
        width: screenWidth,
        height: screenHeight,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment
                  .spaceBetween, // Add spacing between elements
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Left side: Empty container to balance the layout
                Container(
                  width: 70,
                ), // Same width as the logo to keep it balanced
                // Center: Logo
                Center(
                  child: GestureDetector(
                    onTap: () {
                      context.go("/");
                    },
                    child: SvgPicture.asset(
                      "./assets/icon/vanilla_logo.svg",
                      height: 70,
                    ),
                  ),
                ),

                // Right side: Menu Icon
                Builder(
                  builder: (context) {
                    return InkWell(
                      onTap: () {
                        Scaffold.of(
                          context,
                        ).openEndDrawer(); // Open the end drawer
                      },
                      child: const Padding(
                        padding: EdgeInsets.only(top: 20.0, right: 5),
                        child: Icon(Icons.menu_sharp),
                      ),
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 60),
            SizedBox(
              width: 600,
              child: Autocomplete<String>(
                // displayStringForOption: (option) => option.name,
                initialValue: const TextEditingValue(text: ""),
                optionsBuilder: (TextEditingValue textEditingValue) async {
                  if (textEditingValue.text == '') {
                    return userNames
                        .where(
                          (username) => username.toLowerCase().contains(
                            textEditingValue.text.toLowerCase(),
                          ),
                        )
                        .toList();
                  }

                  return userNames
                      .where(
                        (question) => question.toLowerCase().contains(
                          textEditingValue.text.toLowerCase(),
                        ),
                      )
                      .toList();
                },
                optionsViewBuilder: (context, onSelected, options) {
                  const maxHeight = 300.0; // Maximum height for the container
                  final containerHeight = options.length * 56.0;
                  return Align(
                    alignment: Alignment.topLeft,
                    child: Material(
                      color: ColorManager.vanillaPrimary,
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                      ),
                      child: SizedBox(
                        height: containerHeight > maxHeight
                            ? maxHeight
                            : containerHeight,
                        width: 600,
                        child: ListView.builder(
                          itemCount: options.length,
                          padding: EdgeInsets.zero,
                          shrinkWrap: false,
                          itemBuilder: (context, index) {
                            final item = options.elementAt(index);
                            return InkWell(
                              onTap: () {
                                onSelected(item);
                              },
                              child: Padding(
                                padding: const EdgeInsets.all(16),
                                child: Text(
                                  item,
                                  style: const TextStyle(
                                    color: ColorManager.white,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  );
                },
                fieldViewBuilder:
                    (
                      context,
                      textEditingController,
                      focusNode,
                      onFieldSubmitted,
                    ) {
                      return TextField(
                        controller: textEditingController,
                        focusNode: focusNode,
                        onEditingComplete: onFieldSubmitted,
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.search),
                          suffixIcon: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: ElevatedButton(
                              onPressed: () async {
                                if (textEditingController.text.isEmpty) {
                                  CustomToast.failureToast(
                                    context,
                                    "Search Empty",
                                    "No search",
                                  );
                                } else {}
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: ColorManager.vanillaPrimary,
                              ),
                              child: const Text(
                                "Search",
                                style: TextStyle(color: ColorManager.white),
                              ),
                            ),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          hintText: "Search for users",
                          hintStyle: const TextStyle(color: Colors.grey),
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 10.0,
                            horizontal: 20.0,
                          ),
                          border: const OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(15.0),
                            ),
                          ),
                          enabledBorder: const OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.white,
                              width: 1.0,
                            ),
                            borderRadius: BorderRadius.all(
                              Radius.circular(15.0),
                            ),
                          ),
                          focusedBorder: const OutlineInputBorder(
                            borderSide: BorderSide(
                              color: Colors.white,
                              width: 2.0,
                            ),
                            borderRadius: BorderRadius.all(
                              Radius.circular(15.0),
                            ),
                          ),
                        ),
                      );
                    },
                onSelected: (username) {
                  context.push("/@$username");
                },
              ),
            ),
            //   },
            //   error: (error, stackTrace) => Text('Error: $error $stackTrace'),
            //   loading: () => const Center(child: CircularProgressIndicator()),
            // ),
          ],
        ),
      ),
    );
  }
}
