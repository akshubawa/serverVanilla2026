import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/data/firebase/admin/routes/firebase_admin_supplyroutes.dart';
import 'package:servervanilla2026/data/firebase/admin/routes/firebase_adminroutes.dart';

class ChangeHomeDialog extends ConsumerStatefulWidget {
  const ChangeHomeDialog({
    super.key,
    required this.newAppHome,
    required this.currentAppHome,
    required this.fetch,
  });

  final String newAppHome;
  final String currentAppHome;
  final Function() fetch;

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _ChangeHomeDialogState();
}

class _ChangeHomeDialogState extends ConsumerState<ChangeHomeDialog> {
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: SizedBox(
        height: 200,
        width: 400,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Current appHome: ${widget.currentAppHome}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 10),
            Text(
              "New appHome: ${widget.newAppHome}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            isLoading
                ? CircularProgressIndicator()
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      ElevatedButton(
                        onPressed: () async {
                          setState(() {
                            isLoading = true;
                          });
                          await FirebaseAdminSupplyRoutes.deleteSubRoutesAndPages();
                          await FirebaseAdminSupplyRoutes.copySubCollections(
                            mainCollection: "routes",
                            sourceDocId: widget.newAppHome,
                            targetDocId: "supplyHome",
                            subCollectionNames: ["subPages", "subRoutes"],
                          );
                          widget.fetch();
                          setState(() {
                            isLoading = false;
                          });
                          Navigator.of(context).pop();
                        },
                        child: const Text("Confirm"),
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                        },
                        child: const Text("Cancel"),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
