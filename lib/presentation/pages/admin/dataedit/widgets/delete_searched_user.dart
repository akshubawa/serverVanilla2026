import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_search.dart';

import 'package:servervanilla2026/presentation/pages/admin/widgets/delete_username_dialog.dart';

class DeleteSearchedUserName extends ConsumerStatefulWidget {
  const DeleteSearchedUserName({
    super.key,
    required this.searchedUsername,
    required this.onAdd,
    this.isSearchedSection = true,
  });

  final String searchedUsername;
  final Function onAdd;
  final bool isSearchedSection;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _DeleteSearchedUserNameState();
}

class _DeleteSearchedUserNameState
    extends ConsumerState<DeleteSearchedUserName> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: SizedBox(
        width: 300,
        height: 250,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(
              backgroundColor: Colors.red,
              radius: 25,
              child: Icon(IconlyBold.danger, size: 36, color: Colors.white),
            ),
            const SizedBox(height: 15),
            const Text(
              "Are you sure?",
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              textAlign: TextAlign.center,
              "This will delete the ${widget.searchedUsername} details",
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 15),
            if (isLoading) CircularProgressIndicator(),
            if (!isLoading)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SimpleBtn1(
                    text: "Cancel",
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    invertedColors: true,
                  ),
                  SimpleBtn1(
                    text: "Delete",
                    onPressed: () async {
                      setState(() {
                        isLoading = true;
                      });
                      try {
                        if (widget.isSearchedSection) {
                          await FirebaseSearch.deleteSearchesBySearchedUser(
                            widget.searchedUsername,
                          );
                        } else {
                          await FirebaseSearch.deleteSearchesBySearchingUser(
                            searchingUser: widget.searchedUsername,
                          );
                        }
                        widget.onAdd();
                        CustomToast.successToast(
                          context,
                          "Succesfully deleted ${widget.searchedUsername}",
                          "",
                        );
                      } catch (e) {
                        print("an error occured");
                      }
                      Navigator.of(context).pop();
                      setState(() {
                        isLoading = false;
                      });
                    },
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
