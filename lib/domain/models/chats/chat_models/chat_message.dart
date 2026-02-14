import 'dart:convert';

class ChatMessage {
  String id;
  String text;
  DateTime createdAt;
  String typeOfMessage;
  String chatBotId;
  ChatMessage({
    required this.id,
    required this.text,
    required this.createdAt,
    required this.typeOfMessage,
    required this.chatBotId,
  });

  ChatMessage copyWith({
    String? id,
    String? text,
    DateTime? createdAt,
    String? typeOfMessage,
    String? chatBotId,
  }) {
    return ChatMessage(
      id: id ?? this.id,
      text: text ?? this.text,
      createdAt: createdAt ?? this.createdAt,
      typeOfMessage: typeOfMessage ?? this.typeOfMessage,
      chatBotId: chatBotId ?? this.chatBotId,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'text': text,
      'createdAt': createdAt.millisecondsSinceEpoch,
      'typeOfMessage': typeOfMessage,
      'chatBotId': chatBotId,
    };
  }

  factory ChatMessage.fromMap(Map<String, dynamic> map) {
    return ChatMessage(
      id: map['id'] as String,
      text: map['text'] as String,
      createdAt: DateTime.fromMillisecondsSinceEpoch(map['createdAt'] as int),
      typeOfMessage: map['typeOfMessage'] as String,
      chatBotId: map['chatBotId'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory ChatMessage.fromJson(String source) =>
      ChatMessage.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ChatMessage(id: $id, text: $text, createdAt: $createdAt, typeOfMessage: $typeOfMessage, chatBotId: $chatBotId)';
  }

  @override
  bool operator ==(covariant ChatMessage other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.text == text &&
        other.createdAt == createdAt &&
        other.typeOfMessage == typeOfMessage &&
        other.chatBotId == chatBotId;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        text.hashCode ^
        createdAt.hashCode ^
        typeOfMessage.hashCode ^
        chatBotId.hashCode;
  }
}
