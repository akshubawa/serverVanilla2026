// add_page_dialog.dart

import 'package:flutter/material.dart';

class AddAdminRouteDialog extends StatefulWidget {
  AddAdminRouteDialog({
    Key? key,
    required this.fetch,
    this.isSubPage = false,
    this.isUrl = false,
  }) : super(key: key);
  final Function(String pageName, String pageId, String buttonText,
      bool isEnglish, bool isHindi) fetch;
  final bool isUrl;
  final bool isSubPage;

  @override
  State<AddAdminRouteDialog> createState() => _AddAdminRouteDialogState();
}

class _AddAdminRouteDialogState extends State<AddAdminRouteDialog> {
  final TextEditingController _pageNameController = TextEditingController();
  final TextEditingController _buttonTextController = TextEditingController();
  final TextEditingController _pageIdController = TextEditingController();

  bool isEnglish = true;
  bool isHindi = true;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text('Add'),
      content: SizedBox(
        height: 200,
        child: Column(
          children: [
            TextField(
              controller: _pageNameController,
              decoration: InputDecoration(hintText: "Enter name"),
            ),
            if (widget.isUrl)
              TextField(
                controller: _buttonTextController,
                decoration: InputDecoration(hintText: "Enter button name"),
              ),
            if (!widget.isUrl)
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

            String buttonText = _buttonTextController.text.trim();

            if (pageName.isNotEmpty) {
              await widget.fetch(
                  pageName, pageId, buttonText, isEnglish, isHindi);
              // await addPage(pageName: pageName);
              Navigator.of(context).pop();
            } else {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Name cannot be empty')),
              );
            }
          },
          child: Text('Add'),
        ),
      ],
    );
  }
}
