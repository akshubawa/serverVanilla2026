import 'dart:convert';

class HeroSection {
  final String? backgroundImage;
  final String? callToAction;
  final String? callToActionLink;
  final String headline;
  final String subhead;

  HeroSection({
    this.backgroundImage,
    this.callToAction,
    this.callToActionLink,
    required this.headline,
    required this.subhead,
  });

  HeroSection copyWith({
    String? backgroundImage,
    String? callToAction,
    String? callToActionLink,
    String? headline,
    String? subhead,
  }) {
    return HeroSection(
      backgroundImage: backgroundImage ?? this.backgroundImage,
      callToAction: callToAction ?? this.callToAction,
      callToActionLink: callToActionLink ?? this.callToActionLink,
      headline: headline ?? this.headline,
      subhead: subhead ?? this.subhead,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'backgroundImage': backgroundImage,
      'callToAction': callToAction,
      'callToActionLink': callToActionLink,
      'headline': headline,
      'subhead': subhead,
    };
  }

  factory HeroSection.fromMap(Map<String, dynamic> map) {
    return HeroSection(
      backgroundImage: map['backgroundImage'] != null
          ? map['backgroundImage'] as String
          : null,
      callToAction:
          map['callToAction'] != null ? map['callToAction'] as String : null,
      callToActionLink: map['callToActionLink'] != null
          ? map['callToActionLink'] as String
          : null,
      headline: map['headline'] as String,
      subhead: map['subhead'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory HeroSection.fromJson(String source) =>
      HeroSection.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'HeroSection(backgroundImage: $backgroundImage, callToAction: $callToAction, callToActionLink: $callToActionLink, headline: $headline, subhead: $subhead)';
  }

  @override
  bool operator ==(covariant HeroSection other) {
    if (identical(this, other)) return true;

    return other.backgroundImage == backgroundImage &&
        other.callToAction == callToAction &&
        other.callToActionLink == callToActionLink &&
        other.headline == headline &&
        other.subhead == subhead;
  }

  @override
  int get hashCode {
    return backgroundImage.hashCode ^
        callToAction.hashCode ^
        callToActionLink.hashCode ^
        headline.hashCode ^
        subhead.hashCode;
  }
}
