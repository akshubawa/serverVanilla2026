import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class ChatBot {
  String userId;
  String title;
  String typeOfBot;
  String? documentId;
  String? attachmentPath;
  String? pageId;
  Timestamp? timestamp;
  Map<String, List<num>>? embeddings;
  ChatBot({
    required this.userId,
    required this.title,
    required this.typeOfBot,
    this.documentId,
    this.attachmentPath,
    this.pageId,
    this.timestamp,
    this.embeddings,
  });

  ChatBot copyWith({
    String? userId,
    String? title,
    String? typeOfBot,
    String? documentId,
    String? attachmentPath,
    String? pageId,
    Timestamp? timestamp,
    Map<String, List<num>>? embeddings,
  }) {
    return ChatBot(
      userId: userId ?? this.userId,
      title: title ?? this.title,
      typeOfBot: typeOfBot ?? this.typeOfBot,
      documentId: documentId ?? this.documentId,
      attachmentPath: attachmentPath ?? this.attachmentPath,
      pageId: pageId ?? this.pageId,
      timestamp: timestamp ?? this.timestamp,
      embeddings: embeddings ?? this.embeddings,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userId': userId,
      'title': title,
      'typeOfBot': typeOfBot,
      'documentId': documentId,
      'attachmentPath': attachmentPath,
      'pageId': pageId,
      'timestamp': timestamp,
      'embeddings': embeddings,
    };
  }

  factory ChatBot.fromMap(Map<String, dynamic> map) {
    return ChatBot(
      userId: map['userId'] as String,
      title: map['title'] as String,
      typeOfBot: map['typeOfBot'] as String,
      documentId:
          map['documentId'] != null ? map['documentId'] as String : null,
      attachmentPath: map['attachmentPath'] != null
          ? map['attachmentPath'] as String
          : null,
      pageId: map['pageId'] != null ? map['pageId'] as String : null,
      embeddings: map['embeddings'] != null
          ? Map<String, List<num>>.from(
              (map['embeddings'] as Map<String, List<num>>))
          : null,
      timestamp: map['timestamp'],
    );
  }

  String toJson() => json.encode(toMap());

  factory ChatBot.fromJson(String source) =>
      ChatBot.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ChatBot(userId: $userId, title: $title, typeOfBot: $typeOfBot, documentId: $documentId, attachmentPath: $attachmentPath, pageId: $pageId, timestamp: $timestamp, embeddings: $embeddings)';
  }

  @override
  bool operator ==(covariant ChatBot other) {
    if (identical(this, other)) return true;

    return other.userId == userId &&
        other.title == title &&
        other.typeOfBot == typeOfBot &&
        other.documentId == documentId &&
        other.attachmentPath == attachmentPath &&
        other.pageId == pageId &&
        other.timestamp == timestamp &&
        mapEquals(other.embeddings, embeddings);
  }

  @override
  int get hashCode {
    return userId.hashCode ^
        title.hashCode ^
        typeOfBot.hashCode ^
        documentId.hashCode ^
        attachmentPath.hashCode ^
        pageId.hashCode ^
        timestamp.hashCode ^
        embeddings.hashCode;
  }
}
