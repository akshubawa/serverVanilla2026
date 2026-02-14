import 'package:cloud_firestore/cloud_firestore.dart';

class CardModel {
  final String featuredCardMainHeading;
  final String featuredCardMainSubheading;
  final String heroHeadline;
  final String heroSearchText;
  final String heroSubHeadline;
  final String heroUserDataId;
  final Timestamp lastUpdated;
  final String title;

  CardModel({
    required this.featuredCardMainHeading,
    required this.featuredCardMainSubheading,
    required this.heroHeadline,
    required this.heroSearchText,
    required this.heroSubHeadline,
    required this.heroUserDataId,
    required this.lastUpdated,
    required this.title,
  });

  factory CardModel.fromDocument(DocumentSnapshot doc) {
    return CardModel(
      featuredCardMainHeading: doc['featured_card_main_heading'] ?? '',
      featuredCardMainSubheading: doc['featured_card_main_subheading'] ?? '',
      heroHeadline: doc['hero_headline'] ?? '',
      heroSearchText: doc['hero_search_text'] ?? '',
      heroSubHeadline: doc['hero_sub_headline'] ?? '',
      heroUserDataId: doc['hero_userdata_id'] ?? '',
      lastUpdated: doc['last_updated'] ?? Timestamp.now(),
      title: doc['title'] ?? '',
    );
  }
}
