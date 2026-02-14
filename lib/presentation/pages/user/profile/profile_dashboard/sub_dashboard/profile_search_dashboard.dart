import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:servervanilla2026/domain/providers/admin/admin_provider/firebase_admin.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_dashboard/widget/list_searchadmin.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class ProfileSearchDashboard extends ConsumerStatefulWidget {
  const ProfileSearchDashboard({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
    required this.userNamesList,
  });

  final double screenWidth;
  final double screenHeight;
  final List<String> userNamesList;
  @override
  ConsumerState<ProfileSearchDashboard> createState() =>
      _ProfileSearchDashboardState();
}

class _ProfileSearchDashboardState
    extends ConsumerState<ProfileSearchDashboard> {
  List<DateTime> timestamps = [];
  List<_ChartData> chartSearchData = [];
  String _searchQuery = '';
  final List<String> _searchesTimeFrames = [
    "Today",
    "Week",
    "Month",
    "All Time",
  ];
  int _selectedSearchesTimeFrame = 0;
  List<DocumentSnapshot<Object?>> _filteredSearches = [];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final allSearches = ref.watch(
      streamUserSearchProvider(userDataList: widget.userNamesList),
    );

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
                            "Searches",
                            style: GoogleFonts.raleway(
                              textStyle: const TextStyle(fontSize: 32),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 32.0),
                          child: Text(
                            "Showing all data",
                            style: GoogleFonts.raleway(
                              textStyle: const TextStyle(fontSize: 14),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 32.0),
                      child: InkWell(
                        onTap: () {},
                        child: const Icon(IconlyLight.calendar),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 30),
                allSearches.when(
                  data: (searchesCollection) {
                    if (searchesCollection.isEmpty) {
                      return search_dashboard_details(
                        chartSearchData,
                        "None",
                        "0",
                      );
                    }
                    timestamps = searchesCollection.map<DateTime>((user) {
                      Timestamp firebaseTimestamp = user['timeStamp'];
                      return firebaseTimestamp.toDate();
                    }).toList();

                    String mostSearched = getMostRepeatedSearchedUser(
                      searchesCollection,
                    );

                    _filteredSearches = _searchQuery.isEmpty
                        ? searchesCollection
                        : _filteredSearches;

                    chartSearchData = getFilteredChartSearchData();
                    setState(() {});

                    DateTime dateTime = searchesCollection.first["timeStamp"]
                        .toDate();

                    String formattedDate = getTimestamp(dateTime);
                    String formattedTime = getTime(dateTime);
                    return Column(
                      children: [
                        search_dashboard_details(
                          chartSearchData,
                          mostSearched,
                          searchesCollection.length.toString(),
                        ),
                        Column(
                          children: [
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Padding(
                                          padding: EdgeInsets.all(32.0),
                                          child: Text(
                                            "Recent Searches",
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
                                                hintText: 'Search ...',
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
                                                    searchesCollection,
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        const Padding(
                                          padding: EdgeInsets.all(32.0),
                                          child: Text(
                                            "Recent Searches",
                                            style: TextStyle(fontSize: 32),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 500,
                                          child: Padding(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 64.0,
                                              vertical: 32,
                                            ),
                                            child: TextField(
                                              textAlign: TextAlign.right,
                                              decoration: InputDecoration(
                                                hintText: 'Search ...',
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
                                                    searchesCollection,
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  Padding(
                                    padding: const EdgeInsets.all(32.0),
                                    child: SizedBox(
                                      child: SearchColListScreen(
                                        searchCollection: _filteredSearches,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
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

  SizedBox search_dashboard_details(
    List<_ChartData> chartSearchData,
    String mostSearched,
    String totalSearches,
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
                    "Searches",
                    style: GoogleFonts.raleway(
                      textStyle: const TextStyle(fontSize: 20),
                    ),
                  ),
                ),
                SizedBox(
                  width: widget.screenWidth,
                  height: 40,
                  child: ToggleButtons(
                    isSelected: List.generate(
                      _searchesTimeFrames.length,
                      (index) => index == _selectedSearchesTimeFrame,
                    ),
                    onPressed: (index) {
                      setState(() {
                        _selectedSearchesTimeFrame = index;
                      });
                    },
                    children: _searchesTimeFrames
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
                  width: widget.screenWidth,
                  height: 300,
                  child: chartSearchData.isEmpty
                      ? const Center(
                          child: Text(
                            "No searches added",
                            style: TextStyle(fontSize: 18, color: Colors.grey),
                          ),
                        )
                      : SfCartesianChart(
                          title: ChartTitle(
                            text:
                                "Searches Added - ${_searchesTimeFrames[_selectedSearchesTimeFrame]}",
                          ),
                          primaryYAxis: const NumericAxis(
                            title: AxisTitle(text: "Number of Users"),
                          ),
                          primaryXAxis: CategoryAxis(
                            title: AxisTitle(
                              text: _selectedSearchesTimeFrame == 0
                                  ? "Hour"
                                  : "Date",
                            ),
                          ),
                          series: <ColumnSeries<_ChartData, String>>[
                            ColumnSeries<_ChartData, String>(
                              dataSource: chartSearchData,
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
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Top searches",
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
                          mostSearched,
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
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Total searches",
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
                          IconlyLight.search,
                          size: 80,
                          color: Colors.black54,
                        ),
                        const SizedBox(height: 20),
                        Text(
                          totalSearches,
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
                    "Searches",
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
                      _searchesTimeFrames.length,
                      (index) => index == _selectedSearchesTimeFrame,
                    ),
                    onPressed: (index) {
                      setState(() {
                        _selectedSearchesTimeFrame = index;
                      });
                    },
                    children: _searchesTimeFrames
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
                  child: chartSearchData.isEmpty
                      ? const Center(
                          child: Text(
                            "No searches added",
                            style: TextStyle(fontSize: 18, color: Colors.grey),
                          ),
                        )
                      : SfCartesianChart(
                          title: ChartTitle(
                            text:
                                "Searches Added - ${_searchesTimeFrames[_selectedSearchesTimeFrame]}",
                          ),
                          primaryYAxis: const NumericAxis(
                            title: AxisTitle(text: "Number of Users"),
                          ),
                          primaryXAxis: CategoryAxis(
                            title: AxisTitle(
                              text: _selectedSearchesTimeFrame == 0
                                  ? "Hour"
                                  : "Date",
                            ),
                          ),
                          series: <ColumnSeries<_ChartData, String>>[
                            ColumnSeries<_ChartData, String>(
                              dataSource: chartSearchData,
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
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Top searches",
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
                          mostSearched,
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
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Text(
                    "Total searches",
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
                          IconlyLight.search,
                          size: 80,
                          color: Colors.black54,
                        ),
                        const SizedBox(height: 20),
                        Text(
                          totalSearches,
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

  void _filterUsers(
    String query,
    List<DocumentSnapshot<Object?>> userCollection,
  ) {
    setState(() {
      _searchQuery = query;
      _filteredSearches = userCollection
          .where(
            (user) =>
                user['searchingUser'].toLowerCase().contains(
                  query.toLowerCase(),
                ) ||
                user['searchedUser'].toString().contains(query),
          )
          .toList();
    });
  }

  List<_ChartData> getFilteredChartSearchData() {
    DateTime now = DateTime.now();
    DateTime startDate;

    switch (_selectedSearchesTimeFrame) {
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

      if (_selectedSearchesTimeFrame == 0) {
        formattedDate = DateFormat('HH').format(timestamp);
      } else if (_selectedSearchesTimeFrame == 1 ||
          _selectedSearchesTimeFrame == 2) {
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
}

String getMostRepeatedSearchedUser(List<DocumentSnapshot<Object?>> documents) {
  Map<String, int> searchCount = {};

  for (var document in documents) {
    var searchedUser = document.get('searchedUser');

    if (searchedUser != null) {
      searchCount[searchedUser] = (searchCount[searchedUser] ?? 0) + 1;
    }
  }

  String mostRepeatedUser = '';
  int maxCount = 0;
  searchCount.forEach((user, count) {
    if (count > maxCount) {
      maxCount = count;
      mostRepeatedUser = user;
    }
  });

  return mostRepeatedUser;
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
