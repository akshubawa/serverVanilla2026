import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class ChatsNewListScreen extends ConsumerStatefulWidget {
  const ChatsNewListScreen({
    super.key,
    required this.userCollection,
  });

  final List<Map<String, dynamic>> userCollection;

  @override
  ConsumerState<ChatsNewListScreen> createState() =>
      _ChatsNewListScreenState();
}

class _ChatsNewListScreenState extends ConsumerState<ChatsNewListScreen> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        bool isSmallScreen = constraints.maxWidth < 600;

        return SizedBox(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      flex: 2,
                      child: Text(
                        'UserName',
                        textAlign: TextAlign.start,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    if (!isSmallScreen) ...[
                      const Expanded(
                        flex: 2,
                        child: Center(
                          child: Text(
                            'UserDataId',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      const Expanded(
                        flex: 2,
                        child: Center(
                          child: Text(
                            'OtherUserName',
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
              ),
              const Divider(),
              if (isSmallScreen)
                _buildChatListSmallScreen()
              else
                _buildChatListLargeScreen(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildChatListLargeScreen() {
    return ListView.builder(
      itemCount: widget.userCollection.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final user = widget.userCollection[index];

        var allTimeStamp = user['chatTimeStamp'] ?? Timestamp.fromMillisecondsSinceEpoch(0);
        DateTime dateTime = allTimeStamp.toDate();

        String formattedDate = getTimestamp(dateTime);
        String formattedTime = getTime(dateTime);

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                flex: 2,
                child: Row(
                  children: [
                    CircleAvatar(
                      child: Text(user["userName"][0]),
                    ),
                    const SizedBox(width: 8),
                    Text(user["userName"]),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: Center(
                  child: Text(
                    user["userDataId"],
                    textAlign: TextAlign.start,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4.0),
                    child: Text(
                      user["latestChat"] ?? "",
                      textAlign: TextAlign.start,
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
        );
      },
    );
  }

  

  Widget _buildChatListSmallScreen() {
    return ListView.builder(
      itemCount: widget.userCollection.length,
      shrinkWrap: true,
      physics: const AlwaysScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final user = widget.userCollection[index];

        var allTimeStamp = user['chatTimeStamp'] ?? Timestamp.fromMillisecondsSinceEpoch(0);
        DateTime dateTime = allTimeStamp.toDate();

        String formattedDate = getTimestamp(dateTime);
        String formattedTime = getTime(dateTime);

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  CircleAvatar(
                    child: Text(user["userName"][0]),
                  ),
                  const SizedBox(width: 8),
                  Text(user["userName"]),
                ],
              ),
              const SizedBox(height: 8),
              Text("UserDataId: ${user["userDataId"]}"),
              Text("OtherUserName: ${user["latestChat"] ?? ""}"),
              Text("Date: $formattedDate"),
              Text("Time: $formattedTime"),
              const Divider(),
            ],
          ),
        );
      },
    );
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
}
