import 'dart:convert';

import 'package:servervanilla2026/domain/models/chats/content/content_model.dart';

class Candidates {
  String? finishReason;
  int? index;
  Content? content;
  Candidates({this.finishReason, this.index, this.content});

  Candidates copyWith({String? finishReason, int? index, Content? content}) {
    return Candidates(
      finishReason: finishReason ?? this.finishReason,
      index: index ?? this.index,
      content: content ?? this.content,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'finishReason': finishReason,
      'index': index,
      'content': content?.toMap(),
    };
  }

  factory Candidates.fromMap(Map<String, dynamic> map) {
    return Candidates(
      finishReason: map['finishReason'] != null
          ? map['finishReason'] as String
          : null,
      index: map['index'] != null ? map['index'] as int : null,
      content: map['content'] != null
          ? Content.fromMap(map['content'] as Map<String, dynamic>)
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Candidates.fromJson(String source) =>
      Candidates.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'Candidates(finishReason: $finishReason, index: $index, content: $content)';

  @override
  bool operator ==(covariant Candidates other) {
    if (identical(this, other)) return true;

    return other.finishReason == finishReason &&
        other.index == index &&
        other.content == content;
  }

  @override
  int get hashCode => finishReason.hashCode ^ index.hashCode ^ content.hashCode;
}
