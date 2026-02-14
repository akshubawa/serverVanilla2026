import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

class DemandsListScreen extends ConsumerStatefulWidget {
  const DemandsListScreen({
    super.key,
    required this.demandscollection,
  });

  final List<Map<String, dynamic>> demandscollection;

  @override
  ConsumerState<DemandsListScreen> createState() => _DemandsListScreenState();
}

class _DemandsListScreenState extends ConsumerState<DemandsListScreen> {
  @override
  Widget build(BuildContext context) {
    List<Map<String, dynamic>> sortedDemandsCollection =
        List.from(widget.demandscollection);

    sortedDemandsCollection.sort((a, b) {
      DateTime dateA = (a["users"] as List<dynamic>?)
              ?.expand((user) => (user["demands"] as List<dynamic>? ?? []))
              .map((demand) => demand["timeStamp"] as DateTime?)
              .whereType<DateTime>()
              .fold<DateTime?>(
                  null,
                  (latest, time) =>
                      latest == null || time.isAfter(latest) ? time : latest) ??
          DateTime(1970);

      DateTime dateB = (b["users"] as List<dynamic>?)
              ?.expand((user) => (user["demands"] as List<dynamic>? ?? []))
              .map((demand) => demand["timeStamp"] as DateTime?)
              .whereType<DateTime>()
              .fold<DateTime?>(
                  null,
                  (latest, time) =>
                      latest == null || time.isAfter(latest) ? time : latest) ??
          DateTime(1970);

      return dateB.compareTo(dateA); // Descending order
    });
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
                        'Requested User',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    if (!isSmallScreen) ...[
                      const Expanded(
                        flex: 1,
                        child: Text(
                          'Requesting User',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                      const Expanded(
                        flex: 1,
                        child: Center(
                          child: Text(
                            'SLA',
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
                _buildSmallScreenList()
              else
                _buildLargeScreenList(),
            ],
          ),
        );
      },
    );
  }

  Widget _buildLargeScreenList() {
    List<Map<String, dynamic>> sortedDemandsCollection =
        List.from(widget.demandscollection);

    sortedDemandsCollection.sort((a, b) {
      DateTime dateA = _getLatestTimestamp(a);
      DateTime dateB = _getLatestTimestamp(b);
      return dateB.compareTo(dateA); 
    });
    return ListView.builder(
      itemCount: widget.demandscollection.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final requestingUser = widget.demandscollection[index];
        String requestingUserName = requestingUser["userName"] ?? 'Unknown';
        String requestingUserDataId = requestingUser["userDataId"] ?? 'Unknown';
        List<Map<String, dynamic>> users =
            (requestingUser["users"] as List<dynamic>?)
                    ?.cast<Map<String, dynamic>>() ??
                [];

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
          child: Column(
            children: users.map((user) {
              String requestedUserName = user["userName"] ?? 'Unknown';
              String requestedUserDataId = user["userDataId"] ?? 'Unknown';
              List<Map<String, dynamic>> demands =
                  (user["demands"] as List<dynamic>?)
                          ?.cast<Map<String, dynamic>>() ??
                      [];

              return Column(
                children: demands.map((demand) {
                  String sla = demand["sla"] ?? 'Not available';
                  // DateTime dateTime = demand["timeStamp"].toDate() ;

                  DateTime dateTime = demand["timeStamp"] ?? DateTime.now();
                  String formattedDate = getTimestamp(dateTime);
                  String formattedTime = getTime(dateTime);

                  // Format date and time safely
                  // String formattedDate = dateTime != null
                  //     ? getTimestamp(dateTime)
                  //     : 'Unknown date';
                  // String formattedTime =
                  //     dateTime != null ? getTime(dateTime) : 'Unknown time';

                  List<Map<String, dynamic>> items =
                      (demand["items"] as List<dynamic>?)
                              ?.cast<Map<String, dynamic>>() ??
                          [];

                  return Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: 4.0, horizontal: 8.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              flex: 2,
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    child: Text(requestingUserName[0]),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(requestingUserName),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Row(
                                children: [
                                  CircleAvatar(
                                    child: Text(requestedUserName[0]),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(requestedUserName),
                                ],
                              ),
                            ),
                            Expanded(
                              flex: 1,
                              child: Center(
                                child: Text(
                                  sla,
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
                                child: Text(
                                  formattedDate,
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
                                child: Text(
                                  formattedTime,
                                  style: const TextStyle(
                                    color: Colors.green,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        if (items.isNotEmpty)
                          ExpansionTile(
                            title: const Text('View Demands'),
                            children: items.map((item) {
                              String demandText =
                                  item["demand"] ?? 'Unknown demand';
                              return Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16.0, vertical: 4.0),
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    '- $demandText',
                                    style: TextStyle(color: Colors.grey[700]),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        const Divider(),
                      ],
                    ),
                  );
                }).toList(),
              );
            }).toList(),
          ),
        );
      },
    );
  }

  Widget _buildSmallScreenList() {
    return ListView.builder(
      itemCount: widget.demandscollection.length,
      shrinkWrap: true,
      physics: const AlwaysScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        final requestingUser = widget.demandscollection[index];
        String requestingUserName = requestingUser["userName"] ?? 'Unknown';
        String requestingUserDataId = requestingUser["userDataId"] ?? 'Unknown';
        List<Map<String, dynamic>> users =
            (requestingUser["users"] as List<dynamic>?)
                    ?.cast<Map<String, dynamic>>() ??
                [];

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: users.map((user) {
            String requestedUserName = user["userName"] ?? 'Unknown';
            String requestedUserDataId = user["userDataId"] ?? 'Unknown';
            List<Map<String, dynamic>> demands =
                (user["demands"] as List<dynamic>?)
                        ?.cast<Map<String, dynamic>>() ??
                    [];

            return Column(
              children: demands.map((demand) {
                String sla = demand["sla"] ?? 'Not available';
                DateTime dateTime = demand["timeStamp"] ?? DateTime.now();
                String formattedDate = getTimestamp(dateTime);
                String formattedTime = getTime(dateTime);

                List<Map<String, dynamic>> items =
                    (demand["items"] as List<dynamic>?)
                            ?.cast<Map<String, dynamic>>() ??
                        [];

                return Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 4.0, horizontal: 8.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            child: Text(requestingUserName[0]),
                          ),
                          const SizedBox(width: 8),
                          Text(requestingUserName),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text("Requested User: $requestedUserName"),
                      Text("SLA: $sla"),
                      Text("Date: $formattedDate"),
                      Text("Time: $formattedTime"),
                      if (items.isNotEmpty)
                        ExpansionTile(
                          title: const Text('View Demands'),
                          children: items.map((item) {
                            String demandText =
                                item["demand"] ?? 'Unknown demand';
                            return Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0, vertical: 4.0),
                              child: Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  '- $demandText',
                                  style: TextStyle(color: Colors.grey[700]),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      const Divider(),
                    ],
                  ),
                );
              }).toList(),
            );
          }).toList(),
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

  DateTime _getLatestTimestamp(Map<String, dynamic> demandEntry) {
  List<Map<String, dynamic>> users =
      (demandEntry["users"] as List<dynamic>?)?.cast<Map<String, dynamic>>() ?? [];

  DateTime latestTimestamp = DateTime(1970); // Default old date

  for (var user in users) {
    List<Map<String, dynamic>> demands =
        (user["demands"] as List<dynamic>?)?.cast<Map<String, dynamic>>() ?? [];

    for (var demand in demands) {
      DateTime? timeStamp = demand["timeStamp"] as DateTime?;
      if (timeStamp != null && timeStamp.isAfter(latestTimestamp)) {
        latestTimestamp = timeStamp;
      }
    }
  }
  return latestTimestamp;
}

}
