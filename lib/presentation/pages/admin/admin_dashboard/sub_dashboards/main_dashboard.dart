import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:servervanilla2026/domain/providers/chat/chats/chats_provider.dart';
import 'package:servervanilla2026/domain/providers/admin/admin_provider/firebase_admin.dart';
import 'package:servervanilla2026/domain/providers/user/userData/userdata_provider.dart';
import 'package:servervanilla2026/domain/providers/user/users/firebase_users.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_dashboard/widget/list_adminuser.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class MainDashboard extends ConsumerStatefulWidget {
  const MainDashboard({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });

  final double screenWidth;
  final double screenHeight;

  @override
  ConsumerState<MainDashboard> createState() => _MainDashboardState();
}

class _MainDashboardState extends ConsumerState<MainDashboard> {
  List<DateTime> userTimestamps = [];
  final List<String> _userTimeFrames = ["Today", "Week", "Month", "All Time"];
  int _selectedUserTimeFrame = 0;

  List<DateTime> searchesTimestamps = [];
  final List<String> _searchesTimeFrames = [
    "Today",
    "Week",
    "Month",
    "All Time",
  ];
  int _selectedSearchesTimeFrame = 0;

  List<DateTime> userNametimestamps = [];
  final List<String> _userDataTimeFrames = [
    "Today",
    "Week",
    "Month",
    "All Time",
  ];
  int _selectedUserDataTimeFrame = 0;

  List<DateTime> chatsTimestamps = [];
  final List<String> _chatsTimeFrames = ["Today", "Week", "Month", "All Time"];
  int _selectedUserChatsTimeFrame = 0;

