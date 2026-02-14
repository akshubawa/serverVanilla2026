import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:file_picker/_internal/file_picker_web.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flip_card/flip_card_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/domain/models/user/posts/post_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';
import 'package:servervanilla2026/domain/providers/user/posts/posts_provider.dart';
import 'package:servervanilla2026/presentation/pages/admin/widgets/update_username_dialog.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/custom_button.dart';
import 'package:servervanilla2026/presentation/globalwidgets/widgets/input_box.dart';
import 'package:video_player/video_player.dart';

class EditPosts extends ConsumerStatefulWidget {
  const EditPosts({
    super.key,
    required this.onPressEdit,
    required this.myUserData,
    required this.postImageUrl,
    required this.postId,
    required this.postText,
    required this.position,
    required this.language,
  });

  final VoidCallback onPressEdit;
  final UserData? myUserData;
  final String postImageUrl;
  final String language;
  final int position;
  final String postId;
  final String postText;
  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _EditPostsState();
}

enum FileType { image, video, other }

class _EditPostsState extends ConsumerState<EditPosts> {
  String? selectedOption = 'Yes';

  final TextEditingController backTextController = TextEditingController();
  final FlipCardController _flipcontroller = FlipCardController();
  late VideoPlayerController _controller;
  final TextEditingController _usersPositionController =
      TextEditingController();

  FileType _fileType = FileType.other;

  Uint8List? imageFile;
  Uint8List? _fileBytes;
  String _fileName = "";
  bool isVideoCheck = false;
  String uploadedPost = "";

