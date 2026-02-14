import 'package:flutter/material.dart'  hide BoxDecoration, BoxShadow;
import 'package:cloud_firestore/cloud_firestore.dart'; // For Timestamp handling
import 'package:flutter_inset_shadow/flutter_inset_shadow.dart';
import 'package:intl/intl.dart'; // For date formatting

class SearchEndDrawer extends StatelessWidget {
  final double screenHeight;
  final double screenWidth;
  final List<Map<String, dynamic>> searchingUsers;
  final String selectedSearchingUserName;
  final Function(String) onUserSelected;
  final Color sourcingLight;
  final Color vanillaPrimary;

  const SearchEndDrawer({
    super.key,
    required this.screenHeight,
    required this.screenWidth,
    required this.searchingUsers,
    required this.selectedSearchingUserName,
    required this.onUserSelected,
    required this.sourcingLight,
    required this.vanillaPrimary,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SingleChildScrollView(
        child: SizedBox(
          // width: screenWidth * 0.25,
          height: screenHeight,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                bottomLeft: Radius.circular(20),
              ),
              shape: BoxShape.rectangle,
              color: sourcingLight, // Custom color from the passed value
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
                const SizedBox(height: 10),
                Text(
                  "Searched You",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: vanillaPrimary, // Custom color for text
                  ),
                ),
                if (searchingUsers.isEmpty)
                  _buildNoResults(screenHeight)
                else
                  _buildResultsList(searchingUsers, screenHeight, screenWidth),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNoResults(double screenHeight) {
    return SizedBox(
      height: screenHeight - 50, // Adjust as needed
      child: Center(
        child: Text(
          'No results found',
          style: TextStyle(
            fontSize: 16,
            color: vanillaPrimary, // Custom text color
          ),
        ),
      ),
    );
  }

  Widget _buildResultsList(
      List<Map<String, dynamic>> results, double screenHeight, double screenWidth) {
    final uniqueResults = removeDuplicatesAndSort(results);
    return SizedBox(
      height: screenHeight - 40,
      width: 250, // Or any suitable width

      child: ListView.builder(
        itemCount: uniqueResults.length,
        itemBuilder: (context, index) {
          final item = uniqueResults[index];

          return GestureDetector(
            onTap: () {
              onUserSelected(item['searchingUser']); // Trigger callback to notify selection
            },
            child: Card(
              color: selectedSearchingUserName == item['searchingUser']
                  ? Colors.blue[100]
                  : Colors.white,
              margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
              child: ListTile(
                title: Text(item['searchingUser'] ?? "No user"),
                trailing: Text(
                  '${DateFormat('dd/MM/yy').format((item['timeStamp'] as Timestamp).toDate().toLocal())} \n ${DateFormat('HH:mm:ss').format((item['timeStamp'] as Timestamp).toDate().toLocal())}',
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  List<Map<String, dynamic>> removeDuplicatesAndSort(
      List<Map<String, dynamic>> data) {
    final Map<String, Map<String, dynamic>> uniqueMap = {};

    for (var entry in data) {
      String searchedUser = entry['searchingUser'] as String;

      if (!uniqueMap.containsKey(searchedUser) ||
          (entry['timeStamp'] as Timestamp)
                  .compareTo(uniqueMap[searchedUser]!['timeStamp']) >
              0) {
        uniqueMap[searchedUser] = entry;
      }
    }

    List<Map<String, dynamic>> uniqueValues = uniqueMap.values.toList();

    uniqueValues.sort(
        (a, b) => (b['timeStamp'] as Timestamp).compareTo(a['timeStamp']));

    return uniqueValues;
  }
}
