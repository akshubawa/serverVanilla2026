import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/app_bar.dart';
import 'package:servervanilla2026/presentation/pages/admin/usersettings/widgets/admin_input.dart';

class UserProfileDrawer extends StatelessWidget {
  final String selectedUserName;
  final TextEditingController taglineController;
  final TextEditingController knowledgeBaseController;
  final TextEditingController backStoryController;
  final TextEditingController descriptionController;
  final ScrollController _scrollController = ScrollController();
  final dynamic userProfile; // Change to the appropriate type if known

  UserProfileDrawer({
    super.key,
    required this.selectedUserName,
    required this.taglineController,
    required this.knowledgeBaseController,
    required this.backStoryController,
    required this.descriptionController,
    required this.userProfile,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: const BoxDecoration(
          // borderRadius: BorderRadius.only(
          //   topLeft: Radius.circular(40),
          //   bottomLeft: Radius.circular(40),
          // ),
          shape: BoxShape.rectangle,
          color: ColorManager
              .vanillaPrimary, // Adjust color to match ColorManager.vanillaPrimary
        ),
        child: SingleChildScrollView(
          controller: _scrollController,
          child: Column(
            children: [
              AppNavBar(
                showMenu: false,
                onPressEdit: () async {},
                showEdit: false,
                profileName: "",
                totalChatUser: 0,
                totalLikeUser: 0,
                userProfile: userProfile,
                userName: selectedUserName,
              ),
              const SizedBox(height: 4),
              Stack(
                children: [
                  Align(
                    alignment: Alignment.center,
                    child: SizedBox(
                      width: 300,
                      child: Center(
                        child: Text(
                          selectedUserName,
                          style: GoogleFonts.raleway(
                            textStyle: const TextStyle(
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                              fontSize: 16,
                            ),
                          ),
                          softWrap: true,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                width: 400,
                child: Row(
                  children: [
                    Text(
                      "Tagline : ",
                      textAlign: TextAlign.left,
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 100,
                child: AdminInputText(
                  title: "",
                  onPressed: () {},
                  icon: Icons.abc,
                  showIcon: false,
                  titleOff: true,
                  hintText: "No tagline provided",
                  maxLines: 4,
                  height: 100,
                  width: 400,
                  textEditingController: taglineController,
                  heightMain: 100,
                  textWidth: 399,
                  widthMain: 400,
                  readOnly: true,
                ),
              ),
              const SizedBox(height: 10),
              const SizedBox(
                width: 400,
                child: Row(
                  children: [
                    Text(
                      "KnowledgeBase : ",
                      textAlign: TextAlign.left,
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 180,
                child: AdminInputText(
                  title: "",
                  onPressed: () {},
                  icon: Icons.abc,
                  showIcon: false,
                  titleOff: true,
                  hintText: "No knowledgeBase provided",
                  maxLines: 6,
                  height: 160,
                  width: 400,
                  textEditingController: knowledgeBaseController,
                  heightMain: 160,
                  textWidth: 399,
                  widthMain: 400,
                  readOnly: true,
                ),
              ),
              const SizedBox(
                width: 400,
                child: Row(
                  children: [
                    Text(
                      "BackStory : ",
                      textAlign: TextAlign.left,
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 180,
                child: AdminInputText(
                  title: "",
                  onPressed: () {},
                  icon: Icons.abc,
                  showIcon: false,
                  titleOff: true,
                  hintText: "No backStory provided",
                  maxLines: 6,
                  height: 160,
                  width: 400,
                  textEditingController: backStoryController,
                  heightMain: 160,
                  textWidth: 399,
                  widthMain: 400,
                  readOnly: true,
                ),
              ),
              const SizedBox(
                width: 400,
                child: Row(
                  children: [
                    Text(
                      "Description : ",
                      textAlign: TextAlign.left,
                      style: TextStyle(color: Colors.white),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 180,
                child: AdminInputText(
                  title: "",
                  onPressed: () {},
                  icon: Icons.abc,
                  showIcon: false,
                  titleOff: true,
                  hintText: "No description provided",
                  maxLines: 6,
                  height: 160,
                  width: 400,
                  textEditingController: descriptionController,
                  heightMain: 160,
                  textWidth: 399,
                  widthMain: 400,
                  readOnly: true,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
