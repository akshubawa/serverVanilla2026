import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_post.dart';
import 'package:servervanilla2026/domain/models/user/posts/post_model.dart';
import 'package:servervanilla2026/domain/providers/user/posts/posts_provider.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/custom_button.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/input_box.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CustomPostDialog extends ConsumerStatefulWidget {
  const CustomPostDialog({
    super.key,
    required this.userName,
    required this.userDataId,
    required this.fetchPosts,
  });
  final String userName;
  final String userDataId;
  final VoidCallback fetchPosts;
  @override
  _CustomPostDialogState createState() => _CustomPostDialogState();
}

class _CustomPostDialogState extends ConsumerState<CustomPostDialog> {
  final TextEditingController textController = TextEditingController();
  bool isVideo = false;
  bool isUploading = false;
  late VideoPlayerController _videoController;
  Uint8List? _fileBytes;
  String _fileName = '';
  String _fileExtension = '';
  String _fileUrl = '';
  String? selectedVisibilityOption = 'Yes';
  // String userDataId = "";
  // String userName = "";
  String videoUrl = '';
  String selectedLanguage = 'en';

  @override
  void dispose() {
    textController.dispose();
    _videoController.dispose();
    super.dispose();
  }

  Future<void> _pickFile() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles();

    if (result != null) {
      _fileBytes = result.files.first.bytes;
      _fileName = result.files.first.name;
      _fileExtension = _fileName.split('.').last.toLowerCase();

      if (_fileName.endsWith('.mp4')) {
        isVideo = true;
        _fileUrl = await _uploadFile(_fileBytes, _fileName, _fileExtension);
      } else {
        isVideo = false;
        _fileUrl = await _uploadFile(_fileBytes, _fileName, _fileExtension);
      }
      setState(() {});
    }
  }

  void _initializeVideoController(String videoUrl) {
    _videoController = VideoPlayerController.network(videoUrl)
      ..initialize().then((_) {
        setState(() {});
        _videoController.play();
      });
  }

  Future<void> uploadPost() async {
    if (_fileBytes == null) {
      CustomToast.failureToast(
        context,
        "No file selected",
        "Please upload a file",
      );
      return;
    }

    setState(() {
      isUploading = true;
    });

    try {
      int highestPosition =
          await FirebasePosts.getHighestPositionForPostLanguage(
            userDataId: widget.userDataId,
            language: selectedLanguage,
          );
      print("This is highest position $highestPosition");
      if (_fileUrl.isNotEmpty) {
        PostModel newPost = PostModel(
          imageUrl: isVideo ? '' : _fileUrl,
          videoUrl: isVideo ? _fileUrl : '',
          isVideo: isVideo,
          position: highestPosition + 1,
          isVisible: true,
          postId: '',
          language: selectedLanguage,
          text: textController.text,
          timeStamp: Timestamp.now(),
        );

        print(
          "This is post data ${widget.userDataId} ${widget.userName},$newPost ",
        );

        // Upload post to Firestore
        await ref.read(
          addPostCollectionProvider(
            userDataId: widget.userDataId,
            userName: widget.userName,
            postCollection: newPost,
          ).future,
        );

        widget.fetchPosts();

        CustomToast.successToast(
          context,
          "Post uploaded successfully",
          "Success",
        );
      } else {
        CustomToast.failureToast(
          context,
          "Upload failed",
          "File upload failed",
        );
      }
    } catch (e) {
      CustomToast.failureToast(context, "Error", e.toString());
    } finally {
      setState(() {
        isUploading = false;
      });
      Navigator.of(context).pop();
    }
  }

  Future<String> _uploadFile(
    Uint8List? fileBytes,
    String fileName,
    String fileType,
  ) async {
    if (fileBytes == null) {
      print('No file selected');
      return "";
    }

    try {
      FirebaseStorage storage = FirebaseStorage.instance;
      Reference ref = storage.ref().child(
        'userDataPosts/${widget.userName}/$fileType/$fileName',
      );
      UploadTask uploadTask = ref.putData(fileBytes);
      TaskSnapshot snapshot = await uploadTask.whenComplete(() {});
      String downloadURL = await snapshot.ref.getDownloadURL();
      return downloadURL;
    } catch (e) {
      CustomToast.failureToast(context, "File upload failed", e.toString());
      return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: SizedBox(
            width: 500,
            height: 660,
            child: Column(
              // mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Create a Post',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                ),
                const SizedBox(height: 20),
                GestureDetector(
                  onTap: _pickFile,
                  child: Container(
                    height: 200,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey[200],
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: ColorManager.vanillaPrimary),
                    ),
                    child: _fileBytes == null
                        ? const Center(
                            child: Icon(
                              Icons.file_upload,
                              size: 50,
                              color: Colors.grey,
                            ),
                          )
                        : isVideo
                        ? _videoController.value.isInitialized
                              ? AspectRatio(
                                  aspectRatio:
                                      _videoController.value.aspectRatio,
                                  child: VideoPlayer(_videoController),
                                )
                              : const CircularProgressIndicator()
                        : Image.memory(_fileBytes!, fit: BoxFit.fitHeight),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: 300,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Make it visible?'),
                      Row(
                        children: [
                          Radio(
                            value: 'Yes',
                            groupValue: selectedVisibilityOption,
                            onChanged: (value) {
                              setState(() {
                                selectedVisibilityOption = value;
                              });
                            },
                          ),
                          const Text('Yes'),
                          Radio(
                            value: 'No',
                            groupValue: selectedVisibilityOption,
                            onChanged: (value) {
                              setState(() {
                                selectedVisibilityOption = value;
                              });
                            },
                          ),
                          const Text('No'),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    const Text("Select Language: "),
                    DropdownButton<String>(
                      value: selectedLanguage,
                      icon: const Icon(Icons.arrow_downward),
                      onChanged: (String? newValue) {
                        setState(() {
                          selectedLanguage = newValue!;
                        });
                      },
                      items: <String>['en', 'hi'].map<DropdownMenuItem<String>>(
                        (String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value == 'en' ? 'English' : 'Hindi'),
                          );
                        },
                      ).toList(),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                InputText(
                  onPressed: () {},
                  icon: IconlyLight.activity,
                  title: '',
                  textEditingController: textController,
                  hintText: 'Write something...',
                  maxLines: 6,
                  height: 179,
                  heightMain: 205,
                  width: 400,
                  widthMain: 420,
                ),
                const SizedBox(height: 10),
                isUploading
                    ? const CircularProgressIndicator()
                    : CustomButton(
                        text: 'Submit',
                        bgColor: ColorManager.vanillaPrimary,
                        onPressed: uploadPost,
                        textColor: Colors.white,
                        width: double.infinity,
                      ),
                const SizedBox(height: 10),
                CustomButton(
                  text: 'Cancel',
                  bgColor: Colors.white,
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  textColor: Colors.black,
                  width: double.infinity,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
