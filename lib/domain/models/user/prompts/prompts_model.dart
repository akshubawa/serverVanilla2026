import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class PromptsDataModel {
  String prompt;
  String promptsId;
  List<String> responses;
  String userDataId;
  Timestamp timeStamp;
  PromptsDataModel({
    required this.prompt,
    required this.promptsId,
    required this.responses,
    required this.userDataId,
    required this.timeStamp,
  });

  PromptsDataModel copyWith({
    String? prompt,
    String? promptsId,
    List<String>? responses,
    String? userDataId,
    Timestamp? timeStamp,
  }) {
    return PromptsDataModel(
      prompt: prompt ?? this.prompt,
      promptsId: promptsId ?? this.promptsId,
      responses: responses ?? this.responses,
      userDataId: userDataId ?? this.userDataId,
      timeStamp: timeStamp ?? this.timeStamp,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'prompt': prompt,
      'promptsId': promptsId,
      'responses': responses,
      'userDataId': userDataId,
      'timeStamp': timeStamp,
    };
  }

  factory PromptsDataModel.fromMap(Map<String, dynamic> map) {
    return PromptsDataModel(
      prompt: map['prompt'] as String,
      promptsId: map['promptsId'] as String,
      responses: List<String>.from((map['responses'] as List<String>)),
      userDataId: map['userDataId'] as String,
      timeStamp: map['timeStamp'] as Timestamp,
    );
  }

  String toJson() => json.encode(toMap());

  factory PromptsDataModel.fromJson(String source) =>
      PromptsDataModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'PromptsDataModel(prompt: $prompt, promptsId: $promptsId, responses: $responses, userDataId: $userDataId, timeStamp: $timeStamp)';
  }

  @override
  bool operator ==(covariant PromptsDataModel other) {
    if (identical(this, other)) return true;

    return other.prompt == prompt &&
        other.promptsId == promptsId &&
        listEquals(other.responses, responses) &&
        other.userDataId == userDataId &&
        other.timeStamp == timeStamp;
  }

  @override
  int get hashCode {
    return prompt.hashCode ^
        promptsId.hashCode ^
        responses.hashCode ^
        userDataId.hashCode ^
        timeStamp.hashCode;
  }
}
