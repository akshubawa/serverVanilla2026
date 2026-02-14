import 'package:flutter/material.dart';
import 'package:servervanilla2026/config/assets/toast.dart';

class AddCategoryDialog extends StatefulWidget {
  final bool isMasterProduct; // true = Master Product, false = Category
  final Function(String, String) onCategoryAdded;

  const AddCategoryDialog({
    super.key,
    required this.isMasterProduct,
    required this.onCategoryAdded,
  });

  @override
  _AddCategoryDialogState createState() => _AddCategoryDialogState();
}

class _AddCategoryDialogState extends State<AddCategoryDialog> {
  final TextEditingController _collectionController = TextEditingController();
  final TextEditingController _categoryController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        widget.isMasterProduct ? "Add Master Product" : "Add Category",
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (widget.isMasterProduct)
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

            if (widget.isMasterProduct && collectionName.isEmpty) {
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
