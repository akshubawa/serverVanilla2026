import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class SearchModel {
  String searchId;
  String searchedText;
  String searchingUser;
  String searchingUserDataId;

  String searchedUser;

  String userDataId;
  Timestamp timeStamp;
  SearchModel({
    required this.searchingUserDataId,
    required this.searchId,
    required this.searchedText,
    required this.searchingUser,
    required this.searchedUser,
    required this.userDataId,
    required this.timeStamp,
  });

  SearchModel copyWith({
    String? searchId,
    String? searchedText,
    String? searchingUser,
    String? searchingEmail,
    String? searchedUser,
    String? searchingUserDataId,
    String? username,
    String? userDataId,
    Timestamp? timeStamp,
  }) {
    return SearchModel(
      searchId: searchId ?? this.searchId,
      searchedText: searchedText ?? this.searchedText,
      searchingUser: searchingUser ?? this.searchingUser,
      searchedUser: searchedUser ?? this.searchedUser,
      searchingUserDataId: searchingUserDataId ?? this.searchingUserDataId,
      userDataId: userDataId ?? this.userDataId,
      timeStamp: timeStamp ?? this.timeStamp,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'searchId': searchId,
      'searchedText': searchedText,
      'searchingUser': searchingUser,
      'searchedUser': searchedUser,
      'searchingUserDataId': searchingUserDataId,
      'userDataId': userDataId,
      'timeStamp': timeStamp,
    };
  }

  factory SearchModel.fromMap(Map<String, dynamic> map) {
    return SearchModel(
      searchId: map['searchId'] as String,
      searchedText: map['searchedText'] as String,
      searchingUser: map['searchingUser'] as String,
      searchedUser: map['searchedUser'] as String,
      timeStamp: map['timeStamp'],
      searchingUserDataId: map['searchingUserDataId'] as String,
      userDataId: map['userDataId'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory SearchModel.fromJson(String source) =>
      SearchModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'SearchModel(searchId: $searchId, searchedText: $searchedText, searchingUser: $searchingUser, searchedUser: $searchedUser, userDataId: $userDataId, timeStamp: $timeStamp)';
  }

  @override
  bool operator ==(covariant SearchModel other) {
    if (identical(this, other)) return true;

    return other.searchId == searchId &&
        other.searchedText == searchedText &&
        other.searchingUser == searchingUser &&
        other.searchedUser == searchedUser &&
        other.userDataId == userDataId &&
        other.timeStamp == timeStamp;
  }

  @override
  int get hashCode {
    return searchId.hashCode ^
        searchedText.hashCode ^
        searchingUser.hashCode ^
        searchedUser.hashCode ^
        userDataId.hashCode ^
        timeStamp.hashCode;
  }
}
