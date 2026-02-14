import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  String userId;

  String email;
  int phoneNumber;
  Timestamp timeStamp;
  UserModel({
    required this.userId,
    required this.email,
    required this.phoneNumber,
    required this.timeStamp,
  });

  UserModel copyWith({
    String? userId,
    String? email,
    int? phoneNumber,
    Timestamp? timeStamp,
    String? userProfile,
    bool? isAdmin,
    bool? isHome,
    List<Map<String, String>>? userData,
  }) {
    return UserModel(
      userId: userId ?? this.userId,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      timeStamp: timeStamp ?? this.timeStamp,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userId': userId,
      'email': email,
      'phoneNumber': phoneNumber,
      'timeStamp': timeStamp,
    };
  }

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      userId: map['userId'] as String,
      email: map['email'] as String,
      phoneNumber: map['phoneNumber'] as int,
      timeStamp: map['timeStamp'] as Timestamp,
    );
  }

  String toJson() => json.encode(toMap());

  factory UserModel.fromJson(String source) =>
      UserModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'UserModel(userId: $userId, email: $email, phoneNumber: $phoneNumber, timeStamp: $timeStamp,)';
  }

  @override
  bool operator ==(covariant UserModel other) {
    if (identical(this, other)) return true;

    return other.userId == userId &&
        other.email == email &&
        other.phoneNumber == phoneNumber &&
        other.timeStamp == timeStamp;
  }

  @override
  int get hashCode {
    return userId.hashCode ^
        email.hashCode ^
        phoneNumber.hashCode ^
        timeStamp.hashCode;
  }
}
