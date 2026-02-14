import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:servervanilla2026/domain/models/chats/message/message_model.dart';

class MailModel {
  List<String> bcc;
  MessageModel message;

  MailModel({required this.bcc, required this.message});

  MailModel copyWith({List<String>? bcc, MessageModel? message}) {
    return MailModel(bcc: bcc ?? this.bcc, message: message ?? this.message);
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'bcc': bcc, 'message': message.toMap()};
  }

  factory MailModel.fromMap(Map<String, dynamic> map) {
    return MailModel(
      message: MessageModel.fromMap(map['message'] as Map<String, dynamic>),
      bcc: List<String>.from((map['bcc'] as List<String>)),
    );
  }

  String toJson() => json.encode(toMap());

  factory MailModel.fromJson(String source) =>
      MailModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'MailModel(bcc: $bcc, message: $message)';

  @override
  bool operator ==(covariant MailModel other) {
    if (identical(this, other)) return true;

    return listEquals(other.bcc, bcc) && other.message == message;
  }

  @override
  int get hashCode => bcc.hashCode ^ message.hashCode;
}
