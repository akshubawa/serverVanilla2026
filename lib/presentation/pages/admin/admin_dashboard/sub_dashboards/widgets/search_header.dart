import 'package:flutter/material.dart';

class SearchHeader extends StatelessWidget {
  final Function filterUsers; // Function to filter users
  final List<Map<String, dynamic>> userCollection;

  const SearchHeader({
    super.key,
    required this.filterUsers, // Accepts a function that takes a single String parameter
    required this.userCollection,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isSmallScreen = constraints.maxWidth < 600; // Check for small screen

        return Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                child: Text(
                  "Recent Users",
                  style: TextStyle(
                    fontSize: isSmallScreen ? 24 : 32, // Responsive font size
                  ),
                ),
              ),
              SizedBox(
                width: isSmallScreen ? double.infinity : 400, // Full width for small screens
                child: Padding(
                  padding:  EdgeInsets.symmetric(
                      horizontal: isSmallScreen ? 0 : 32.0, vertical: 16.0),
                  child: TextField(
                    textAlign: TextAlign.right,
                    decoration: InputDecoration(
                      hintText: 'Search users...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16.0),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: const Icon(Icons.search),
                      fillColor: const Color(0xffD3E8FE),
                      filled: true,
                    ),
                    onChanged: (query) {
                      // Call filterUsers with only the query
                      filterUsers(query); // This now matches the expected signature
                    },
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
