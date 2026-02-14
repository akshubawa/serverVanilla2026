import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';

class AdminUserNameDrawer extends StatefulWidget {
  final double screenHeight;
  final AsyncValue<List<Map<String, dynamic>>> allUsers;
  final Function(String userId, List<Map<String, dynamic>> data) onUserSelect;
  final Function onEmailSortTap;
  final Function onTimeSortTap;
  // final Function(String query) onSearchChanged;
  final Function(String userId, String email) onEditUserTap;

  final bool isSortEmailAsecdend;
  final bool isSortTimeAsecdend;
  final String currentSort;
  final String selectedUserId;

  const AdminUserNameDrawer({
    super.key,
    required this.screenHeight,
    required this.allUsers,
    required this.onUserSelect,
    required this.onEmailSortTap,
    required this.onTimeSortTap,
    // required this.onSearchChanged,
    required this.onEditUserTap,
    required this.isSortEmailAsecdend,
    required this.isSortTimeAsecdend,
    required this.currentSort,
    required this.selectedUserId,
  });

  @override
  State<AdminUserNameDrawer> createState() => _AdminUserNameDrawerState();
}

class _AdminUserNameDrawerState extends State<AdminUserNameDrawer> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        height: widget.screenHeight,
        width: 400,
        decoration: const BoxDecoration(
          shape: BoxShape.rectangle,
          color: ColorManager.vanillaPrimary,
        ),
        child: widget.allUsers.when(
          data: (data) {
            List<Map<String, dynamic>> sortedData = List.from(data);

            if (_searchQuery.isNotEmpty) {
              sortedData = sortedData.where((user) {
                final email = user['email']?.toLowerCase() ?? '';
                return email.contains(_searchQuery);
              }).toList();
            }

            if (widget.currentSort == "email") {
              sortedData.sort(
                (a, b) => widget.isSortEmailAsecdend
                    ? a['email'].compareTo(b['email'])
                    : b['email'].compareTo(a['email']),
              );
            } else {
              sortedData.sort(
                (a, b) => widget.isSortTimeAsecdend
                    ? a['timeStamp'].compareTo(b['timeStamp'])
                    : b['timeStamp'].compareTo(a['timeStamp']),
              );
            }

            List<Map<String, dynamic>> userNames = sortedData.map((user) {
              final userId = user['userId'];
              final email = user['email'];
              return {'userId': userId, 'email': email};
            }).toList();

            if (widget.selectedUserId.isEmpty && userNames.isNotEmpty) {
              widget.onUserSelect(userNames[0]['userId']!, data);
            }

            return Column(
              children: [
                const SizedBox(height: 30),
                const Icon(
                  IconlyLight.profile,
                  color: ColorManager.vanillaSecondry,
                  size: 60,
                ),
                Text(
                  userNames.length.toString(),
                  style: const TextStyle(
                    color: ColorManager.vanillaSecondry,
                    fontSize: 20,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (query) {
                      setState(() {
                        _searchQuery = query.toLowerCase();
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Search by email',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 16.0),
                          child: Icon(
                            widget.currentSort == 'email'
                                ? IconlyBold.message
                                : IconlyLight.message,
                            color: Colors.white,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(left: 8.0),
                          child: InkWell(
                            onTap: () => widget.onEmailSortTap(),
                            child: const Text(
                              "Email",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                        Icon(
                          widget.isSortEmailAsecdend
                              ? IconlyLight.arrowUp
                              : IconlyLight.arrowDown,
                          color: Colors.white,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: Icon(
                            widget.currentSort == 'timestamp'
                                ? IconlyBold.timeCircle
                                : IconlyLight.timeCircle,
                            color: Colors.white,
                          ),
                        ),
                        InkWell(
                          onTap: () => widget.onTimeSortTap(),
                          child: const Text(
                            "Time",
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                        Icon(
                          widget.isSortTimeAsecdend
                              ? IconlyLight.arrowUp
                              : IconlyLight.arrowDown,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: widget.screenHeight - 250,
                  child: ListView.builder(
                    itemCount: userNames.length,
                    shrinkWrap: true,
                    scrollDirection: Axis.vertical,
                    itemBuilder: (context, index) {
                      final userMap = userNames[index];
                      final userId = userMap['userId'];
                      final email = userMap['email'];

                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: InkWell(
                          onTap: () => widget.onUserSelect(userId!, data),
                          child: Container(
                            decoration: BoxDecoration(
                              color: widget.selectedUserId == userId
                                  ? Colors.white
                                  : Colors.transparent,
                              border: Border.all(
                                color: Colors.white,
                                width: 0.5,
                              ),
                              borderRadius: const BorderRadius.all(
                                Radius.circular(20),
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  SizedBox(
                                    width: 260,
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Email: $email",
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color:
                                                widget.selectedUserId == userId
                                                ? Colors.black
                                                : Colors.white,
                                          ),
                                        ),
                                        Text(
                                          "UserId: $userId",
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color:
                                                widget.selectedUserId == userId
                                                ? Colors.black
                                                : Colors.white,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () =>
                                        widget.onEditUserTap(userId!, email!),
                                    child: Icon(
                                      IconlyLight.edit,
                                      color: widget.selectedUserId == userId
                                          ? Colors.black
                                          : Colors.white,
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
              ],
            );
          },
          error: (error, stackTrace) => Text('Error: $error $stackTrace'),
          loading: () => const Center(child: CircularProgressIndicator()),
        ),
      ),
    );
  }
}
