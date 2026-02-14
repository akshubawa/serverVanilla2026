import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';

class PromptsModel {
  String promptsId;
  String prompt;
  String language;
  List<String> responses;
  Timestamp timeStamp;
  PromptsModel({
    required this.promptsId,
    required this.prompt,
    required this.responses,
    required this.timeStamp,
    this.language = 'en',
  });

  PromptsModel copyWith({
    String? userDataId,
    String? pageId,
    String? promptsId,
    String? prompt,
    List<String>? responses,
    Timestamp? timeStamp,
  }) {
    return PromptsModel(
      promptsId: promptsId ?? this.promptsId,
      prompt: prompt ?? this.prompt,
      responses: responses ?? this.responses,
      timeStamp: timeStamp ?? this.timeStamp,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'promptsId': promptsId,
      'prompt': prompt,
      'responses': responses,
      'timeStamp': timeStamp,
      'language':language
    };
  }

  factory PromptsModel.fromMap(Map<String, dynamic> map) {
    return PromptsModel(
      promptsId: map['promptsId'] as String,
      prompt: map['prompt'] as String,
      language: map['language']as String,
      responses: List<String>.from((map['responses'] as List<String>)),
      timeStamp: map['timeStamp'] as Timestamp,
    );
  }

  String toJson() => json.encode(toMap());

  factory PromptsModel.fromJson(String source) =>
      PromptsModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'PromptsModel(promptsId: $promptsId, prompt: $prompt, responses: $responses, timeStamp: $timeStamp)';
  }

  @override
  bool operator ==(covariant PromptsModel other) {
    if (identical(this, other)) return true;

    return 
        other.promptsId == promptsId &&
        other.prompt == prompt &&
        listEquals(other.responses, responses) &&
        other.timeStamp == timeStamp;
  }

  @override
  int get hashCode {
    return 
        promptsId.hashCode ^
        prompt.hashCode ^
        responses.hashCode ^
        timeStamp.hashCode;
  }
}
