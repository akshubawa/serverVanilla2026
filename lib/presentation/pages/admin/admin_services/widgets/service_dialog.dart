import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';

class ServiceDialog extends StatefulWidget {
  final String? initialServiceName;
  final String? initialServiceImage;
  final Function(String ServiceName, String ServiceImage) onSave;
  final bool isEditing;
  final String collectionName;
  final String categoryName;

  const ServiceDialog({
    super.key,
    this.initialServiceName,
    this.initialServiceImage,
    required this.onSave,
    this.isEditing = false,
    required this.collectionName,
    required this.categoryName,
  });

  @override
  _ServiceDialogState createState() => _ServiceDialogState();
}

class _ServiceDialogState extends State<ServiceDialog> {
  final TextEditingController _serviceNameController = TextEditingController();
  Uint8List? _fileBytes;
  String? _fileName;
  String? _uploadedImageUrl;

  @override
  void initState() {
    super.initState();
    if (widget.isEditing) {
      _serviceNameController.text = widget.initialServiceName ?? '';
      _uploadedImageUrl = widget.initialServiceImage;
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
      String filePath = "services/$croppedCollection/$categoryFolder/$fileName";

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
        .replaceAll(RegExp(r'services?', caseSensitive: false), '')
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
            controller: _serviceNameController,
            decoration: InputDecoration(
              labelText: "Service Name",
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
              _serviceNameController.text.trim(),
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
