import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';

class ProductDialog extends StatefulWidget {
  final String? initialProductName;
  final String? initialProductImage;
  final Function(String productName, String productImage) onSave;
  final bool isEditing;
  final String collectionName;
  final String categoryName;

  const ProductDialog({
    super.key,
    this.initialProductName,
    this.initialProductImage,
    required this.onSave,
    this.isEditing = false,
    required this.collectionName,
    required this.categoryName,
  });

  @override
  _ProductDialogState createState() => _ProductDialogState();
}

class _ProductDialogState extends State<ProductDialog> {
  final TextEditingController _productNameController = TextEditingController();
  Uint8List? _fileBytes;
  String? _fileName;
  String? _uploadedImageUrl;

  @override
  void initState() {
    super.initState();
    if (widget.isEditing) {
      _productNameController.text = widget.initialProductName ?? '';
      _uploadedImageUrl = widget.initialProductImage;
    }
  }

  Future<void> _uploadImage() async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles();
      if (result != null) {
        _fileBytes = result.files.first.bytes;
        _fileName = result.files.first.name;
        String downloadURL = await _uploadFile(_fileBytes, _fileName);
        setState(() {
          _uploadedImageUrl = downloadURL;
        });
        CustomToast.successToast(context, "Image uploaded successfully", "");
      }
    } catch (e) {
      CustomToast.failureToast(context, "Image upload failed", e.toString());
    }
  }

  Future<String> _uploadFile(Uint8List? fileBytes, String? fileName) async {
    if (fileBytes == null || fileName == null) {
      CustomToast.failureToast(context, "No file selected", "");
      return "";
    }

    try {
      String croppedCollection = getCleanedCollectionName(
        widget.collectionName,
      );
      String categoryFolder = widget.categoryName.toLowerCase();
      String filePath = "products/$croppedCollection/$categoryFolder/$fileName";

      FirebaseStorage storage = FirebaseStorage.instance;
      Reference ref = storage.ref().child(filePath);
      UploadTask uploadTask = ref.putData(fileBytes);
      TaskSnapshot snapshot = await uploadTask.whenComplete(() {});
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      CustomToast.failureToast(context, "File upload failed", e.toString());
      return "";
    }
  }

  String getCleanedCollectionName(String collectionName) {
    return collectionName
        .replaceAll(
          RegExp(r'master', caseSensitive: false),
          '',
        ) // Remove "master"
        .replaceAll(RegExp(r'products?', caseSensitive: false), '')
        .trim()
        .toLowerCase();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.isEditing ? "Edit Product" : "Add Product"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _productNameController,
            decoration: InputDecoration(
              labelText: "Product Name",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 15),
          _uploadedImageUrl != null
              ? Column(
                  children: [
                    Image.network(_uploadedImageUrl!, height: 100, width: 100),
                    const SizedBox(height: 10),
                  ],
                )
              : Container(),
          ElevatedButton.icon(
            onPressed: _uploadImage,
            icon: const Icon(Icons.upload),
            label: const Text("Upload Image"),
            style: ElevatedButton.styleFrom(
              backgroundColor: ColorManager.primaryColor,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        ElevatedButton(
          onPressed: () {
            widget.onSave(
              _productNameController.text.trim(),
              _uploadedImageUrl ?? "",
            );
            CustomToast.successToast(
              context,
              widget.isEditing
                  ? "Product updated successfully"
                  : "Product added successfully",
              "",
            );
            Navigator.pop(context);
          },
          child: Text(widget.isEditing ? "Update" : "Add"),
        ),
      ],
    );
  }
}
