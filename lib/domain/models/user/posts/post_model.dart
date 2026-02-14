import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';

class PostModel {
  String postId;
  String imageUrl;
  String videoUrl;
  bool isVideo;
  bool isVisible;
  String text;
  String language;
  Timestamp timeStamp;
  int position;
  String? userDataId;
  UserData? userData;

  PostModel({
    required this.postId,
    required this.imageUrl,
    required this.videoUrl,
    required this.position,
    this.language = 'en',
    this.userDataId = "",
    this.userData,
    required this.isVideo,
    required this.isVisible,
    required this.text,
    required this.timeStamp,
  });

  factory PostModel.fromMap(Map<String, dynamic> map) {
    return PostModel(
      postId: map['postId'] ?? '',
      imageUrl: map['imageUrl'] ?? '',
      videoUrl: map['videoUrl'] ?? '',
      position: map['position'] ?? 0,
      isVideo: map['isVideo'] ?? false,
      isVisible: map['isVisible'] ?? false,
      language: map['language'] ?? 'en',
      userData: map['userData'] != null
          ? UserData.fromMap(map['userData'])
          : null,
      userDataId: map['userDataId'] ?? '',
      text: map['text'] ?? '',
      timeStamp: map['timeStamp'] ?? Timestamp.now(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'postId': postId,
      'imageUrl': imageUrl,
      'videoUrl': videoUrl,
      'isVideo': isVideo,
      'language': language,
      'isVisible': isVisible,
      'position': position,
      'text': text,
      'timeStamp': timeStamp,
    };
  }

  PostModel copyWith({
    String? postId,
    String? imageUrl,
    String? videoUrl,
    bool? isVideo,
    int? position,
    bool? isVisible,
    String? text,
    String? language,
    Timestamp? timeStamp,
    String? userDataId,
    UserData? userData,
  }) {
    return PostModel(
      postId: postId ?? this.postId,
      imageUrl: imageUrl ?? this.imageUrl,
      videoUrl: videoUrl ?? this.videoUrl,
      isVideo: isVideo ?? this.isVideo,
      isVisible: isVisible ?? this.isVisible,
      text: text ?? this.text,
      language: language ?? this.language,
      timeStamp: timeStamp ?? this.timeStamp,
      userDataId: userDataId ?? this.userDataId,
      userData: userData ?? this.userData,
      position: position ?? this.position,
    );
  }
}