  List<_ChartData> chartUserData = [];
  List<_ChartData> chartSearchData = [];
  List<_ChartData> chartuserData = [];
  List<_ChartData> chartChats = [];

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final allUsers = ref.watch(streamAllUsersProvider);
    final search = ref.watch(streamSearchProvider);
    final allUserData = ref.watch(streamAllUsersDataProvider);
    final allChats = ref.watch(streamAllChatsProvider);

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
                            "Dashboard",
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
                allUsers.when(
                  data: (userCollection) {
                    userCollection.sort(
                      (a, b) => false
                          ? a['timeStamp'].compareTo(b['timeStamp'])
                          : b['timeStamp'].compareTo(a['timeStamp']),
                    );
                    userTimestamps = userCollection.map<DateTime>((user) {
                      Timestamp firebaseTimestamp = user['timeStamp'];
                      return firebaseTimestamp.toDate();
                    }).toList();
                    setState(() {});

                    String email = userCollection.first["email"];
                    String phone = userCollection.first["phoneNumber"]
                        .toString();
                    DateTime dateTime = userCollection.first["timeStamp"]
                        .toDate();

                    String formattedDate = getTimestamp(dateTime);
                    String formattedTime = getTime(dateTime);
                    chartUserData = getFilteredChartData();
                    return user_dashboard_details(
                      chartUserData,
                      email,
                      phone,
                      formattedDate,
                      formattedTime,
                      userCollection,
                    );
                  },
                  error: (error, stackTrace) =>
                      Text('Error: $error $stackTrace'),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                ),
                const SizedBox(height: 40),
                search.when(
                  data: (searches) {
                    searchesTimestamps = searches.map<DateTime>((user) {
                      Timestamp firebaseTimestamp = user['timeStamp'];
                      return firebaseTimestamp.toDate();
                    }).toList();

                    String mostSearched = getMostRepeatedSearchedUser(searches);

                    DateTime dateTime = searches.first["timeStamp"].toDate();

                    String formattedDate = getTimestamp(dateTime);
                    String formattedTime = getTime(dateTime);
                    chartSearchData = getFilteredChartSearchData();
                    return search_dashboard_details(
                      chartSearchData,
                      mostSearched,
                      searches,
                    );
                  },
                  error: (error, stackTrace) =>
                      Text('Error: $error $stackTrace'),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                ),
                const SizedBox(height: 40),
                allUserData.when(
                  data: (allUserData) {
                    allUserData.sort((a, b) {
                      Timestamp? timeStampA = a['timeStamp'] as Timestamp?;
                      Timestamp? timeStampB = b['timeStamp'] as Timestamp?;

                      DateTime dateA = timeStampA?.toDate() ?? DateTime(1970);
                      DateTime dateB = timeStampB?.toDate() ?? DateTime(1970);

                      return false
                          ? dateA.compareTo(dateB)
                          : dateB.compareTo(dateA);
                    });

                    userNametimestamps = allUserData.map<DateTime>((user) {
                      Timestamp? firebaseTimestamp =
                          user['timeStamp'] as Timestamp?;
                      return firebaseTimestamp?.toDate() ?? DateTime(1970);
                    }).toList();

                    String userName =
                        allUserData.first["userName"] ?? "Unknown User";

                    Timestamp? firstTimestamp =
                        allUserData.first["timeStamp"] as Timestamp?;
                    DateTime dateTime =
                        firstTimestamp?.toDate() ?? DateTime(1970);

                    String formattedDate = getTimestamp(dateTime);
                    String formattedTime = getTime(dateTime);
                    chartuserData = getFilteredChartUserData();

                    return userdata_dashboard_details(
                      chartuserData,
                      userName,
                      formattedDate,
                      formattedTime,
                      allUserData,
                    );
                  },
                  error: (error, stackTrace) =>
                      Text('Error: $error $stackTrace'),
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                ),
                const SizedBox(height: 40),
                allChats.when(
                  data: (allChatsLocal) {
                    allChatsLocal.sort((a, b) {
                      var aTimeStamp =
                          a['chatTimeStamp'] ??
                          Timestamp.fromMillisecondsSinceEpoch(0);
                      var bTimeStamp =
                          b['chatTimeStamp'] ??
                          Timestamp.fromMillisecondsSinceEpoch(0);

                      return bTimeStamp.compareTo(aTimeStamp);
                    });

                    chatsTimestamps = allChatsLocal.map<DateTime>((user) {
                      if (user['chatTimeStamp'] != null) {
                        Timestamp? firebaseTimestamp = user['chatTimeStamp'];
                        return firebaseTimestamp!.toDate();
                      } else {
                        return DateTime(1970);
                      }
                    }).toList();

                    String userName = allChatsLocal.first["userName"];
                    String pageName = allChatsLocal.first["latestChat"];

                    DateTime dateTime = allChatsLocal.first["chatTimeStamp"]
                        .toDate();

                    String formattedDate = getTimestamp(dateTime);
                    String formattedTime = getTime(dateTime);
                    chartChats = getFilteredChartChatData();
                    return user_chat_dashboard(
                      chartChats,
                      pageName,
                      userName,
                      formattedDate,
                      formattedTime,
                      allChatsLocal,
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
                            ColumnSeries<_ChartData, String>(
                              dataSource: chartChats,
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

  SizedBox userdata_dashboard_details(
    List<_ChartData> chartuserData,
    String userName,
    String formattedDate,
    String formattedTime,
    List<Map<String, dynamic>> allUserData,
  ) {
    if (widget.screenWidth < 600) {
      return SizedBox(
        width: widget.screenWidth - 100,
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
                    "UserData",
                    style: GoogleFonts.raleway(
                      textStyle: const TextStyle(fontSize: 20),
                    ),
                  ),
                ),
                SizedBox(
                  width: 500,
                  height: 40,
                  child: Center(
                    child: ToggleButtons(
                      isSelected: List.generate(
                        _userDataTimeFrames.length,
                        (index) => index == _selectedUserDataTimeFrame,
                      ),
                      onPressed: (index) {
                        setState(() {
                          _selectedUserDataTimeFrame = index;
                        });
                      },
                      children: _userDataTimeFrames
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
                  child: chartuserData.isEmpty
                      ? const Center(
                          child: Text(
                            "No Username added",
                            style: TextStyle(fontSize: 18, color: Colors.grey),
                          ),
                        )
                      : Center(
                          child: SfCartesianChart(
                            title: ChartTitle(
                              text:
                                  "Username Added - ${_userDataTimeFrames[_selectedUserDataTimeFrame]}",
                            ),
                            primaryYAxis: const NumericAxis(
                              title: AxisTitle(text: "Number of Username"),
                            ),
                            primaryXAxis: CategoryAxis(
                              title: AxisTitle(
                                text: _selectedUserDataTimeFrame == 0
                                    ? "Hour"
                                    : "Date",
                              ),
                            ),
                            series: <ColumnSeries<_ChartData, String>>[
                              ColumnSeries<_ChartData, String>(
                                dataSource: chartuserData,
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
                    "Latest UserName",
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
      );
    } else {
      return SizedBox(
        width: widget.screenWidth,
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
                      textStyle: const TextStyle(fontSize: 20),
                    ),
                  ),
                ),
                SizedBox(
                  width: 500,
                  height: 40,
                  child: ToggleButtons(
                    isSelected: List.generate(
                      _userDataTimeFrames.length,
                      (index) => index == _selectedUserDataTimeFrame,
                    ),
                    onPressed: (index) {
                      setState(() {
                        _selectedUserDataTimeFrame = index;
                      });
                    },
                    children: _userDataTimeFrames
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
                  child: chartuserData.isEmpty
                      ? const Center(
                          child: Text(
                            "No userName added",
                            style: TextStyle(fontSize: 18, color: Colors.grey),
                          ),
                        )
                      : SfCartesianChart(
                          title: ChartTitle(
                            text:
                                "UserName Added - ${_userDataTimeFrames[_selectedUserDataTimeFrame]}",
                          ),
                          primaryYAxis: const NumericAxis(
                            title: AxisTitle(text: "Number of UserName"),
                          ),
                          primaryXAxis: CategoryAxis(
                            title: AxisTitle(
                              text: _selectedUserDataTimeFrame == 0
                                  ? "Hour"
                                  : "Date",
                            ),
                          ),
                          series: <ColumnSeries<_ChartData, String>>[
                            ColumnSeries<_ChartData, String>(
                              dataSource: chartuserData,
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
                    "Latest UserName",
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
      );
    }
  }

  SizedBox search_dashboard_details(
    List<_ChartData> chartSearchData,
    String mostSearched,
    List<DocumentSnapshot<Object?>> searches,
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
                          searches.length.toString(),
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
                          searches.length.toString(),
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

  SizedBox user_dashboard_details(
    List<_ChartData> chartUserData,
    String email,
    String phone,
    String formattedDate,
    String formattedTime,
    List<Map<String, dynamic>> userCollection,
  ) {
    if (widget.screenWidth < 600) {
      return SizedBox(
        width: widget.screenWidth,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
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
                  width: widget.screenWidth - 100,
                  height: 40,
                  child: Center(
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
                  width: widget.screenWidth - 100,
                  height: 300,
                  child: chartUserData.isEmpty
                      ? const Center(
                          child: Text(
                            "No users added",
                            style: TextStyle(fontSize: 18, color: Colors.grey),
                          ),
                        )
                      : Center(
                          child: SfCartesianChart(
                            title: ChartTitle(
                              text:
                                  "Users Added - ${_userTimeFrames[_selectedUserTimeFrame]}",
                            ),
                            primaryYAxis: const NumericAxis(
                              title: AxisTitle(text: "Number of Users"),
                            ),
                            primaryXAxis: CategoryAxis(
                              title: AxisTitle(
                                text: _selectedUserTimeFrame == 0
                                    ? "Hour"
                                    : "Date",
                              ),
                            ),
                            series: <ColumnSeries<_ChartData, String>>[
                              ColumnSeries<_ChartData, String>(
                                dataSource: chartUserData,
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
                      Padding(
                        padding: const EdgeInsets.only(left: 60.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(IconlyLight.profile),
                            const SizedBox(width: 8),
                            Text(email, style: GoogleFonts.raleway()),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 60.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(IconlyLight.call),
                            const SizedBox(width: 8),
                            Text(phone, style: GoogleFonts.raleway()),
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
                    "Total users",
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
                              text: _selectedUserTimeFrame == 0
                                  ? "Hour"
                                  : "Date",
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
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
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
                      Padding(
                        padding: const EdgeInsets.only(left: 60.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(IconlyLight.profile),
                            const SizedBox(width: 8),
                            Text(email, style: GoogleFonts.raleway()),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 60.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            const Icon(IconlyLight.call),
                            const SizedBox(width: 8),
                            Text(phone, style: GoogleFonts.raleway()),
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
                    "Total users",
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

  String getMostRepeatedSearchedUser(
    List<DocumentSnapshot<Object?>> documents,
  ) {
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

  List<_ChartData> getFilteredChartData() {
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

    List<DateTime> filteredTimestamps = userTimestamps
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

    List<DateTime> filteredTimestamps = searchesTimestamps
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

    List<DateTime> filteredTimestamps = userNametimestamps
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

    List<DateTime> filteredTimestamps = chatsTimestamps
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
}

class _ChartData {
  final String time;
  final int count;

  _ChartData(this.time, this.count);
}
