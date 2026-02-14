import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class UserColListScreen extends ConsumerStatefulWidget {
  const UserColListScreen({
    super.key,
    required this.userCollection,
  });

  final List<Map<String, dynamic>> userCollection;

  @override
  ConsumerState<UserColListScreen> createState() => _UserColListScreenState();
}

class _UserColListScreenState extends ConsumerState<UserColListScreen> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: LayoutBuilder(
              builder: (context, constraints) {
                bool isSmallScreen = constraints.maxWidth < 600;

                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Expanded(
                          flex: 2,
                          child: Text(
                            'Email',
                            textAlign: TextAlign.start,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        if (!isSmallScreen) ...[
                          const Expanded(
                            flex: 2,
                            child: Center(
                              child: Text(
                                'UserId',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          const Expanded(
                            flex: 1,
                            child: Center(
                              child: Text(
                                'Phone Number',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          const Expanded(
                            flex: 1,
                            child: Center(
                              child: Text(
                                'Date',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                          const Expanded(
                            flex: 1,
                            child: Center(
                              child: Text(
                                'Time',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                    const Divider(),
                    if (isSmallScreen)
                      _buildUserListSmallScreen()
                    else
                      _buildUserListLargeScreen(),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserListLargeScreen() {
    return ListView.builder(
      itemCount: widget.userCollection.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return _buildUserRow(index);
      },
    );
  }

  Widget _buildUserListSmallScreen() {
    return ListView.builder(
      itemCount: widget.userCollection.length,
      shrinkWrap: true,
      physics: const AlwaysScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return _buildUserRow(index, isSmallScreen: true);
      },
    );
  }

  Widget _buildUserRow(int index, {bool isSmallScreen = false}) {
    final user = widget.userCollection[index];
    DateTime dateTime = user["timeStamp"].toDate();
    String formattedDate = getTimestamp(dateTime);
    String formattedTime = getTime(dateTime);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isSmallScreen) ...[
            Row(
              children: [
                CircleAvatar(
                  child: Text(user["email"][0]),
                ),
                const SizedBox(width: 8),
                Text(user["email"]),
              ],
            ),
            const SizedBox(height: 8),
            Text("UserId: ${user["userId"]}"),
            Text("Phone: ${user["phoneNumber"]}"),
            Text("Date: $formattedDate"),
            Text("Time: $formattedTime"),
            const Divider(),
          ] else ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 2,
                  child: Row(
                    children: [
                      CircleAvatar(
                        child: Text(user["email"][0]),
                      ),
                      const SizedBox(width: 8),
                      Text(user["email"]),
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text(
                      user["userId"],
                      textAlign: TextAlign.start,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Text(
                      user["phoneNumber"].toString(),
                      style: const TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Text(formattedDate),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Center(
                    child: Text(formattedTime),
                  ),
                ),
              ],
            ),
            const Divider(),
          ],
        ],
      ),
    );
  }
}

String getTime(DateTime time) {
  return DateFormat.jm().format(time);
}

String getTimestamp(DateTime timestamp) {
  final now = DateTime.now();
  if (timestamp.year == now.year &&
      timestamp.month == now.month &&
      timestamp.day == now.day) {
    return 'Today';
  } else if (timestamp.year == now.year &&
      timestamp.month == now.month &&
      timestamp.day == now.day - 1) {
    return 'Yesterday';
  } else {
    return DateFormat('dd/MM/yy').format(timestamp);
  }
}
