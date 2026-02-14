class SectionData {
  final String cardButtonRoute;
  final String cardButtonText;
  final String cardImage;
  final String cardSubtitle;
  final String cardTitle;
  final String cardTop;
  final String userDataId;
  final String username;
  final String startChatText;
  final String roleId;

  SectionData({
    this.cardButtonRoute = "",
    this.cardButtonText = "",
    this.cardImage = "",
    this.cardSubtitle = "",
    this.cardTitle = "",
    this.cardTop = "",
    this.userDataId = "",
    this.username = "",
    this.startChatText = "",
    this.roleId = "",
  });

  Map<String, dynamic> toMap() {
    return {
      'card_image': cardImage,
      'card_subtitle': cardSubtitle,
      'card_title': cardTitle,
      'card_top': cardTop,
      'role_id': roleId,
      'start_chat_text': startChatText,
    };
  }

  factory SectionData.fromMap(Map<String, dynamic> value) {
    return SectionData(
      cardButtonRoute: value['card_button_route'] ?? '',
      cardButtonText: value['card_button_text'] ?? '',
      cardImage: value['card_image'] ?? '',
      cardSubtitle: value['card_subtitle'] ?? '',
      cardTitle: value['card_title'] ?? '',
      cardTop: value['card_top'] ?? '',
      userDataId: value['user_data_id'] ?? '',
      username: value['username'] ?? '',
      startChatText: value['start_chat_text'] ?? '',
      roleId: value['role_id'] ?? '',
    );
  }
}
