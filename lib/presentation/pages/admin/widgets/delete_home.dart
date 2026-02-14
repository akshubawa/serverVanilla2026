import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/delete_username_dialog.dart';

class DeleteHome extends ConsumerStatefulWidget {
  const DeleteHome({
    super.key,
    required this.selectedUser,
    required this.deleteFromHome,
    this.isToggle = false,
  });

  final VoidCallback deleteFromHome;
  final String selectedUser;
  final bool isToggle;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _DeleteHomeState();
}

class _DeleteHomeState extends ConsumerState<DeleteHome> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: 300,
        height: 240,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.0),
          boxShadow: [
            BoxShadow(
              offset: const Offset(12, 26),
              blurRadius: 50,
              spreadRadius: 0,
              color: Colors.grey.withOpacity(.1),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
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
              "This will delete the ${widget.selectedUser} ${widget.isToggle ? "toggle" : "bot"} ",
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 12,
                fontWeight: FontWeight.w300,
              ),
            ),
            const SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SimpleBtn1(text: "Delete", onPressed: widget.deleteFromHome),
                SimpleBtn1(
                  text: "Cancel",
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  invertedColors: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
