import 'package:flutter/material.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/admin/master_list/firebase_master_products.dart';
import 'package:servervanilla2026/data/firebase/admin/master_list/firebase_master_services.dart';

class EditServiceCategoryDialog extends StatefulWidget {
  final String masterCollection;
  final String categoryId;
  final String currentCategoryName;
  final Function(String) onCategoryUpdated;

  const EditServiceCategoryDialog({
    super.key,
    required this.masterCollection,
    required this.categoryId,
    required this.currentCategoryName,
    required this.onCategoryUpdated,
  });

  @override
  _EditServiceCategoryDialogState createState() =>
      _EditServiceCategoryDialogState();
}

class _EditServiceCategoryDialogState extends State<EditServiceCategoryDialog> {
  final TextEditingController _categoryNameController = TextEditingController();
  bool _isUpdating = false;

  @override
  void initState() {
    super.initState();
    _categoryNameController.text = widget.currentCategoryName;
  }

  Future<void> _updateCategory() async {
    setState(() {
      _isUpdating = true;
    });

    try {
      await FirebaseAdminMasterServices.updateCategory(
        masterCollection: widget.masterCollection,
        categoryId: widget.categoryId,
        newCategoryName: _categoryNameController.text,
      );
      widget.onCategoryUpdated(_categoryNameController.text);

      CustomToast.successToast(context, "Category updated successfully", "");

      Navigator.pop(context);
    } catch (e) {
      CustomToast.failureToast(context, "Update failed", e.toString());
    }

    setState(() {
      _isUpdating = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text("Edit Category"),
      content: TextField(
        controller: _categoryNameController,
        decoration: const InputDecoration(
          labelText: "Category Name",
          border: OutlineInputBorder(),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: _isUpdating ? null : _updateCategory,
          child: _isUpdating
              ? const CircularProgressIndicator()
              : const Text("Update"),
        ),
      ],
    );
  }
}
