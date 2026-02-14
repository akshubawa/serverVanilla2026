import 'package:flutter/material.dart' hide BoxDecoration, BoxShadow;
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/follow_button.dart';

class ProfileSwitchDrawer extends StatelessWidget {
  final List<Map<String, dynamic>> filteredUsers;
  final Function(String) filterUsers;
  final Function(String) userClick;
  final List<bool> profileToggleSelect;
  final Function(int) profileToggleOnPress;
  final double screenHeight;
  final double screenWidth;
  final String selectedUserName;
  final String? currentSelectedUser;

  final String userProfile;
  final String homeUserName;
  final String userTagline;
  final String myUserDataId;
  final String otherUserDataId;
  final bool isFollowed;
  final bool isProfile;
  final bool isBusiness;

  final dynamic myUserData;
  final TextEditingController personaController;
  final TextEditingController knowledgeBaseController;
  final TextEditingController backStoryController;
  final TextEditingController descriptionController;
  final TextEditingController taglineController;

  const ProfileSwitchDrawer({
    super.key,
    required this.filteredUsers,
    required this.filterUsers,
    required this.userClick,
    required this.screenHeight,
    required this.screenWidth,
    required this.selectedUserName,
    required this.currentSelectedUser,
    required this.myUserData,
    required this.personaController,
    required this.knowledgeBaseController,
    required this.backStoryController,
    required this.descriptionController,
    required this.taglineController,
    this.userProfile = "",
    this.homeUserName = "",
    this.userTagline = "",
    this.otherUserDataId = "",
    this.myUserDataId = "",
    this.isFollowed = false,
    this.isBusiness = false,
    this.isProfile = false,
    required this.profileToggleSelect,
    required this.profileToggleOnPress,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        height: screenHeight,
        width: screenWidth < 1000 ? 300 : 500,
        decoration: BoxDecoration(
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(40),
            bottomRight: Radius.circular(40),
          ),
          color: ColorManager.vanillaSecondry,
          boxShadow: [
            BoxShadow(
              offset: const Offset(2, -2),
              blurRadius: 2,
              spreadRadius: 6,
              color: Colors.black.withOpacity(0.1),
              inset: true,
            ),
            BoxShadow(
              offset: const Offset(-2, -2),
              blurRadius: 2,
              spreadRadius: 1,
              color: Colors.black.withOpacity(0.3),
              inset: true,
            ),
            BoxShadow(
              offset: const Offset(2, 2),
              blurRadius: 2,
              spreadRadius: 1,
              color: Colors.black.withOpacity(0.3),
              inset: true,
            ),
            BoxShadow(
              offset: const Offset(2, -2),
              blurRadius: 2,
              spreadRadius: 1,
              color: Colors.black.withOpacity(0.3),
              inset: true,
            ),
          ],
        ),
        child: Column(
          children: [
            if (isProfile) const SizedBox(height: 10),
            ToggleButtons(
              isSelected: profileToggleSelect,
              borderRadius: BorderRadius.circular(20),
              selectedBorderColor: ColorManager.vanillaPrimary,
              selectedColor: Colors.white,
              fillColor: ColorManager.vanillaPrimary,
              color: Colors.black,
              onPressed: (index) async {
                await profileToggleOnPress(index);
              },
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text("About"),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text("Personality"),
                ),
                if (isBusiness)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text("Business"),
                  ),
              ],
            ),
            if (!isProfile) _buildLogo(context),
            _buildSearchBar(),
            _buildUserList(),
          ],
        ),
      ),
    );
  }

  Widget _buildLogo(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Center(
          child: Container(
            // color: Colors.grey[200],
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundImage: NetworkImage(userProfile),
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
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                FollowButton(
                  followingUserId: otherUserDataId,
                  myUserId: myUserDataId,
                  visitingUserId: '',
                  isFollowing: isFollowed,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: TextField(
        style: GoogleFonts.raleway(fontSize: 14, fontWeight: FontWeight.w600),
        onChanged: (value) {
          filterUsers(value);
        },
        decoration: InputDecoration(
          hintText: "Search user",
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          filled: true,
          fillColor: Colors.white.withOpacity(0.8),
        ),
      ),
    );
  }

  Widget _buildUserList() {
    return SizedBox(
      height: screenHeight - 310,
      width: 280,
      child: SingleChildScrollView(
        child: Column(
          children: List.generate(
            filteredUsers.length,
            (index) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: GestureDetector(
                onTap: () async {
                  await _onUserClick(filteredUsers[index].values.first);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4.0),
                  child: HoverContainer(
                    text: filteredUsers[index].values.first,
                    screenWidth: screenWidth,
                    selectedUserName: selectedUserName,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _onUserClick(String userName) async {
    userClick(userName);
  }
}

class HoverContainer extends StatefulWidget {
  final String selectedUserName;
  final String text;
  final double screenWidth;

  const HoverContainer({
    super.key,
    required this.text,
    required this.screenWidth,
    required this.selectedUserName,
  });

  @override
  _HoverContainerState createState() => _HoverContainerState();
}

class _HoverContainerState extends State<HoverContainer> {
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
            color: widget.selectedUserName == widget.text
                ? ColorManager.vanillaPrimary
                : _isHovering
                ? ColorManager.vanillaPrimary
                : Colors.white,
            borderRadius: BorderRadius.circular(10),
            // border: Border.all(width: 0.6, color: Colors.black12),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: 250,
                  child: Text(
                    widget.text,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 2,
                    style: TextStyle(
                      fontSize: 16,
                      color: widget.selectedUserName == widget.text
                          ? Colors.white
                          : Colors.grey,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
