import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_dashboard/widget/list_usernameadmin.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class UserNameDashboard extends ConsumerStatefulWidget {
  const UserNameDashboard({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });

  final double screenWidth;
  final double screenHeight;

  @override
  ConsumerState<UserNameDashboard> createState() => _UserNameDashboardState();
}

class _UserNameDashboardState extends ConsumerState<UserNameDashboard> {
  String selectedRange = 'All Time';
  String _searchQuery = '';
  List<Map<String, dynamic>> _filteredUsers = [];

  List<DateTime> timestamps = [];
  final List<String> _userDataTimeFrames = [
    "Today",
    "Week",
    "Month",
    "All Time",
  ];
  int _selectedUserDataTimeFrame = 0;

  DateTimeRange? _selectedRange;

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
    final allUserData = ref.watch(streamAllUsersDataProvider);
    List<_ChartData> chartuserData = getFilteredChartUserData();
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
                            "UserData",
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
                allUserData.when(
                  data: (allUserData) {
                    if (_selectedRange != null) {
                      allUserData = allUserData.where((user) {
                        Timestamp? userTimestamp =
                            user['timeStamp'] as Timestamp?;
                        DateTime userDate =
                            userTimestamp?.toDate() ?? DateTime(1970);

                        return userDate.isAfter(_selectedRange!.start) &&
                            userDate.isBefore(_selectedRange!.end);
                      }).toList();
                    }

                    String userName = "none";
                    String formattedDate = "none";
                    String formattedTime = "none";

                    if (allUserData.isNotEmpty) {
                      allUserData.sort((a, b) {
                        Timestamp? timeStampA = a['timeStamp'] as Timestamp?;
                        Timestamp? timeStampB = b['timeStamp'] as Timestamp?;

                        DateTime dateA = timeStampA?.toDate() ?? DateTime(1970);
                        DateTime dateB = timeStampB?.toDate() ?? DateTime(1970);

                        return false
                            ? dateA.compareTo(dateB)
                            : dateB.compareTo(dateA);
                      });

                      timestamps = allUserData.map<DateTime>((user) {
                        if (user['timeStamp'] != null) {
                          Timestamp? firebaseTimestamp = user['timeStamp'];
                          return firebaseTimestamp!.toDate();
                        } else {
                          return DateTime(1970);
                        }
                      }).toList();
                      _filteredUsers = _searchQuery.isEmpty
                          ? allUserData
                          : _filteredUsers;

                      userName = allUserData.first["userName"];
                      DateTime dateTime = allUserData.first["timeStamp"]
                          .toDate();
                      formattedDate = getTimestamp(dateTime);
                      formattedTime = getTime(dateTime);
                      setState(() {});
                    } else {
                      _filteredUsers.clear();
                    }

                    return Column(
                      children: [
                        if (widget.screenWidth < 700)
                          SizedBox(
                            width: widget.screenWidth,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.spaceAround,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        "UserData",
                                        style: GoogleFonts.raleway(
                                          textStyle: TextStyle(fontSize: 20),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 310,
                                      height: 40,
                                      child: ToggleButtons(
                                        isSelected: List.generate(
                                          _userDataTimeFrames.length,
                                          (index) =>
                                              index ==
                                              _selectedUserDataTimeFrame,
                                        ),
                                        onPressed: (index) {
                                          setState(() {
                                            _selectedUserDataTimeFrame = index;
                                          });
                                        },
                                        children: _userDataTimeFrames
                                            .map(
                                              (timeFrame) => Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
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
                                      child: chartuserData.isEmpty
                                          ? Center(
                                              child: Text(
                                                "No userName added",
                                                style: TextStyle(
                                                  fontSize: 18,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            )
                                          : SfCartesianChart(
                                              title: ChartTitle(
                                                text:
                                                    "UserName Added - ${_userDataTimeFrames[_selectedUserDataTimeFrame]}",
                                              ),
                                              primaryYAxis: NumericAxis(
                                                title: AxisTitle(
                                                  text: "Number of UserName",
                                                ),
                                              ),
                                              primaryXAxis: CategoryAxis(
                                                title: AxisTitle(
                                                  text:
                                                      _selectedUserDataTimeFrame ==
                                                          0
                                                      ? "Hour"
                                                      : "Date",
                                                ),
                                              ),
                                              series:
                                                  <
                                                    ColumnSeries<
                                                      _ChartData,
                                                      String
                                                    >
                                                  >[
                                                    ColumnSeries<
                                                      _ChartData,
                                                      String
                                                    >(
                                                      dataSource: chartuserData,
                                                      xValueMapper:
                                                          (
                                                            _ChartData data,
                                                            _,
                                                          ) => data
                                                              .time, // Time on X-axis
                                                      yValueMapper:
                                                          (
                                                            _ChartData data,
                                                            _,
                                                          ) => data.count,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            6,
                                                          ),
                                                      color: Color(0xff638DF8),
                                                      dataLabelSettings:
                                                          DataLabelSettings(
                                                            isVisible: true,
                                                          ),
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
                                        "Latest UserName",
                                        style: GoogleFonts.raleway(
                                          textStyle: TextStyle(fontSize: 20),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color: Color(0xffEDEEFF),
                                      ),
                                      height: 300,
                                      width: 300,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              left: 60.0,
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Icon(IconlyLight.profile),
                                                SizedBox(width: 8),
                                                Text(
                                                  userName,
                                                  style: GoogleFonts.raleway(),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              left: 60.0,
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Icon(IconlyLight.calendar),
                                                SizedBox(width: 8),
                                                Text(
                                                  formattedDate,
                                                  style: GoogleFonts.raleway(),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              left: 60.0,
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Icon(IconlyLight.timeCircle),
                                                SizedBox(width: 8),
                                                Text(
                                                  formattedTime,
                                                  style: GoogleFonts.raleway(),
                                                ),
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
                                        "Total UserNames",
                                        style: GoogleFonts.raleway(
                                          textStyle: TextStyle(
                                            color: Colors.black,
                                            fontSize: 20,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color: Color(0xffF4EDD0),
                                      ),
                                      height: 300,
                                      width: 300,
                                      child: Center(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Icon(
                                              IconlyLight.profile,
                                              size: 80,
                                              color: Colors.black54,
                                            ),
                                            SizedBox(height: 20),
                                            Text(
                                              allUserData.length.toString(),
                                              style: GoogleFonts.raleway(
                                                textStyle: TextStyle(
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
                          ),
                        if (widget.screenWidth > 700)
                          SizedBox(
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
                                        "UserData",
                                        style: GoogleFonts.raleway(
                                          textStyle: const TextStyle(
                                            fontSize: 20,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 500,
                                      height: 40,
                                      child: ToggleButtons(
                                        isSelected: List.generate(
                                          _userDataTimeFrames.length,
                                          (index) =>
                                              index ==
                                              _selectedUserDataTimeFrame,
                                        ),
                                        onPressed: (index) {
                                          setState(() {
                                            _selectedUserDataTimeFrame = index;
                                          });
                                        },
                                        children: _userDataTimeFrames
                                            .map(
                                              (timeFrame) => Padding(
                                                padding:
                                                    const EdgeInsets.symmetric(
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
                                      child: chartuserData.isEmpty
                                          ? const Center(
                                              child: Text(
                                                "No userName added",
                                                style: TextStyle(
                                                  fontSize: 18,
                                                  color: Colors.grey,
                                                ),
                                              ),
                                            )
                                          : SfCartesianChart(
                                              title: ChartTitle(
                                                text:
                                                    "UserName Added - ${_userDataTimeFrames[_selectedUserDataTimeFrame]}",
                                              ),
                                              primaryYAxis: const NumericAxis(
                                                title: AxisTitle(
                                                  text: "Number of UserName",
                                                ),
                                              ),
                                              primaryXAxis: CategoryAxis(
                                                title: AxisTitle(
                                                  text:
                                                      _selectedUserDataTimeFrame ==
                                                          0
                                                      ? "Hour"
                                                      : "Date",
                                                ),
                                              ),
                                              series:
                                                  <
                                                    ColumnSeries<
                                                      _ChartData,
                                                      String
                                                    >
                                                  >[
                                                    ColumnSeries<
                                                      _ChartData,
                                                      String
                                                    >(
                                                      dataSource: chartuserData,
                                                      xValueMapper:
                                                          (
                                                            _ChartData data,
                                                            _,
                                                          ) => data
                                                              .time, // Time on X-axis
                                                      yValueMapper:
                                                          (
                                                            _ChartData data,
                                                            _,
                                                          ) => data.count,
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            6,
                                                          ),
                                                      color: const Color(
                                                        0xff638DF8,
                                                      ),
                                                      dataLabelSettings:
                                                          const DataLabelSettings(
                                                            isVisible: true,
                                                          ),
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
                                        "Latest UserName",
                                        style: GoogleFonts.raleway(
                                          textStyle: const TextStyle(
                                            fontSize: 20,
                                          ),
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
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceAround,
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              left: 60.0,
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                const Icon(IconlyLight.profile),
                                                const SizedBox(width: 8),
                                                Text(
                                                  userName,
                                                  style: GoogleFonts.raleway(),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              left: 60.0,
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                const Icon(
                                                  IconlyLight.calendar,
                                                ),
                                                const SizedBox(width: 8),
                                                Text(
                                                  formattedDate,
                                                  style: GoogleFonts.raleway(),
                                                ),
                                              ],
                                            ),
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              left: 60.0,
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                const Icon(
                                                  IconlyLight.timeCircle,
                                                ),
                                                const SizedBox(width: 8),
                                                Text(
                                                  formattedTime,
                                                  style: GoogleFonts.raleway(),
                                                ),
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
                                        "Total UserNames",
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
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            const Icon(
                                              IconlyLight.profile,
                                              size: 80,
                                              color: Colors.black54,
                                            ),
                                            const SizedBox(height: 20),
                                            Text(
                                              allUserData.length.toString(),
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
                                        "Recent Data",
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
                                            hintText: 'Search username...',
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
                                          onChanged: (query) =>
                                              _filterUsers(query, allUserData),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              if (widget.screenWidth < 700)
                                Column(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.all(32.0),
                                      child: Text(
                                        "Recent Data",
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
                                            hintText: 'Search username...',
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
                                          onChanged: (query) =>
                                              _filterUsers(query, allUserData),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              Padding(
                                padding: const EdgeInsets.only(left: 40.0),
                                child: SizedBox(
                                  child: UserNameListScreen(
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

  List<_ChartData> getFilteredChartUserData() {
    DateTime now = DateTime.now();
    DateTime startDate;

    switch (_selectedUserDataTimeFrame) {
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

      if (_selectedUserDataTimeFrame == 0) {
        formattedDate = DateFormat('HH').format(timestamp);
      } else if (_selectedUserDataTimeFrame == 1 ||
          _selectedUserDataTimeFrame == 2) {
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
    return DateFormat.jm().format(timestamp);
  } else if (timestamp.year == now.year &&
      timestamp.month == now.month &&
      timestamp.day == now.day - 1) {
    return 'Yesterday';
  } else {
    return DateFormat('dd/MM/yy').format(timestamp);
  }
}

class _ChartData {
  final String time;
  final int count;

  _ChartData(this.time, this.count);
}
