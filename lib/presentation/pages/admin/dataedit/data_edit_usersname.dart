import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dropdown_search/dropdown_search.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/presentation/pages/admin/dataedit/widgets/edit_userid_userdata.dart';

class DataEditUsersNamePage extends ConsumerStatefulWidget {
  const DataEditUsersNamePage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _DataEditUsersNamePageState();
}

class _DataEditUsersNamePageState extends ConsumerState<DataEditUsersNamePage> {
  List<Map<String, dynamic>> userDataDetails = [];
  List<String> userNames = [];
  List<String> userIds = [];
  List<Map<String, dynamic>> userDataSelected = [];
  String doesEmailExsist = "Select UserId to check";

  String selectedUserId2 = "Not selected";
  String selectedUserDataUserName = "Not selected";
  final ScrollController _scrollController2 = ScrollController();
  bool _showUpArrow2 = false;
  bool _showDownArrow2 = true;

  void _scrollDown2() {
    _scrollController2.animateTo(
      _scrollController2.offset + 100,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void _scrollUp2() {
    _scrollController2.animateTo(
      _scrollController2.offset - 100,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void _scrollListener2() {
    setState(() {
      _showUpArrow2 = _scrollController2.offset > 0;

      _showDownArrow2 =
          _scrollController2.offset <
          _scrollController2.position.maxScrollExtent;
    });
  }

  final FocusNode _focusNode = FocusNode();

  bool sortByEmailAsc = true;
  bool sortByTimestampAsc = true;
  bool isAdmin = false;
  UserData? myUserData;
  @override
  void initState() {
    super.initState();
    checkAdmin();
    _fetchUserData();
    _scrollController2.addListener(_scrollListener2);
  }

  @override
  void dispose() {
    _focusNode.dispose();

    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _fetchUserData() async {
    try {
      CollectionReference userDataCollection = FirebaseFirestore.instance
          .collection('userData');
      QuerySnapshot querySnapshot = await userDataCollection.get();

      setState(() {
        userDataDetails = querySnapshot.docs.map((doc) {
          final data = doc.data() as Map<String, dynamic>;
          return {
            'userId': data['userId'],
            'userName': data['userName'],
            'userDataId': data['userDataId'],
          };
        }).toList();

        userNames = userDataDetails
            .map((user) => user['userName'] as String)
            .toList();
      });
    } catch (e) {
      print('Error fetching user data: $e');
    }
  }

  String selectedUserId = "";

  Future<void> checkAdmin() async {
    bool isAdminNew = await ref.read(
      checkAdminUserProvider(
        userId: FirebaseAuth.instance.currentUser!.uid,
      ).future,
    );

    await ref.read(setIsAdminProvider(isAdmin: isAdminNew).future);
    isAdmin = await ref.read(getIsAdminProvider);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    if (!isAdmin) {
      return Scaffold(
        body: Center(child: Text("You don't have access to this page")),
      );
    } else {
      return Scaffold(
        body: SingleChildScrollView(
          primary: true,
          child: SizedBox(
            width: screenWidth,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: screenHeight,
                  width: 400,
                  decoration: const BoxDecoration(shape: BoxShape.rectangle),
                  child: Stack(
                    children: [
                      Column(
                        children: [
                          SizedBox(height: 40),
                          Center(
                            child: Text(
                              "UserData Collection",
                              style: TextStyle(
                                fontSize: 24,
                                color: Colors.black,
                              ),
                            ),
                          ),
                          SizedBox(height: 40),
                          DropdownSearch<String>(
                            popupProps: PopupProps.menu(
                              showSearchBox: true,
                              searchFieldProps: TextFieldProps(),
                              showSelectedItems: true,
                            ),
                            items: userNames,
                            dropdownDecoratorProps: DropDownDecoratorProps(
                              dropdownSearchDecoration: InputDecoration(
                                labelText: "Select a Username",
                                hintText: "Search user",
                              ),
                            ),
                            onChanged: (selectedName) async {
                              setState(() {
                                selectedUserId2 = "Not selected";
                                userIds.clear();
                                selectedUserDataUserName = selectedName!;

                                final something = userDataDetails
                                    .where(
                                      (user) =>
                                          user['userName'] == selectedName,
                                    )
                                    .toList();

                                userIds = something
                                    .map((user) => user['userId'] as String)
                                    .toList();

                                setState(() {});
                              });
                            },
                            selectedItem: selectedUserDataUserName,
                          ),
                          SizedBox(height: 20),
                          DropdownSearch<String>(
                            popupProps: PopupProps.menu(
                              showSearchBox: true,
                              searchFieldProps: TextFieldProps(),
                              showSelectedItems: true,
                            ),
                            items: userIds,
                            dropdownDecoratorProps: DropDownDecoratorProps(
                              dropdownSearchDecoration: InputDecoration(
                                labelText: "Select a User ID",
                                hintText: "Search user ID",
                              ),
                            ),
                            onChanged: (selectedId) {
                              userDataSelected = userDataDetails
                                  .where(
                                    (user) =>
                                        user['userName'] ==
                                            selectedUserDataUserName &&
                                        user['userId'] == selectedId,
                                  )
                                  .toList();

                              setState(() {
                                selectedUserId2 = selectedId!;
                              });
                            },
                            selectedItem: selectedUserId2,
                          ),
                          SizedBox(height: 80),
                          SizedBox(height: 40),
                          if (selectedUserDataUserName == "Not selected" ||
                              selectedUserId2 == "Not selected")
                            Center(
                              child: Text(
                                "Select an Username and userId to proceed",
                              ),
                            ),
                          if (selectedUserDataUserName != "Not selected" &&
                              selectedUserId2 != "Not selected")
                            SizedBox(
                              height: screenHeight - 386 - 122,
                              child: SingleChildScrollView(
                                controller: _scrollController2,
                                child: ListView.builder(
                                  itemCount: userDataSelected.length,
                                  shrinkWrap: true,
                                  itemBuilder: (context, index) {
                                    final userMap = userDataSelected[index];
                                    final userId = userMap['userId'];
                                    final userDataId = userMap['userDataId'];
                                    final userName = userMap['userName'];

                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8.0,
                                      ),
                                      child: InkWell(
                                        onTap: () async {},
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: selectedUserId == userId
                                                ? Colors.white
                                                : Colors.transparent,
                                            border: Border.all(
                                              color: Colors.white,
                                              width: 0.5,
                                            ),
                                            borderRadius:
                                                const BorderRadius.all(
                                                  Radius.circular(20),
                                                ),
                                          ),
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  "UserName: $userName\nUserDataId: $userDataId \nUserId : $userId",
                                                  style: TextStyle(
                                                    color:
                                                        selectedUserId == userId
                                                        ? Colors.black
                                                        : Colors.black,
                                                  ),
                                                ),
                                                InkWell(
                                                  onTap: () {
                                                    showDialog(
                                                      context: context,
                                                      builder: (context) {
                                                        return EditUserIdUserData(
                                                          userName: userName,
                                                          dataEditUserDataId:
                                                              userDataId,
                                                          onEdit: (userDataId, userId) {
                                                            int index = userIds
                                                                .indexOf(
                                                                  selectedUserId2,
                                                                );

                                                            if (index != -1) {
                                                              userIds[index] =
                                                                  userId;
                                                            }
                                                            selectedUserId2 =
                                                                userId;
                                                            setState(() {
                                                              for (var userData
                                                                  in userDataSelected) {
                                                                if (userData['userDataId'] ==
                                                                    userDataId) {
                                                                  userData['userId'] =
                                                                      userId;
                                                                  break;
                                                                }
                                                              }
                                                            });
                                                          },
                                                        );
                                                      },
                                                    );
                                                  },
                                                  child: Icon(
                                                    IconlyLight.edit,
                                                    color: Colors.red,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                        ],
                      ),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (_showUpArrow2)
                                IconButton(
                                  icon: Icon(IconlyLight.arrowUpCircle),
                                  onPressed: _scrollUp2,
                                  tooltip: 'Arrow Up',
                                ),
                              if (_showDownArrow2)
                                IconButton(
                                  icon: Icon(IconlyLight.arrowDownCircle),
                                  onPressed: _scrollDown2,
                                  tooltip: 'Arrow Down',
                                ),
                              SizedBox(height: 10),
                              IconButton(
                                icon: Icon(Icons.refresh),
                                onPressed: () {
                                  setState(() {
                                    selectedUserDataUserName = "Not selected";
                                    selectedUserId2 = "Not selected";
                                    userIds.clear();
                                  });
                                },
                                tooltip: 'Refresh',
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }
  }

  final ScrollController _scrollController = ScrollController();
  bool _showUpArrow = false;
  bool _showDownArrow = true;

  void _scrollUp() {
    _scrollController.animateTo(
      _scrollController.offset - 100,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  void _scrollListener() {
    setState(() {
      _showUpArrow = _scrollController.offset > 0;

      _showDownArrow =
          _scrollController.offset < _scrollController.position.maxScrollExtent;
    });
  }

  void _scrollDown() {
    _scrollController.animateTo(
      _scrollController.offset + 100,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }
}
