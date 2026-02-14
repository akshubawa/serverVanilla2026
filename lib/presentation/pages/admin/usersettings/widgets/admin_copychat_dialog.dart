import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/update_admin_user.dart';

class AdminCopyChatDialog extends ConsumerStatefulWidget {
  const AdminCopyChatDialog(
    this.userName,
    this.pageName, {
    super.key,
    required this.onCopy,
  });
  final String userName;
  final String pageName;
  final Function onCopy;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AdminCopyChatDialogState();
}

class _AdminCopyChatDialogState extends ConsumerState<AdminCopyChatDialog> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: SizedBox(
        width: 300,
        height: 200,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text("This will copy the chats of"),
            Text("${widget.userName} to ${widget.pageName}"),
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
                    text: "Add",
                    onPressed: () async {
                      setState(() {
                        isLoading = true;
                      });
                      widget.onCopy();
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
