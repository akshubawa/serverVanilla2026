import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';

class SearchStartDrawer extends StatelessWidget {
  final Function(String) onChanged;
  final Function onLogoTap;
  final Function(String) onTap;
  final double screenHeight;
  final double screenWidth;
  final List<Map<String, dynamic>> filteredUsers;
  final List<Map<String, dynamic>> usersDataList;
  int selectedIndex;
  Function(int index) onItemTapped;
  SearchStartDrawer({
    super.key,
    required this.onChanged,
    required this.onTap,
    required this.screenHeight,
    required this.screenWidth,
    required this.filteredUsers,
    required this.usersDataList,
    required this.onLogoTap,
    required this.selectedIndex,
    required this.onItemTapped,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Container(
        height: screenHeight,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          boxShadow: const [
            BoxShadow(
              offset: Offset(2, -2),
              blurRadius: 2,
              spreadRadius: 6,
              color: Colors.black12,
            ),
          ],
        ),
        child: Column(
          children: [
            DrawerHeader(
              child: GestureDetector(
                onTap: () => onLogoTap(),
                child: SvgPicture.asset(
                  "./assets/icon/vanilla_logo.svg",
                  height: 40,
                ),
              ),
            ),

            ToggleButtons(
              isSelected: [
                selectedIndex == 0,
                selectedIndex == 1,
                selectedIndex == 2,
              ],
              borderRadius: BorderRadius.circular(20),
              selectedBorderColor: ColorManager.vanillaPrimary,
              selectedColor: Colors.white,
              fillColor: ColorManager.vanillaPrimary,
              color: Colors.black,
              onPressed: (index) {
                onItemTapped(index);
              },
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text("Search"),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text("Mail"),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text("Chat"),
                ),
              ],
            ),

            // Search Field
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: TextField(
                onChanged: (value) => onChanged(value),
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
            ),

            // List of filtered users
            Expanded(
              child: ListView.builder(
                itemCount: filteredUsers.length.clamp(0, filteredUsers.length),
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(filteredUsers[index].values.first),
                    onTap: () {
                      String selectedUserName =
                          filteredUsers[index].values.first;
                      onTap(selectedUserName);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
