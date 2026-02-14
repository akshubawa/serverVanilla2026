import 'dart:convert';

class Parts {
  String? text;
  Parts({
    this.text,
  });

  Parts copyWith({
    String? text,
  }) {
    return Parts(
      text: text ?? this.text,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'text': text,
    };
  }

  factory Parts.fromMap(Map<String, dynamic> map) {
    return Parts(
      text: map['text'] != null ? map['text'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory Parts.fromJson(String source) =>
      Parts.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'Parts(text: $text)';

  @override
  bool operator ==(covariant Parts other) {
    if (identical(this, other)) return true;

    return other.text == text;
  }

  @override
  int get hashCode => text.hashCode;
}
