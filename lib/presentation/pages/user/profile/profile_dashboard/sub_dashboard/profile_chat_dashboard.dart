import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:servervanilla2026/domain/providers/chat/chats/chats_provider.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_dashboard/widget/list_new_chatsadmin.dart';

class ProfileChatsDashboard extends ConsumerStatefulWidget {
  const ProfileChatsDashboard({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
    required this.userNamesList,
  });

  final double screenWidth;
  final double screenHeight;
  final List<String> userNamesList;

  @override
  ConsumerState<ProfileChatsDashboard> createState() =>
      _ChatsNewDashboardState();
}

class _ChatsNewDashboardState extends ConsumerState<ProfileChatsDashboard> {
  String selectedRange = 'All Time';
  String _searchQuery = '';
  List<Map<String, dynamic>> _filteredUsers = [];

  List<DateTime> timestamps = [];
  final List<String> _chatsTimeFrames = ["Today", "Week", "Month", "All Time"];
  int _selectedUserChatsTimeFrame = 0;

  DateTimeRange? _selectedRange;
  List<_ChartData> chartChats = [];
  @override
  void initState() {
    super.initState();
  }

  void _showDateRangePicker() async {
    final DateTimeRange? picked = await showDateRangePicker(
      context: context,
      firstDate: DateTime(2022),
      lastDate: DateTime(2100),
      initialDateRange: _selectedRange,
    );

    if (picked != null && picked != _selectedRange) {
      setState(() {
        _selectedRange = picked;
        print("This is selected range $_selectedRange");
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final allChats = ref.watch(
      streamMyChatsProvider(userDataList: widget.userNamesList),
    );
    List<_ChartData> chartChats = getFilteredChartChatData();
    return Container(
      height: widget.screenHeight,
      width: widget.screenWidth > 700
          ? widget.screenWidth - 120
          : widget.screenWidth,
      color: const Color(0xff638DF8),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: SingleChildScrollView(
            primary: true,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 32.0, left: 32),
                          child: Text(
                            "Chats",
                            style: GoogleFonts.raleway(
                              textStyle: const TextStyle(fontSize: 32),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32.0),
                          child: Row(
                            children: [
                              Text(
                                _selectedRange == null
                                    ? "Showing all data"
                                    : "Showing data from ${_formatDate(_selectedRange!.start)} to ${_formatDate(_selectedRange!.end)}",
                                style: GoogleFonts.raleway(
                                  textStyle: const TextStyle(fontSize: 14),
                                ),
                              ),
                              const SizedBox(width: 16),
                              InkWell(
                                onTap: _resetDateRange,
                                child: const Icon(
                                  Icons.refresh_outlined,
                                  size: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 32.0),
                      child: InkWell(
                        onTap: _showDateRangePicker,
                        child: const Icon(IconlyLight.calendar),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                allChats.when(
                  data: (allChatsLocal) {
                    if (_selectedRange != null) {
                      allChatsLocal = allChatsLocal.where((user) {
                        Timestamp userTimestamp =
                            user['chatTimeStamp'] ??
                            Timestamp.fromMillisecondsSinceEpoch(0);
                        DateTime userDate = userTimestamp.toDate();
                        return userDate.isAfter(_selectedRange!.start) &&
                            userDate.isBefore(_selectedRange!.end);
                      }).toList();
                    }

                    String userName = "none";
                    String pageName = "none";
                    String formattedDate = "none";
                    String formattedTime = "none";

                    if (allChatsLocal.isNotEmpty) {
                      allChatsLocal.sort((a, b) {
                        var aTimeStamp =
                            a['chatTimeStamp'] ??
                            Timestamp.fromMillisecondsSinceEpoch(0);
                        var bTimeStamp =
                            b['chatTimeStamp'] ??
                            Timestamp.fromMillisecondsSinceEpoch(0);

                        return bTimeStamp.compareTo(aTimeStamp);
                      });

                      timestamps = allChatsLocal.map<DateTime>((user) {
                        if (user['chatTimeStamp'] != null) {
                          Timestamp? firebaseTimestamp = user['chatTimeStamp'];
                          return firebaseTimestamp!.toDate();
                        } else {
                          return DateTime(1970);
                        }
                      }).toList();

                      _filteredUsers = _searchQuery.isEmpty
                          ? allChatsLocal
                          : _filteredUsers;
                      chartChats = getFilteredChartChatData();

                      userName = allChatsLocal.first["userName"];
                      pageName = allChatsLocal.first["latestChat"];

                      DateTime dateTime = allChatsLocal.first["chatTimeStamp"]
                          .toDate();

                      formattedDate = getTimestamp(dateTime);
                      formattedTime = getTime(dateTime);
                      setState(() {});
                    } else {
                      _filteredUsers.clear();
                    }

                    return Column(
                      children: [
                        user_chat_dashboard(
                          chartChats,
                          pageName,
                          userName,
                          formattedDate,
                          formattedTime,
                          allChatsLocal,
                        ),
                        const SizedBox(height: 40),
                        SizedBox(
                          width: widget.screenWidth - 100,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (widget.screenWidth > 600)
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.all(32.0),
                                      child: Text(
                                        "Recent Chats",
                                        style: TextStyle(fontSize: 32),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 400,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 64.0,
                                          vertical: 32,
                                        ),
                                        child: TextField(
                                          textAlign: TextAlign.right,
                                          decoration: InputDecoration(
                                            hintText: 'Search chats...',
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              borderSide: BorderSide.none,
                                            ),
                                            prefixIcon: const Icon(
                                              Icons.search,
                                            ),
                                            fillColor: const Color(0xffD3E8FE),
                                            filled: true,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              if (widget.screenWidth < 600)
                                Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.all(32.0),
                                      child: Text(
                                        "Recent Chats",
                                        style: TextStyle(fontSize: 32),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 400,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 64.0,
                                          vertical: 32,
                                        ),
                                        child: TextField(
                                          textAlign: TextAlign.right,
                                          decoration: InputDecoration(
                                            hintText: 'Search chats...',
                                            border: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16.0),
                                              borderSide: BorderSide.none,
                                            ),
                                            prefixIcon: const Icon(
                                              Icons.search,
                                            ),
                                            fillColor: const Color(0xffD3E8FE),
                                            filled: true,
                                          ),
                                          onChanged: (query) => _filterUsers(
                                            query,
                                            allChatsLocal,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              Padding(
                                padding: const EdgeInsets.only(left: 40.0),
                                child: SizedBox(
                                  child: ChatsNewListScreen(
                                    userCollection: _filteredUsers,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                  error: (error, stackTrace) =>
                      Text('Error: $error $stackTrace'),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  SizedBox user_chat_dashboard(
    List<_ChartData> chartChats,
    String pageName,
    String userName,
    String formattedDate,
    String formattedTime,
    List<Map<String, dynamic>> allChatsLocal,
  ) {
    if (widget.screenWidth < 600) {
      return SizedBox(
        width: widget.screenWidth,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Chats",
                    style: GoogleFonts.raleway(
                      textStyle: const TextStyle(fontSize: 20),
                    ),
                  ),
                ),
                SizedBox(
                  width: widget.screenWidth,
                  height: 40,
                  child: Center(
                    child: ToggleButtons(
                      isSelected: List.generate(
                        _chatsTimeFrames.length,
                        (index) => index == _selectedUserChatsTimeFrame,
                      ),
                      onPressed: (index) {
                        setState(() {
                          _selectedUserChatsTimeFrame = index;
                        });
                      },
                      children: _chatsTimeFrames
                          .map(
                            (timeFrame) => Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16.0,
                              ),
                              child: Text(timeFrame),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
                SizedBox(
                  width: widget.screenWidth,
                  height: 300,
                  child: chartChats.isEmpty
                      ? const Center(
                          child: Text(
                            "No chats added",
                            style: TextStyle(fontSize: 18, color: Colors.grey),
                          ),
                        )
                      : Center(
                          child: SfCartesianChart(
                            title: ChartTitle(
                              text:
                                  "Chats Added - ${_chatsTimeFrames[_selectedUserChatsTimeFrame]}",
                            ),
                            primaryYAxis: const NumericAxis(
                              title: AxisTitle(text: "Number of Chats"),
                            ),
                            primaryXAxis: CategoryAxis(
                              title: AxisTitle(
                                text: _selectedUserChatsTimeFrame == 0
                                    ? "Hour"
                                    : "Date",
                              ),
                            ),
                            series: <ColumnSeries<_ChartData, String>>[
                              ColumnSeries<_ChartData, String>(
                                dataSource: chartChats,
                                xValueMapper: (_ChartData data, _) =>
                                    data.time, // Time on X-axis
                                yValueMapper: (_ChartData data, _) =>
                                    data.count,
                                borderRadius: BorderRadius.circular(6),
                                color: const Color(0xff638DF8),
                                dataLabelSettings: const DataLabelSettings(
                                  isVisible: true,
                                ),
                              ),
                            ],
                            enableAxisAnimation: true,
                          ),
                        ),
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Latest Chat",
                    style: GoogleFonts.raleway(
                      textStyle: const TextStyle(fontSize: 20),
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xffEDEEFF),
                  ),
                  height: 300,
                  width: 300,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 60.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(IconlyLight.profile),
                            const SizedBox(width: 8),
                            Text(pageName, style: GoogleFonts.raleway()),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 60.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(IconlyLight.paper),
                            const SizedBox(width: 8),
                            Text(userName, style: GoogleFonts.raleway()),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 60.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(IconlyLight.calendar),
                            const SizedBox(width: 8),
                            Text(formattedDate, style: GoogleFonts.raleway()),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 60.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(IconlyLight.timeCircle),
                            const SizedBox(width: 8),
                            Text(formattedTime, style: GoogleFonts.raleway()),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Total Chats",
                    style: GoogleFonts.raleway(
                      textStyle: const TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                      ),
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xffF4EDD0),
                  ),
                  height: 300,
                  width: 300,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Icon(
                          IconlyLight.message,
                          size: 80,
                          color: Colors.black54,
                        ),
                        const SizedBox(height: 20),
                        Text(
                          allChatsLocal.length.toString(),
                          style: GoogleFonts.raleway(
                            textStyle: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    } else {
      return SizedBox(
        width: widget.screenWidth - 100,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Chats",
                    style: GoogleFonts.raleway(
                      textStyle: const TextStyle(fontSize: 20),
                    ),
                  ),
                ),
                SizedBox(
                  width: 500,
                  height: 40,
                  child: ToggleButtons(
                    isSelected: List.generate(
                      _chatsTimeFrames.length,
                      (index) => index == _selectedUserChatsTimeFrame,
                    ),
                    onPressed: (index) {
                      setState(() {
                        _selectedUserChatsTimeFrame = index;
                      });
                    },
                    children: _chatsTimeFrames
                        .map(
                          (timeFrame) => Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16.0,
                            ),
                            child: Text(timeFrame),
                          ),
                        )
                        .toList(),
                  ),
                ),
                SizedBox(
                  width: 500,
                  height: 300,
                  child: chartChats.isEmpty
                      ? const Center(
                          child: Text(
                            "No chats added",
                            style: TextStyle(fontSize: 18, color: Colors.grey),
                          ),
                        )
                      : SfCartesianChart(
                          title: ChartTitle(
                            text:
                                "Chats Added - ${_chatsTimeFrames[_selectedUserChatsTimeFrame]}",
                          ),
                          primaryYAxis: const NumericAxis(
                            title: AxisTitle(text: "Number of Chats"),
                          ),
                          primaryXAxis: CategoryAxis(
                            title: AxisTitle(
                              text: _selectedUserChatsTimeFrame == 0
                                  ? "Hour"
                                  : "Date",
                            ),
                          ),
                          series: <ColumnSeries<_ChartData, String>>[
                            // Change from BarSeries to ColumnSeries
                            ColumnSeries<_ChartData, String>(
                              dataSource: chartChats,
                              xValueMapper: (_ChartData data, _) =>
                                  data.time, // Time on X-axis
                              yValueMapper: (_ChartData data, _) =>
                                  data.count, // Demand count on Y-axis
                              borderRadius: BorderRadius.circular(
                                6,
                              ), // Rounded corners
                              color: const Color(
                                0xff638DF8,
                              ), // Customize the color
                              dataLabelSettings: const DataLabelSettings(
                                isVisible: true,
                              ), // Show values on bars
                            ),
                          ],
                          enableAxisAnimation: true,
                        ),
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Latest Chat",
                    style: GoogleFonts.raleway(
                      textStyle: const TextStyle(fontSize: 20),
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xffEDEEFF),
                  ),
                  height: 300,
                  width: 300,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 60.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(IconlyLight.profile),
                            const SizedBox(width: 8),
                            Text(pageName, style: GoogleFonts.raleway()),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 60.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(IconlyLight.paper),
                            const SizedBox(width: 8),
                            Text(userName, style: GoogleFonts.raleway()),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 60.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(IconlyLight.calendar),
                            const SizedBox(width: 8),
                            Text(formattedDate, style: GoogleFonts.raleway()),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 60.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(IconlyLight.timeCircle),
                            const SizedBox(width: 8),
                            Text(formattedTime, style: GoogleFonts.raleway()),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Total Chats",
                    style: GoogleFonts.raleway(
                      textStyle: const TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                      ),
                    ),
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: const Color(0xffF4EDD0),
                  ),
                  height: 300,
                  width: 300,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Icon(
                          IconlyLight.message,
                          size: 80,
                          color: Colors.black54,
                        ),
                        const SizedBox(height: 20),
                        Text(
                          allChatsLocal.length.toString(),
                          style: GoogleFonts.raleway(
                            textStyle: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }
  }

  void _filterUsers(String query, List<Map<String, dynamic>> userCollection) {
    setState(() {
      _searchQuery = query;
      _filteredUsers = userCollection
          .where(
            (user) =>
                user['userName'].toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
    });
  }

  void _resetDateRange() {
    setState(() {
      _selectedRange = null;
    });
  }

  List<_ChartData> getFilteredChartChatData() {
    DateTime now = DateTime.now();
    DateTime startDate;

    switch (_selectedUserChatsTimeFrame) {
      case 0:
        startDate = DateTime(now.year, now.month, now.day);
        break;
      case 1:
        startDate = now.subtract(const Duration(days: 7));
        break;
      case 2:
        startDate = DateTime(now.year, now.month - 1, now.day);
        break;
      case 3:
        startDate = DateTime.fromMillisecondsSinceEpoch(0);
        break;
      default:
        startDate = DateTime.fromMillisecondsSinceEpoch(0);
    }

    List<DateTime> filteredTimestamps = timestamps
        .where((timestamp) => timestamp.isAfter(startDate))
        .toList();

    Map<String, int> groupedData = {};

    for (var timestamp in filteredTimestamps) {
      String formattedDate;

      if (_selectedUserChatsTimeFrame == 0) {
        formattedDate = DateFormat('HH').format(timestamp);
      } else if (_selectedUserChatsTimeFrame == 1 ||
          _selectedUserChatsTimeFrame == 2) {
        formattedDate = DateFormat('yyyy-MM-dd').format(timestamp);
      } else {
        formattedDate = DateFormat('yyyy-MM').format(timestamp);
      }

      if (groupedData.containsKey(formattedDate)) {
        groupedData[formattedDate] = groupedData[formattedDate]! + 1;
      } else {
        groupedData[formattedDate] = 1;
      }
    }

    List<_ChartData> chartData = groupedData.entries
        .map((entry) => _ChartData(entry.key, entry.value))
        .toList();

    return chartData;
  }

  String _formatDate(DateTime date) {
    return "${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}/${date.year}";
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

class _ChartData {
  final String time;
  final int count;

  _ChartData(this.time, this.count);
}
