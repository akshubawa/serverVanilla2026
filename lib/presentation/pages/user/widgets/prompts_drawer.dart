import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';
import 'package:servervanilla2026/domain/models/chats/chat_models/session.dart';
import 'package:servervanilla2026/domain/models/chats/search/search_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/admin/admin_provider/firebase_admin.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/follow_button.dart';
import 'package:servervanilla2026/presentation/pages/chat/widgets/new_session_dialog.dart';
import 'package:servervanilla2026/presentation/pages/main/auth_pages/widget/anonymous_dialog.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class PromptsDrawer extends ConsumerStatefulWidget {
  final double screenWidth;
  final double screenHeight;
  final bool isAnonymous;
  final UserData? myUserData;
  final UserData? otherUserData;
  final String otherUserDataId;
  final String otherUserName;
  final List<String> homePrompts;
  final List<Map<String, dynamic>> promptsData;
  final String userProfile;
  final String homeUserName;
  final String userTagline;
  final String myUserDataId;
  final bool isFollowed;

  const PromptsDrawer({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
    required this.isAnonymous,
    required this.otherUserDataId,
    required this.promptsData,
    required this.otherUserName,
    this.myUserData,
    this.otherUserData,
    this.userProfile = "",
    this.homeUserName = "",
    this.userTagline = "",
    this.myUserDataId = "",
    this.isFollowed = false,
    required this.homePrompts,
  });

  @override
  ConsumerState<PromptsDrawer> createState() => _PromptsDrawerState();
}

