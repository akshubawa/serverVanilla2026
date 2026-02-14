import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/data/firebase/user/details/firebase_userdemands.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_dashboard/widget/list_demands.dart';

class ProfileDemandsDashboard extends ConsumerStatefulWidget {
  const ProfileDemandsDashboard({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
    required this.userDataList,
  });

  final double screenWidth;
  final double screenHeight;
  final List<String> userDataList;

  @override
  ConsumerState<ProfileDemandsDashboard> createState() =>
      _ProfileDemandsDashboardState();
}

class _ProfileDemandsDashboardState
    extends ConsumerState<ProfileDemandsDashboard> {
  List<DateTime> timestamps = [];
  String selectedRange = 'All Time';
  String _searchQuery = '';
  List<Map<String, dynamic>> _filteredUsers = [];
  final List<String> _userTimeFrames = ["Today", "Week", "Month", "All Time"];
  int _selectedUserTimeFrame = 0;
  List<Map<String, dynamic>> userDemands = [];
  int totalDemands = 0;
  Map<String, dynamic> latestDemandData = {};
  bool isLoadingDemands = true;
  DateTime latestTimestamp = DateTime(1970, 1, 1);

  DateTimeRange? _selectedRange;

  @override
  void initState() {
    fetchUserDemands();
    super.initState();
  }

  void fetchUserDemands() async {
    userDemands = await FirebaseUserDemands.fetchMyUserDemands(
      widget.userDataList,
    );
    print("These are userDemands $userDemands");

    try {
      totalDemands = 0;
      timestamps.clear();

      // Sort demands inside each user and userData by latest timeStamp
      for (var userData in userDemands) {
        for (var user in userData['users']) {
          user['demands'].sort(
            (a, b) => (b['timeStamp'] as DateTime).compareTo(
              a['timeStamp'] as DateTime,
            ),
          );
        }
      }

      // Sort the entire userDemands list based on the latest demand in each user's list
      userDemands.sort((a, b) {
        DateTime latestA =
            a['users'].isNotEmpty && a['users'][0]['demands'].isNotEmpty
            ? a['users'][0]['demands'][0]['timeStamp']
            : DateTime(1970);

        DateTime latestB =
            b['users'].isNotEmpty && b['users'][0]['demands'].isNotEmpty
            ? b['users'][0]['demands'][0]['timeStamp']
            : DateTime(1970);

        return latestB.compareTo(latestA);
      });

      // Find latest demand and total number of demands
      for (var userData in userDemands) {
        for (var user in userData['users']) {
          for (var demand in user['demands']) {
            DateTime demandTimeStamp;

            if (demand['timeStamp'] is DateTime) {
              demandTimeStamp = demand['timeStamp'];
            } else if (demand['timeStamp'] is Timestamp) {
              demandTimeStamp = demand['timeStamp'].toDate();
            } else {
              print("Invalid timeStamp format: ${demand['timeStamp']}");
              continue;
            }
            timestamps.add(demandTimeStamp);
            if (demandTimeStamp.isAfter(latestTimestamp)) {
              latestTimestamp = demandTimeStamp;

              latestDemandData = demand;
            }

            totalDemands += (demand['items'].length as int);
          }
        }
      }

      print("These are latest demands: $latestTimestamp");
      print("These are total demands: $totalDemands");
      isLoadingDemands = false;
      setState(() {
        _filteredUsers = userDemands;
      });
    } catch (e) {
      isLoadingDemands = false;
      print("Error: ${e.toString()}");
    }
  }

  void _filterUsers(String query, List<Map<String, dynamic>> userCollection) {
    setState(() {
      _searchQuery = query;

      if (query.isEmpty) {
        _filteredUsers = userCollection;
      } else {
        _filteredUsers = userCollection.where((user) {
          final userName = user['userName'].toString().toLowerCase();
          final userDataId = user['userDataId'].toString().toLowerCase();

          return userName.contains(query.toLowerCase()) ||
              userDataId.contains(query.toLowerCase());
        }).toList();
      }
    });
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

  String getTime(DateTime time) {
    return DateFormat.jm().format(time);
  }

  @override
  Widget build(BuildContext context) {
    List<_ChartData> chartUserData = getFilteredChartUsers();

    return Stack(
      children: [
        Container(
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
                              padding: const EdgeInsets.only(
                                top: 32.0,
                                left: 32,
                              ),
                              child: Text(
                                "Demands",
                                style: GoogleFonts.raleway(
                                  textStyle: const TextStyle(fontSize: 32),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32.0,
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    _selectedRange == null
                                        ? "Showing all data"
                                        : "Showing data from ${getTimestamp(_selectedRange!.start)} to ${getTimestamp(_selectedRange!.end)}",
                                    style: GoogleFonts.raleway(
                                      textStyle: const TextStyle(fontSize: 14),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  InkWell(
                                    onTap: () {
                                      setState(() {
                                        _selectedRange = null;
                                        isLoadingDemands = true;
                                      });
                                      fetchUserDemands();
                                    },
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
                    isLoadingDemands
                        ? const Center(child: CircularProgressIndicator())
                        : userDemands.isEmpty
                        ? demands_dashboard_details(
                            chartUserData,
                            _filteredUsers.isNotEmpty
                                ? _filteredUsers[0]['userName']
                                : "none",
                            _filteredUsers.isNotEmpty
                                ? _filteredUsers[0]['userDataId']
                                : "none",
                            "",
                            "",
                            totalDemands,
                            _filteredUsers,
                          )
                        : Column(
                            children: [
                              demands_dashboard_details(
                                chartUserData,
                                _filteredUsers.isNotEmpty
                                    ? _filteredUsers[0]['userName']
                                    : "none",
                                _filteredUsers.isNotEmpty
                                    ? _filteredUsers[0]['userDataId']
                                    : "none",
                                getTimestamp(latestTimestamp),
                                getTime(latestTimestamp),
                                totalDemands,
                                _filteredUsers,
                              ),
                              const SizedBox(height: 40),
                              SizedBox(
                                width: widget.screenWidth - 100,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (widget.screenWidth < 600)
                                      Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Padding(
                                            padding: EdgeInsets.all(32.0),
                                            child: Text(
                                              "Recent Demands",
                                              style: TextStyle(fontSize: 32),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 400,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 64.0,
                                                    vertical: 32,
                                                  ),
                                              child: TextField(
                                                textAlign: TextAlign.right,
                                                decoration: InputDecoration(
                                                  hintText: 'Search demands...',
                                                  border: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          16.0,
                                                        ),
                                                    borderSide: BorderSide.none,
                                                  ),
                                                  prefixIcon: const Icon(
                                                    Icons.search,
                                                  ),
                                                  fillColor: const Color(
                                                    0xffD3E8FE,
                                                  ),
                                                  filled: true,
                                                ),
                                                onChanged: (query) =>
                                                    _filterUsers(
                                                      query,
                                                      userDemands,
                                                    ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    if (widget.screenWidth > 600)
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          const Padding(
                                            padding: EdgeInsets.all(32.0),
                                            child: Text(
                                              "Recent Demands",
                                              style: TextStyle(fontSize: 32),
                                            ),
                                          ),
                                          SizedBox(
                                            width: 400,
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                    horizontal: 64.0,
                                                    vertical: 32,
                                                  ),
                                              child: TextField(
                                                textAlign: TextAlign.right,
                                                decoration: InputDecoration(
                                                  hintText: 'Search demands...',
                                                  border: OutlineInputBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          16.0,
                                                        ),
                                                    borderSide: BorderSide.none,
                                                  ),
                                                  prefixIcon: const Icon(
                                                    Icons.search,
                                                  ),
                                                  fillColor: const Color(
                                                    0xffD3E8FE,
                                                  ),
                                                  filled: true,
                                                ),
                                                onChanged: (query) =>
                                                    _filterUsers(
                                                      query,
                                                      userDemands,
                                                    ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                        left: 40.0,
                                      ),
                                      child: SizedBox(
                                        child: DemandsListScreen(
                                          demandscollection: _filteredUsers,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 20,
          right: 20,
          child: FloatingActionButton(
            onPressed: () {
              setState(() {
                isLoadingDemands = true;
              });
              fetchUserDemands();
            },
            backgroundColor: ColorManager.vanillaPrimary,
            child: const Icon(Icons.refresh, color: Colors.white),
          ),
        ),
      ],
    );
  }

  SizedBox demands_dashboard_details(
    List<_ChartData> chartUserData,
    String requestingUserName,
    String requestingUserDataId,
    String formattedDate,
    String formattedTime,
    int totalDemands,
    List<Map<String, dynamic>> userCollection,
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
                    "Demands",
                    style: GoogleFonts.raleway(
                      textStyle: const TextStyle(fontSize: 20),
                    ),
                  ),
                ),
                Center(
                  child: SizedBox(
                    width: 310,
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
                  width: 500,
                  height: 300,
                  child: chartUserData.isEmpty
                      ? isLoadingDemands
                            ? const Center(child: CircularProgressIndicator())
                            : const Center(
                                child: Text(
                                  "No demands added",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.grey,
                                  ),
                                ),
                              )
                      : SfCartesianChart(
                          title: ChartTitle(
                            text:
                                "Demands Added - ${_userTimeFrames[_selectedUserTimeFrame]}",
                          ),
                          primaryYAxis: const NumericAxis(
                            title: AxisTitle(
                              text: "Number of Demands",
                            ), // Y-axis represents the demand count
                          ),
                          primaryXAxis: CategoryAxis(
                            title: AxisTitle(
                              text: _selectedUserTimeFrame == 0
                                  ? "Hour"
                                  : "Date", // X-axis represents time
                            ),
                          ),
                          series: <ColumnSeries<_ChartData, String>>[
                            // Change from BarSeries to ColumnSeries
                            ColumnSeries<_ChartData, String>(
                              dataSource: chartUserData,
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
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Latest Demands",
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
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(IconlyLight.profile),
                            const SizedBox(width: 8),
                            Text(
                              requestingUserName,
                              style: GoogleFonts.raleway(),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 60.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(IconlyLight.paper),
                            const SizedBox(width: 8),
                            Text(
                              requestingUserDataId,
                              style: GoogleFonts.raleway(),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 60.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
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
                          mainAxisAlignment: MainAxisAlignment.center,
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
                    "Total demands",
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
                          IconlyLight.profile,
                          size: 80,
                          color: Colors.black54,
                        ),
                        const SizedBox(height: 20),
                        Text(
                          totalDemands.toString(),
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
                    "Demands",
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
                  child: chartUserData.isEmpty
                      ? isLoadingDemands
                            ? const Center(child: CircularProgressIndicator())
                            : const Center(
                                child: Text(
                                  "No demands added",
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: Colors.grey,
                                  ),
                                ),
                              )
                      : SfCartesianChart(
                          title: ChartTitle(
                            text:
                                "Demands Added - ${_userTimeFrames[_selectedUserTimeFrame]}",
                          ),
                          primaryYAxis: const NumericAxis(
                            title: AxisTitle(
                              text: "Number of Demands",
                            ), // Y-axis represents the demand count
                          ),
                          primaryXAxis: CategoryAxis(
                            title: AxisTitle(
                              text: _selectedUserTimeFrame == 0
                                  ? "Hour"
                                  : "Date", // X-axis represents time
                            ),
                          ),
                          series: <ColumnSeries<_ChartData, String>>[
                            // Change from BarSeries to ColumnSeries
                            ColumnSeries<_ChartData, String>(
                              dataSource: chartUserData,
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
                    "Latest Demands",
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
                            Text(
                              requestingUserName,
                              style: GoogleFonts.raleway(),
                            ),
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
                            Text(
                              requestingUserDataId,
                              style: GoogleFonts.raleway(),
                            ),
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
                    "Total demands",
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
            ),
          ],
        ),
      );
    }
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
        _filterDemandsByDateRange(); // Apply filtering
      });
    }
  }

  // Function to filter demands based on selected date range
  void _filterDemandsByDateRange() {
    if (_selectedRange == null) {
      _filteredUsers = userDemands;
      return;
    }

    DateTime start = _selectedRange!.start;
    DateTime end = _selectedRange!.end.add(
      const Duration(hours: 23, minutes: 59, seconds: 59),
    ); // Extend end to full day

    _filteredUsers = userDemands.map((userData) {
      var filteredUsers = (userData['users'] as List).map((user) {
        var filteredDemands = (user['demands'] as List).where((demand) {
          DateTime demandTimeStamp;

          if (demand['timeStamp'] is DateTime) {
            demandTimeStamp = demand['timeStamp'];
          } else if (demand['timeStamp'] is Timestamp) {
            demandTimeStamp = demand['timeStamp'].toDate();
          } else {
            print("Invalid timeStamp format: ${demand['timeStamp']}");
            return false;
          }

          return demandTimeStamp.isAfter(start) &&
              demandTimeStamp.isBefore(end);
        }).toList();

        return {...user as Map<String, dynamic>, 'demands': filteredDemands};
      }).toList();

      return {...userData, 'users': filteredUsers};
    }).toList();

    setState(() {}); // Refresh UI
  }

  // void _resetDateRange() {
  //   setState(() {
  //     _selectedRange = null;
  //   });
  // }

  // void _filterUsers(String query, List<Map<String, dynamic>> userCollection) {
  //   setState(() {
  //     _searchQuery = query.toLowerCase();
  //     _filteredUsers = userCollection
  //         .where((user) =>
  //             user['requestingUserName']
  //                 .toString()
  //                 .toLowerCase()
  //                 .contains(query) ||
  //             user['requestedUserName']
  //                 .toString()
  //                 .toLowerCase()
  //                 .contains(query))
  //         .toList();
  //   });
  // }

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
