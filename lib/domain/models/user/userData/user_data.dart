import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class UserData {
  String userId;
  String userName;
  String userProfilePic;
  String tagLine;
  String description;

  String userDataId;
  String userType;

  Timestamp timeStamp;
  UserData({
    required this.userId,
    required this.userName,
    required this.userProfilePic,
    required this.tagLine,
    required this.description,
    required this.userDataId,
    required this.timeStamp,
    required this.userType
  });

  UserData copyWith({
    String? userId,
    String? userName,
    String? userProfilePic,
    String? tagLine,
    String? persona,
    String? description,
    String? backStory,
    String? knowledgeBase,
    String? pageId,
    String? homePageId,
    String? userDataId,
    Timestamp? timeStamp,
  }) {
    return UserData(
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      userProfilePic: userProfilePic ?? this.userProfilePic,
      tagLine: tagLine ?? this.tagLine,
      description: description ?? this.description,
      userDataId: userDataId ?? this.userDataId,
      timeStamp: timeStamp ?? this.timeStamp,
      userType: userType ?? userType
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userId': userId,
      'userName': userName,
      'userProfilePic': userProfilePic,
      'tagLine': tagLine,
      'description': description,
      'userDataId': userDataId,
      'timeStamp': timeStamp,
      'userType':userType,
    };
  }

  factory UserData.fromMap(Map<String, dynamic> map) {
    return UserData(
      userId: map['userId'] as String,
      userName: map['userName'] as String,
      userProfilePic: map['userProfilePic'] as String,
      tagLine: map['tagLine'] as String,
      description: map['description'] as String,
      userDataId: map['userDataId'] as String,
      userType: map['userType'] as String,
      timeStamp: map['timeStamp'] as Timestamp,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserData.fromJson(String source) =>
      UserData.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UserData(userId: $userId, userName: $userName, userProfilePic: $userProfilePic, tagLine: $tagLine, description: $description,  userDataId: $userDataId, timeStamp: $timeStamp)';
  }

  @override
  bool operator ==(covariant UserData other) {
    if (identical(this, other)) return true;

    return other.userId == userId &&
        other.userName == userName &&
        other.userProfilePic == userProfilePic &&
        other.tagLine == tagLine &&
        other.description == description &&
        other.userDataId == userDataId &&
        other.timeStamp == timeStamp;
  }

  @override
  int get hashCode {
    return userId.hashCode ^
        userName.hashCode ^
        userProfilePic.hashCode ^
        tagLine.hashCode ^
        description.hashCode ^
        userDataId.hashCode ^
        timeStamp.hashCode;
  }
}
