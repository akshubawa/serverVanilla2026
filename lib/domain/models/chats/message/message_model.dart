import 'dart:convert';

class MessageModel {
  String subject;
  String text;
  String html;
  MessageModel({
    required this.subject,
    required this.text,
    required this.html,
  });

  MessageModel copyWith({
    String? subject,
    String? text,
    String? html,
  }) {
    return MessageModel(
      subject: subject ?? this.subject,
      text: text ?? this.text,
      html: html ?? this.html,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subject': subject,
      'text': text,
      'html': html,
    };
  }

  factory MessageModel.fromMap(Map<String, dynamic> map) {
    return MessageModel(
      subject: map['subject'] as String,
      text: map['text'] as String,
      html: map['html'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory MessageModel.fromJson(String source) =>
      MessageModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'MessageModel(subject: $subject, text: $text, html: $html)';

  @override
  bool operator ==(covariant MessageModel other) {
    if (identical(this, other)) return true;

    return other.subject == subject && other.text == text && other.html == html;
  }

  @override
  int get hashCode => subject.hashCode ^ text.hashCode ^ html.hashCode;
}
