import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/delete_user_dialog.dart';

class DeleteChat extends ConsumerStatefulWidget {
  const DeleteChat({
    super.key,
    required this.chatUsername,
    required this.onAdd,
    required this.userDataId,
    required this.pageId,
  });

  final String chatUsername;
  final String userDataId;
  final String pageId;
  final Function onAdd;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _DeleteChatState();
}

class _DeleteChatState extends ConsumerState<DeleteChat> {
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
              "This will delete the ${widget.chatUsername} chat",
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
                        print(widget.userDataId);
                        print(widget.pageId);

                        await NewFirebaseChats.deletePageForUser(
                          chatUserId: widget.userDataId,
                          pageDocumentId: widget.pageId,
                        );
                        widget.onAdd();
                        CustomToast.successToast(
                          context,
                          "Succesfully deleted ${widget.chatUsername}",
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
