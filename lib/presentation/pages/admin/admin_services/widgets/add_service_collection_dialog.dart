import 'package:flutter/material.dart';
import 'package:servervanilla2026/config/assets/toast.dart';

class AddServiceCategoryDialog extends StatefulWidget {
  final bool isMasterService;
  final Function(String, String) onCategoryAdded;

  const AddServiceCategoryDialog({
    super.key,
    required this.isMasterService,
    required this.onCategoryAdded,
  });

  @override
  _AddServiceCategoryDialogState createState() =>
      _AddServiceCategoryDialogState();
}

class _AddServiceCategoryDialogState extends State<AddServiceCategoryDialog> {
  final TextEditingController _collectionController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.isMasterService ? "Add Master Service" : "Add Category",
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.isMasterService)
            Column(
              children: [
                TextField(
                  controller: _collectionController,
                  decoration: InputDecoration(
                    labelText: "Collection Name",
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 10),
              ],
            ),
          TextField(
            controller: _categoryController,
            decoration: InputDecoration(
              labelText: "Category Name",
              border: OutlineInputBorder(),
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () {
            String collectionName = _collectionController.text.trim();
            String categoryName = _categoryController.text.trim();

            if (widget.isMasterService && collectionName.isEmpty) {
              CustomToast.failureToast(
                context,
                "Collection Name is required!",
                "",
              );

              return;
            }

            if (categoryName.isEmpty) {
              CustomToast.failureToast(
                context,
                "Category Name is required!",
                "",
              );

              return;
            }

            widget.onCategoryAdded(collectionName, categoryName);
            CustomToast.successToast(context, "Successfully Added", "");
            Navigator.pop(context);
          },
          child: Text("Add"),
        ),
      ],
    );
  }
}
