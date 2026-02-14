import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:servervanilla2026/domain/models/chats/parts/parts_model.dart';

class Content {
  String? role;
  List<Parts>? parts;
  Content({this.role, this.parts});

  Content copyWith({String? role, List<Parts>? parts}) {
    return Content(role: role ?? this.role, parts: parts ?? this.parts);
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'role': role,
      'parts': parts?.map((x) => x.toMap()).toList(),
    };
  }

  factory Content.fromMap(Map<String, dynamic> map) {
    return Content(
      role: map['role'] != null ? map['role'] as String : null,
      parts: map['parts'] != null
          ? List<Parts>.from(
              (map['parts'] as List<int>).map<Parts?>(
                (x) => Parts.fromMap(x as Map<String, dynamic>),
              ),
            )
          : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Content.fromJson(String source) =>
      Content.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Content(role: $role, parts: $parts)';

  @override
  bool operator ==(covariant Content other) {
    if (identical(this, other)) return true;

    return other.role == role && listEquals(other.parts, parts);
  }

  @override
  int get hashCode => role.hashCode ^ parts.hashCode;
}
