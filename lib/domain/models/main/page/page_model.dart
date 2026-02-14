import 'package:servervanilla2026/domain/models/main/section/section_model.dart';

class PageData {
  final List<SectionData> allFeatured;
  final String featuredCardMainHeading;
  final String featuredCardMainSubheading;
  final String heroHeadline;
  final String heroSearchText;
  final String heroSubHeadline;
  final String heroUserDataId;
  final String anonymousUserDataId;
  final String title;
  final String chatBoxImage;
  final String chatStartText;
  final String heroRoleId;

  PageData({
    this.allFeatured = const [],
    this.featuredCardMainHeading = '',
    this.featuredCardMainSubheading = '',
    this.heroHeadline = '',
    this.heroSearchText = '',
    this.heroSubHeadline = '',
    this.heroUserDataId = '',
    this.anonymousUserDataId = '',
    this.chatBoxImage = '',
    this.chatStartText = '',
    this.heroRoleId = '',
    this.title = '',
  });

  factory PageData.fromMap(Map<String, dynamic> map) {
    return PageData(
      allFeatured:
          (map['all_featured'] as List<dynamic>?)
              ?.map((item) => SectionData.fromMap(item['value']))
              .toList() ??
          [],
      featuredCardMainHeading: map['featured_card_main_heading'] ?? '',
      featuredCardMainSubheading: map['featured_card_main_subheading'] ?? '',
      heroHeadline: map['hero_headline'] ?? '',
      heroSearchText: map['hero_search_text'] ?? '',
      heroRoleId: map['hero_role_id'] ?? '',
      heroSubHeadline: map['hero_sub_headline'] ?? '',
      heroUserDataId: map['hero_userdata_id'] ?? '',
      chatBoxImage: map['chat_box_image'] ?? '',
      chatStartText: map['chat_start_text'] ?? '',
      anonymousUserDataId: map['anonymous_userdataid'] ?? '',
      title: map['title'] ?? '',
    );
  }
}
