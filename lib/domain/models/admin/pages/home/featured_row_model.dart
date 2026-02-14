import 'package:cloud_firestore/cloud_firestore.dart';

class FeaturedRow {
  final String cardButtonRoute;
  final String cardButtonText;
  final String cardImage;
  final String cardSubtitle;
  final String cardTitle;
  final String cardTop;
  final String userDataId;
  final String username;

  FeaturedRow({
    required this.cardButtonRoute,
    required this.cardButtonText,
    required this.cardImage,
    required this.cardSubtitle,
    required this.cardTitle,
    required this.cardTop,
    required this.userDataId,
    required this.username,
  });

  factory FeaturedRow.fromDocument(DocumentSnapshot doc) {
    return FeaturedRow(
      cardButtonRoute: doc['card_button_route'] ?? '',
      cardButtonText: doc['card_button_text'] ?? '',
      cardImage: doc['card_image'] ?? '',
      cardSubtitle: doc['card_subtitle'] ?? '',
      cardTitle: doc['card_title'] ?? '',
      cardTop: doc['card_top'] ?? '',
      userDataId: doc['user_data_id'] ?? '',
      username: doc['username'] ?? '',
    );
  }
}