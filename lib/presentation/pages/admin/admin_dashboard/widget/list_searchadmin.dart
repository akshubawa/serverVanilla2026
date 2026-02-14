import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class SearchColListScreen extends ConsumerStatefulWidget {
  const SearchColListScreen({
    super.key,
    required this.searchCollection,
  });
  final List<DocumentSnapshot<Object?>> searchCollection;

  @override
  ConsumerState<SearchColListScreen> createState() =>
      _SearchColListScreenState();
}

class _SearchColListScreenState extends ConsumerState<SearchColListScreen> {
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
                        'Searching User',
                        textAlign: TextAlign.start,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    if (!isSmallScreen) ...[
                      const Expanded(
                        flex: 2,
                        child: Center(
                          child: Text(
                            'Searched Text',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      const Expanded(
                        child: Center(
                          child: Text(
                            'Searched User',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      const Expanded(
                        child: Center(
                          child: Text(
                            'SearchId',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      const Expanded(
                        child: Center(
                          child: Text(
                            'Date',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                      ),
                      const Expanded(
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
                _buildSearchListSmallScreen()
              else
                _buildSearchListLargeScreen(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSearchListLargeScreen() {
    return ListView.builder(
      itemCount: widget.searchCollection.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        DocumentSnapshot<Object?> user = widget.searchCollection[index];
        DateTime dateTime = user["timeStamp"].toDate();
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
                      child: Text(user["searchingUser"][0]),
                    ),
                    const SizedBox(width: 8),
                    Text(user["searchingUser"]),
                  ],
                ),
              ),
              Expanded(
                flex: 2,
                child: Center(
                  child: Text(user["searchedText"]),
                ),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    user["searchedUser"].toString(),
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: Text(
                    // Check if the field exists before accessing
                    user.data() is Map &&
                            (user.data() as Map).containsKey("searchId")
                        ? user["searchId"].toString()
                        : "N/A",
                    style: const TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: Text(formattedDate),
                ),
              ),
              Expanded(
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

  Widget _buildSearchListSmallScreen() {
    return ListView.builder(
      itemCount: widget.searchCollection.length,
      shrinkWrap: true,
      physics: const AlwaysScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final user = widget.searchCollection[index];
        DateTime dateTime = user["timeStamp"].toDate();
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
                    child: Text(user["searchingUser"][0]),
                  ),
                  const SizedBox(width: 8),
                  Text(user["searchingUser"]),
                ],
              ),
              const SizedBox(height: 8),
              Text("Searched Text: ${user["searchedText"]}"),
              Text("Searched User: ${user["searchedUser"]}"),
              Text("SearchId: ${user["searchId"]}"),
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
      return DateFormat.jm().format(timestamp);
    } else if (timestamp.year == now.year &&
        timestamp.month == now.month &&
        timestamp.day == now.day - 1) {
      return 'Yesterday';
    } else {
      return DateFormat('dd/MM/yy').format(timestamp);
    }
  }
}