  @override
  void initState() {
    uploadedPost = widget.postImageUrl;
    backTextController.text = widget.postText;
    _usersPositionController.text = widget.position.toString();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 1,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Container(
        width: 400,
        height: 560,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15.0),
          boxShadow: [
            BoxShadow(
              offset: const Offset(12, 26),
              blurRadius: 50,
              spreadRadius: 0,
              color: Colors.grey.withOpacity(.1),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Center(child: Text("Post")),
            const SizedBox(height: 10),
            Stack(
              children: [
                Container(
                  height: 240,
                  width: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    border: Border.all(
                      color: ColorManager.primaryColor,
                      width: 2,
                    ),
                  ),
                  child: isVideoCheck
                      ? _controller.value.isInitialized
                            ? GestureDetector(
                                onTap: () {
                                  _controller.value.isPlaying
                                      ? _controller.pause()
                                      : _controller.play();
                                },
                                child: AspectRatio(
                                  aspectRatio: _controller.value.aspectRatio,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: VideoPlayer(_controller),
                                  ),
                                ),
                              )
                            : const SizedBox(
                                height: 20,
                                width: 20,
                                child: Center(
                                  child: CircularProgressIndicator(),
                                ),
                              )
                      : _fileBytes != null
                      ? Image.memory(
                          _fileBytes!,
                          fit: BoxFit.cover,
                          width: 160,
                          height: 200,
                        )
                      : widget.postImageUrl.isEmpty
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: Center(child: CircularProgressIndicator()),
                        )
                      : Image.network(
                          widget.postImageUrl,
                          fit: BoxFit.fitHeight,
                        ),
                ),
                if (isVideoCheck)
                  Positioned(
                    right: 10,
                    bottom: 10,
                    child: GestureDetector(
                      onTap: () {},
                      child: const Icon(
                        Icons.play_arrow,
                        color: Colors.black,
                        size: 24,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            CustomButton(
              text: "edit",
              bgColor: ColorManager.primaryColor,
              onPressed: () async {
                try {
                  FilePickerResult? result = await FilePicker.platform
                      .pickFiles();
                  if (result != null) {
                    setState(() {
                      _fileBytes = result.files.single.bytes!;
                      _fileName = result.files.single.name;
                    });
                    String fileExtension = _fileName
                        .split('.')
                        .last
                        .toLowerCase();
                    if ([
                      'mp4',
                      'mov',
                      'avi',
                      'wmv',
                      'mkv',
                    ].contains(fileExtension)) {
                      _fileType = FileType.video;

                      String downloadedUrl = await _uploadFile(
                        _fileBytes,
                        _fileName,
                        _fileType.name,
                      );

                      _initializeVideoController(downloadedUrl);
                      setState(() {
                        isVideoCheck = true;
                      });
                      await ref.read(
                        editPostCollectionProvider(
                          newPosition: int.parse(_usersPositionController.text),
                          userDataId: widget.myUserData!.userDataId,
                          postCollection: PostModel(
                            position: int.parse(_usersPositionController.text),
                            imageUrl: "",
                            isVisible: selectedOption == "Yes" ? true : false,
                            isVideo: true,
                            postId: widget.postId,
                            language: widget.language,
                            text: backTextController.text,
                            videoUrl: downloadedUrl,
                            timeStamp: Timestamp.now(),
                          ),
                        ).future,
                      );
                    } else {
                      _fileType = FileType.other;
                    }
                  }
                } catch (e) {
                  CustomToast.failureToast(
                    context,
                    "Error occured",
                    e.toString(),
                  );
                }
              },
              textColor: Colors.white,
              height: 20,
              width: 100,
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: 120,
              child: TextField(
                controller: _usersPositionController,
                decoration: const InputDecoration(hintText: "Enter Position"),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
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
                        groupValue: selectedOption,
                        onChanged: (value) {
                          setState(() {
                            selectedOption = value;
                          });
                        },
                      ),
                      const Text('Yes'),
                      Radio(
                        value: 'No',
                        groupValue: selectedOption,
                        onChanged: (value) {
                          setState(() {
                            selectedOption = value;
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
            SizedBox(
              height: 80,
              child: InputText(
                title: "",
                onPressed: () {},
                removeBorder: true,
                icon: Icons.abc,
                showIcon: false,
                titleOff: true,
                hintText: "text",
                maxLines: 3,
                height: 80,
                width: 300,
                textEditingController: backTextController,
                heightMain: 80,
                textWidth: 299,
                widthMain: 300,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                SimpleBtn1(
                  text: "Submit",
                  onPressed: () async {
                    try {
                      await uploadPost();
                      widget.onPressEdit();

                      Navigator.of(context).pop();
                      setState(() {});
                      CustomToast.successToast(
                        context,
                        "Post deleted",
                        "Feel free to add new posts!",
                      );
                    } catch (e) {
                      CustomToast.failureToast(
                        context,
                        "Fai deleted",
                        "Feel free to add new posts!",
                      );
                    }
                  },
                ),
                SimpleBtn1(
                  text: "Cancel",
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  invertedColors: true,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _initializeVideoController(String videoUrl) {}

  Future<void> uploadPost() async {
    String fileExtension = _fileName.split('.').last.toLowerCase();

    if (['jpg', 'jpeg', 'png', 'gif', 'bmp'].contains(fileExtension)) {
      _fileType = FileType.image;
      String downLoadUrl = await _uploadFile(
        _fileBytes,
        _fileName,
        _fileType.name,
      );

      await ref.read(
        editPostCollectionProvider(
          newPosition: int.parse(_usersPositionController.text),
          userDataId: widget.myUserData!.userDataId,
          postCollection: PostModel(
            position: int.parse(_usersPositionController.text),
            imageUrl: downLoadUrl.isEmpty ? uploadedPost : downLoadUrl,
            isVisible: selectedOption == "Yes" ? true : false,
            isVideo: false,
            postId: widget.postId,
            text: backTextController.text,
            videoUrl: "",
            timeStamp: Timestamp.now(),
          ),
        ).future,
      );
    } else if (['mp4', 'mov', 'avi', 'wmv', 'mkv'].contains(fileExtension)) {
      _fileType = FileType.video;
      String downloadedUrl = await _uploadFile(
        _fileBytes,
        _fileName,
        _fileType.name,
      );
      await ref.read(
        editPostCollectionProvider(
          newPosition: int.parse(_usersPositionController.text),
          userDataId: widget.myUserData!.userDataId,
          postCollection: PostModel(
            position: int.parse(_usersPositionController.text),
            imageUrl: "",
            isVisible: selectedOption == "Yes" ? true : false,
            isVideo: true,
            language: widget.language,
            postId: widget.postId,
            text: backTextController.text,
            videoUrl: downloadedUrl.isEmpty ? uploadedPost : downloadedUrl,
            timeStamp: Timestamp.now(),
          ),
        ).future,
      );
    } else {
      _fileType = FileType.other;
      String downLoadUrl = await _uploadFile(
        _fileBytes,
        _fileName,
        _fileType.name,
      );

      await ref.read(
        editPostCollectionProvider(
          newPosition: int.parse(_usersPositionController.text),
          userDataId: widget.myUserData!.userDataId,
          postCollection: PostModel(
            position: int.parse(_usersPositionController.text),
            imageUrl: downLoadUrl.isEmpty ? uploadedPost : downLoadUrl,
            isVisible: selectedOption == "Yes" ? true : false,
            isVideo: false,
            postId: widget.postId,
            language: widget.language,
            text: backTextController.text,
            videoUrl: "",
            timeStamp: Timestamp.now(),
          ),
        ).future,
      );
    }

    CustomToast.successToast(context, "Success", _fileType.name);
  }

  Future<String> _uploadFile(fileBytes, fileId, String folderName) async {
    if (fileBytes == null) {
      print('No file selected');
      return "";
    }

    try {
      FirebaseStorage storage = FirebaseStorage.instance;
      Reference ref = storage.ref().child(
        'userDataPosts/${widget.myUserData!.userName}/$folderName/$fileId',
      );
      UploadTask uploadTask = ref.putData(fileBytes!);
      TaskSnapshot snapshot = await uploadTask.whenComplete(() {
        CustomToast.successToast(
          context,
          "File is uploaded to Storage",
          "Success",
        );
      });
      String downloadURL = await snapshot.ref.getDownloadURL();
      return downloadURL;
    } catch (e) {
      CustomToast.failureToast(context, "File uploading failed", e.toString());
    }
    return "No file uploaded";
  }
}
