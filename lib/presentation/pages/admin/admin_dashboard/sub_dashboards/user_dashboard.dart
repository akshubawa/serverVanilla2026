import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:servervanilla2026/domain/providers/user/users/firebase_users.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_dashboard/widget/list_adminuser.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class UsersDashboard extends ConsumerStatefulWidget {
  const UsersDashboard({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });

  final double screenWidth;
  final double screenHeight;

  @override
  ConsumerState<UsersDashboard> createState() => _UsersDashboardState();
}

class _UsersDashboardState extends ConsumerState<UsersDashboard> {
  List<DateTime> timestamps = [];
  String selectedRange = 'All Time';
  String _searchQuery = '';
  List<Map<String, dynamic>> _filteredUsers = [];
  final List<String> _userTimeFrames = ["Today", "Week", "Month", "All Time"];
  int _selectedUserTimeFrame = 0;
  List<_ChartData> chartUserData = [];

  DateTimeRange? _selectedRange;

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
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final allUsers = ref.watch(streamAllUsersProvider);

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
                            "User",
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
                allUsers.when(
                  data: (userCollection) {
                    if (_selectedRange != null) {
                      userCollection = userCollection.where((user) {
                        Timestamp userTimestamp = user['timeStamp'];
                        DateTime userDate = userTimestamp.toDate();

                        return userDate.isAfter(_selectedRange!.start) &&
                            userDate.isBefore(_selectedRange!.end);
                      }).toList();
                    }

                    String email = "none";
                    String phone = "none";
                    String formattedDate = "none";
                    String formattedTime = "none";

                    if (userCollection.isNotEmpty) {
                      userCollection.sort(
                        (a, b) => false
                            ? a['timeStamp'].compareTo(b['timeStamp'])
                            : b['timeStamp'].compareTo(a['timeStamp']),
                      );
                      timestamps = userCollection.map<DateTime>((user) {
                        Timestamp firebaseTimestamp = user['timeStamp'];
                        return firebaseTimestamp.toDate();
                      }).toList();

                      _filteredUsers = _searchQuery.isEmpty
                          ? userCollection
                          : _filteredUsers;

                      email = userCollection.first["email"];
                      phone = userCollection.first["phoneNumber"].toString();
                      DateTime dateTime = userCollection.first["timeStamp"]
                          .toDate();
                      chartUserData = getFilteredChartUsers();

                      formattedDate = getTimestamp(dateTime);
                      formattedTime = getTime(dateTime);
                      setState(() {});
                    } else {
                      _filteredUsers.clear();
                    }

                    return Column(
                      children: [
                        LayoutBuilder(
                          builder: (context, constraints) {
                            double screenWidth = constraints.maxWidth;

                            // Check if the screen width is small (e.g., mobile size)
                            bool isSmallScreen = screenWidth < 700;

                            return SizedBox(
                              width: widget.screenWidth - 100,
                              child: isSmallScreen
                                  ? Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        _buildUserStatsSection(
                                          chartUserData: chartUserData,
                                        ),
                                        const SizedBox(height: 20),
                                        _buildLatestUsersSection(
                                          email: email,
                                          formattedDate: formattedDate,
                                          formattedTime: formattedTime,
                                          phone: phone,
                                        ),
                                        const SizedBox(height: 20),
                                        _buildTotalUsersSection(
                                          userCollection: userCollection,
                                        ),
                                      ],
                                    )
                                  : Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceAround,
                                      children: [
                                        _buildUserStatsSection(
                                          chartUserData: chartUserData,
                                        ),
                                        _buildLatestUsersSection(
                                          email: email,
                                          formattedDate: formattedDate,
                                          formattedTime: formattedTime,
                                          phone: phone,
                                        ),
                                        _buildTotalUsersSection(
                                          userCollection: userCollection,
                                        ),
                                      ],
                                    ),
                            );
                          },
                        ),
                        const SizedBox(height: 40),
                        SizedBox(
                          width: widget.screenWidth - 100,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (widget.screenWidth > 700)
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.all(32.0),
                                      child: Text(
                                        "Recent Users",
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
                                            hintText: 'Search users...',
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
                                            userCollection,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              if (widget.screenWidth < 700)
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.all(32.0),
                                      child: Text(
                                        "Recent Users",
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
                                            hintText: 'Search users...',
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
                                            userCollection,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              Padding(
                                padding: const EdgeInsets.only(left: 40.0),
                                child: SizedBox(
                                  child: UserColListScreen(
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
                const SizedBox(height: 10),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // User Stats Section
  Widget _buildUserStatsSection({required List<_ChartData> chartUserData}) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            "Users",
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
              _userTimeFrames.length,
              (index) => index == _selectedUserTimeFrame,
            ),
            onPressed: (index) {
              setState(() {
                _selectedUserTimeFrame = index;
              });
            },
            children: _userTimeFrames
                .map(
                  (timeFrame) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Text(timeFrame),
                  ),
                )
                .toList(),
          ),
        ),
        SizedBox(
          width: 500,
          height: 300,
          child: chartUserData.isEmpty
              ? const Center(
                  child: Text(
                    "No users added",
                    style: TextStyle(fontSize: 18, color: Colors.grey),
                  ),
                )
              : SfCartesianChart(
                  title: ChartTitle(
                    text:
                        "Users Added - ${_userTimeFrames[_selectedUserTimeFrame]}",
                  ),
                  primaryYAxis: const NumericAxis(
                    title: AxisTitle(text: "Number of Users"),
                  ),
                  primaryXAxis: CategoryAxis(
                    title: AxisTitle(
                      text: _selectedUserTimeFrame == 0 ? "Hour" : "Date",
                    ),
                  ),
                  series: <ColumnSeries<_ChartData, String>>[
                    ColumnSeries<_ChartData, String>(
                      dataSource: chartUserData,
                      xValueMapper: (_ChartData data, _) =>
                          data.time, // Time on X-axis
                      yValueMapper: (_ChartData data, _) => data.count,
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
      ],
    );
  }

  // Latest Users Section
  Widget _buildLatestUsersSection({
    required String email,
    required String phone,
    required String formattedDate,
    required String formattedTime,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            "Latest users",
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
              _buildUserInfoRow(IconlyLight.profile, email),
              _buildUserInfoRow(IconlyLight.call, phone),
              _buildUserInfoRow(IconlyLight.calendar, formattedDate),
              _buildUserInfoRow(IconlyLight.timeCircle, formattedTime),
            ],
          ),
        ),
      ],
    );
  }

