import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';

class NewSessionDialog extends StatefulWidget {
  final List<String> users;

  const NewSessionDialog({super.key, required this.users});

  @override
  _NewSessionDialogState createState() => _NewSessionDialogState();
}

class _NewSessionDialogState extends State<NewSessionDialog> {
  late List<String> displayedUsers;

  @override
  void initState() {
    super.initState();
    displayedUsers = widget.users;
  }

  void _filterUsers(String query) {
    setState(() {
      if (query.isEmpty) {
        displayedUsers = widget.users;
      } else {
        displayedUsers = widget.users
            .where((user) => user.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Container(
        padding: const EdgeInsets.all(16),
        height: 300,
        width: 400,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Search Bar
            TextField(
              decoration: InputDecoration(
                hintText: "Search users...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: _filterUsers,
            ),
            const SizedBox(height: 16),
            // List of Users
            Expanded(
              child: displayedUsers.isEmpty
                  ? const Center(
                      child: Text(
                        "No users found",
                        style: TextStyle(color: Colors.grey),
                      ),
                    )
                  : ListView.builder(
                      shrinkWrap: true,
                      itemCount: displayedUsers.length,
                      itemBuilder: (context, index) {
                        return ListTile(
                          leading: const CircleAvatar(
                            child: Icon(Icons.person),
                          ),
                          title: Text(displayedUsers[index]),
                          onTap: () {
                            // Navigator.of(context).pop();
                            context.go("/@${displayedUsers[index]}");
                            // Handle user selection
                          },
                        );
                      },
                    ),
            ),
            const SizedBox(height: 16),
            // Close Button
            Align(
              alignment: Alignment.center,
              child: TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text(
                  "Close",
                  style: TextStyle(color: ColorManager.vanillaPrimary),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
