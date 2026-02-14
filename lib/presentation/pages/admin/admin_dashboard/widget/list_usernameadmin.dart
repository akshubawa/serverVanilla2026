import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
class UserNameListScreen extends ConsumerStatefulWidget {
  const UserNameListScreen({
    super.key,
    required this.userCollection,
  });

  final List<Map<String, dynamic>> userCollection;

  @override
  ConsumerState<UserNameListScreen> createState() => _UserNameListScreenState();
}

class _UserNameListScreenState extends ConsumerState<UserNameListScreen> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      child: LayoutBuilder(
        builder: (context, constraints) {
          bool isSmallScreen = constraints.maxWidth < 600;

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        'UserName',
                        textAlign: TextAlign.start,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    if (!isSmallScreen) ...[
                      Expanded(
                        flex: 2,
                        child: Center(
                          child: Text(
                            'UserDataId',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Center(
                          child: Text(
                            'UserId',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      Expanded(
                        flex: 1,
                        child: Center(
                          child: Text(
                            'Date',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      Expanded(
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
              ),
              Divider(),
              isSmallScreen ? _buildUserListSmallScreen() : _buildUserListLargeScreen(),
            ],
          );
        },
      ),
    );
  }

  Widget _buildUserListSmallScreen() {
    return ListView.builder(
      itemCount: widget.userCollection.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return _buildUserRow(index, isSmallScreen: true);
      },
    );
  }

  Widget _buildUserListLargeScreen() {
    return ListView.builder(
      itemCount: widget.userCollection.length,
      shrinkWrap: true,
      physics: NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return _buildUserRow(index, isSmallScreen: false);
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
      child: isSmallScreen
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      child: user["userName"] != null &&
                              user["userName"].isNotEmpty
                          ? Text(user["userName"][0].toUpperCase())
                          : const Text("N/A"),
                    ),
                    const SizedBox(width: 8),
                    Text(user["userName"] ?? "N/A"),
                  ],
                ),
                const SizedBox(height: 8),
                Text("UserDataId: ${user["userDataId"]}"),
                Text("UserId: ${user["userId"]}"),
                Text("Date: $formattedDate"),
                Text("Time: $formattedTime"),
                const Divider(),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  flex: 2,
                  child: Row(
                    children: [
                      CircleAvatar(
                        child: user["userName"] != null &&
                                user["userName"].isNotEmpty
                            ? Text(user["userName"][0].toUpperCase())
                            : const Text("N/A"),
                      ),
                      const SizedBox(width: 8),
                      Text(user["userName"] ?? "N/A"),
                    ],
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text(
                      user["userDataId"] ?? "N/A",
                      textAlign: TextAlign.start,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: Text(
                      user["userId"] ?? "N/A",
                      textAlign: TextAlign.start,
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
