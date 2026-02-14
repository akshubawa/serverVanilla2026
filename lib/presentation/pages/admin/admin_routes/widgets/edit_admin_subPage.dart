// add_page_dialog.dart

import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class EditAdminSubPageDialog extends StatefulWidget {
  EditAdminSubPageDialog({
    Key? key,
    required this.fetch,
    required this.pageName,
    required this.pageId,
    required this.isSubPage,
  }) : super(key: key);
  final Function(String pageName, String pageId, bool isEnglish, bool isHindi)
      fetch;

  final String pageName;
  final String pageId;

  final bool isSubPage;

  @override
  State<EditAdminSubPageDialog> createState() => _EditAdminSubPageDialogState();
}

class _EditAdminSubPageDialogState extends State<EditAdminSubPageDialog> {
  final TextEditingController _pageNameController = TextEditingController();
  final TextEditingController _pageIdController = TextEditingController();
  // final TextEditingController _appPageIdController = TextEditingController();
  bool isEnglish = true;
  bool isHindi = true;

  @override
  void initState() {
    super.initState();
    _pageNameController.text = widget.pageName;
    _pageIdController.text = widget.pageId;

    // checkLanguage();
    setState(() {});
  }

  // void checkLanguage() async {
  //   isEnglish = await checkEnglishtDocumentExistence(widget.pageId);
  //   isHindi = await checkHindiDocumentExistence(widget.pageId);
    
  //   setState(() {});
  // }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Edit'),
      content: SizedBox(
        height: 200,
        child: Column(
          children: [
            TextField(
              controller: _pageNameController,
              decoration: InputDecoration(hintText: "Enter name"),
            ),
            TextField(
              controller: _pageIdController,
              decoration: InputDecoration(hintText: "Enter PageId"),
            ),
          
            if (widget.isSubPage)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Checkbox(
                        value: isEnglish,
                        onChanged: (value) {
                          setState(() {
                            isEnglish = value!;
                          });
                        },
                      ),
                      const Text("EN"),
                    ],
                  ),
                  Row(
                    children: [
                      Checkbox(
                        value: isHindi,
                        onChanged: (value) {
                          setState(() {
                            isHindi = value!;
                          });
                        },
                      ),
                      const Text("HI"),
                    ],
                  ),
                ],
              ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.of(context).pop();
          },
          child: Text('Back'),
        ),
        TextButton(
          onPressed: () async {
            String pageName = _pageNameController.text.trim();
            String pageId = _pageIdController.text.trim();

            if (pageName.isNotEmpty && pageId.isNotEmpty) {
              await widget.fetch(pageName, pageId, isEnglish, isHindi);
              Navigator.of(context).pop();
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Cannot be empty')),
              );
            }
          },
          child: Text('Update'),
        ),
      ],
    );
  }

  Future<bool> checkEnglishtDocumentExistence(String documentId) async {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    final List<String> collections = [
      'sitePageMarkets',
      'sitePageServices',
      'sitePageGoods',
    ];

    try {
      for (String collection in collections) {
        final docSnapshot =
            await firestore.collection(collection).doc(documentId).get();
        if (docSnapshot.exists) {
          return true;
        }
      }
    } catch (e) {
      // Handle errors
      print('Error checking document existence: $e');
      throw Exception('Failed to check document existence: $e');
    }

    return false; // Return false if no match is found in any collection
  }

  Future<bool> checkHindiDocumentExistence(String documentId) async {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    final List<String> collections = [
      'sitePageMarketsHI',
      'sitePageServicesHI',
      'sitePageGoodsHI',
    ];

    try {
      for (String collection in collections) {
        final docSnapshot =
            await firestore.collection(collection).doc(documentId).get();
        if (docSnapshot.exists) {
          return true;
        }
      }
    } catch (e) {
      // Handle errors
      print('Error checking document existence: $e');
      throw Exception('Failed to check document existence: $e');
    }

    return false; // Return false if no match is found in any collection
  }
}