  // Total Users Section
  Widget _buildTotalUsersSection({
    required List<Map<String, dynamic>> userCollection,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            "Total users",
            style: GoogleFonts.raleway(
              textStyle: const TextStyle(color: Colors.black, fontSize: 20),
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
                  IconlyLight.profile,
                  size: 80,
                  color: Colors.black54,
                ),
                const SizedBox(height: 20),
                Text(
                  userCollection.length.toString(),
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
    );
  }

  // Helper Method for User Info Row
  Widget _buildUserInfoRow(IconData icon, String info) {
    return Padding(
      padding: const EdgeInsets.only(left: 60.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Icon(icon),
          const SizedBox(width: 8),
          Text(info, style: GoogleFonts.raleway()),
        ],
      ),
    );
  }

  void _resetDateRange() {
    setState(() {
      _selectedRange = null;
    });
  }

  void _filterUsers(String query, List<Map<String, dynamic>> userCollection) {
    setState(() {
      _searchQuery = query;
      _filteredUsers = userCollection
          .where(
            (user) =>
                user['email'].toLowerCase().contains(query.toLowerCase()) ||
                user['phoneNumber'].toString().contains(query),
          )
          .toList();
    });
  }

  List<_ChartData> getFilteredChartUsers() {
    DateTime now = DateTime.now();
    DateTime startDate;

    switch (_selectedUserTimeFrame) {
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

      if (_selectedUserTimeFrame == 0) {
        formattedDate = DateFormat('HH').format(timestamp);
      } else if (_selectedUserTimeFrame == 1 || _selectedUserTimeFrame == 2) {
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
}

class _ChartData {
  final String time;
  final int count;

  _ChartData(this.time, this.count);
}