class _PromptsDrawerState extends ConsumerState<PromptsDrawer> {
  List<String> filteredPrompts = [];
  final TextEditingController leftSectionContoller = TextEditingController();
  @override
  void initState() {
    filteredPrompts = widget.homePrompts;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Drawer(
        child: Container(
          height: widget.screenHeight,
          width: 400,
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              topRight: Radius.circular(40),
              bottomRight: Radius.circular(40),
            ),
            color: ColorManager.sourcingLight,
          ),
          child: Column(
            children: [
              // Logo Section
              Center(
                child: Container(
                  // color: Colors.grey[200],
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 16,
                  ),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 30,
                        backgroundImage: NetworkImage(widget.userProfile),
                      ),
                      const SizedBox(height: 16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            textAlign: TextAlign.center,
                            widget.homeUserName,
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
                            textAlign: TextAlign.center,
                            widget.userTagline,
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
                      FollowButton(
                        followingUserId: widget.otherUserDataId,
                        myUserId: widget.myUserDataId,
                        visitingUserId: '',
                        isFollowing: widget.isFollowed,
                      ),
                    ],
                  ),
                ),
              ),
              // Search Input Section
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8,
                ),
                child: TextField(
                  controller: leftSectionContoller,
                  style: GoogleFonts.raleway(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                  onChanged: (value) {
                    // Handle search logic
                    filterPrompts(value);
                  },
                  decoration: InputDecoration(
                    hintText: "What's on your mind?",
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: IconButton(
                      icon: Icon(
                        Icons.send,
                        color: ColorManager.vanillaPrimary.withOpacity(0.6),
                      ),
                      onPressed: () {
                        if (leftSectionContoller.text.isEmpty) {
                          CustomToast.failureToast(
                            context,
                            "No prompt",
                            "Type prompt in order to procced",
                          );
                        } else {
                          if (widget.isAnonymous) {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AnonymousDialog(
                                  isAnonymous: widget.isAnonymous,
                                  prompt: leftSectionContoller.text,
                                  otherUserDataId: widget.otherUserDataId,
                                  isHomeChat: false,
                                );
                              },
                            );
                          } else {
                            startChat(prompts: leftSectionContoller.text);
                          }
                        }
                      },
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    filled: true,
                    fillColor: Colors.white.withOpacity(0.8),
                  ),
                ),
              ),
              // Filtered Prompts Section
              SizedBox(
                height: widget.screenHeight - 350,
                width: widget.screenWidth < 1000 ? 290 : 462,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: List.generate(
                    (filteredPrompts.length).clamp(0, 5),
                    (index) => Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: GestureDetector(
                        onTap: () {
                          if (widget.isAnonymous) {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AnonymousDialog(
                                  isAnonymous: widget.isAnonymous,
                                  prompt: filteredPrompts[index],
                                  otherUserDataId: widget.otherUserDataId,
                                  isHomeChat: false,
                                );
                              },
                            );
                          } else {
                            startChat(prompts: filteredPrompts[index]);
                          }
                        },
                        child: HoverContainer2(
                          text: filteredPrompts[index],
                          screenWidth: widget.screenWidth,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 40,
                width: 280,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: ColorManager.vanillaPrimary,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    // minimumSize: Size(width, height),
                  ),
                  onPressed: () async {
                    List<String> userNames = await ref.read(
                      fetchUsernamesProvider.future,
                    );
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return NewSessionDialog(users: userNames);
                      },
                    );
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Text(
                        "New Session",
                        style: GoogleFonts.raleway(
                          textStyle: const TextStyle(color: Colors.white),
                        ),
                      ),
                      const Icon(IconlyLight.plus, color: Colors.white),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Dummy functions for the purpose of this example
  void filterPrompts(String query) {
    List<String> results = [];
    if (query.isEmpty) {
      // If the search query is empty, show all prompts
      results = widget.homePrompts;
    } else {
      // Filter the list based on the query
      results = widget.homePrompts
          .where((prompt) => prompt.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }

    // Update the state with the filtered prompts
    setState(() {
      filteredPrompts = results;
    });
  }

  void startChat({required String prompts}) async {
    try {
      List<String> responses = getResponsesForPrompt(
        widget.promptsData,
        prompts,
      );
      try {
        await ref.read(
          addSearchProvider(
            search: SearchModel(
              searchId: "",
              searchedText: prompts,
              userDataId: widget.otherUserData!.userDataId,
              timeStamp: Timestamp.now(),
              searchingUser: widget.myUserData!.userName,
              searchedUser: widget.otherUserData!.userName,
              searchingUserDataId: widget.myUserData!.userDataId,
            ),
          ).future,
        );
      } catch (e) {
        CustomToast.failureToast(context, "Error chats", e.toString());
        print("Error to chats ${e.toString()}");
      }

      await NewFirebaseChats.addChatPage(
        myUserDataId: widget.myUserData!.userDataId,
        otherUserDataId: widget.otherUserData!.userDataId,
        otherUserName: widget.otherUserData!.userName,
        myUserName: widget.myUserData!.userName,
      );

      await NewFirebaseChats.addChatPage(
        myUserDataId: widget.otherUserData!.userDataId,
        otherUserDataId: widget.myUserData!.userDataId,
        otherUserName: widget.myUserData!.userName,
        myUserName: widget.otherUserData!.userName,
      );

      context.go(
        "/chat",
        extra: Session(
          isPost: false,
          otherUserDataId: widget.otherUserData!.userDataId,
          myUserDataId: widget.myUserData!.userDataId,
          promptOrPost: prompts,
          trigger: true,
          isHomeChat: false,
          backText: '',
          responses: responses,
        ),
      );
    } catch (e) {
      CustomToast.failureToast(context, "Error chats", e.toString());
      print("Error to chats ${e.toString()}");
    }
  }

  List<String> getResponsesForPrompt(
    List<Map<String, dynamic>> prompts,
    String targetPrompt,
  ) {
    for (var prompt in prompts) {
      if (prompt['prompt'] == targetPrompt &&
          prompt.containsKey('responses') &&
          prompt['responses'] is List) {
        return List<String>.from(prompt['responses']);
      }
    }
    return [];
  }
}

class HoverContainer2 extends StatefulWidget {
  final String text;
  final double screenWidth;

  const HoverContainer2({
    super.key,
    required this.text,
    required this.screenWidth,
  });

  @override
  _HoverContainerState createState() => _HoverContainerState();
}

class _HoverContainerState extends State<HoverContainer2> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: _isHovering ? Colors.grey[100] : Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 200,
                  child: Text(
                    widget.text,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
                Icon(
                  Icons.send,
                  color: ColorManager.vanillaPrimary.withOpacity(0.6),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
