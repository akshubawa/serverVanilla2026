import 'dart:convert';

class LikedProfile {
  String userDataId;
  bool superLiked;
  bool liked;
  bool disLiked;
  LikedProfile({
    required this.userDataId,
    required this.superLiked,
    required this.liked,
    required this.disLiked,
  });

  LikedProfile copyWith({
    String? userDataId,
    bool? superLiked,
    bool? liked,
    bool? disLiked,
  }) {
    return LikedProfile(
      userDataId: userDataId ?? this.userDataId,
      superLiked: superLiked ?? this.superLiked,
      liked: liked ?? this.liked,
      disLiked: disLiked ?? this.disLiked,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'userDataId': userDataId,
      'superLiked': superLiked,
      'liked': liked,
      'disLiked': disLiked,
    };
  }

  factory LikedProfile.fromMap(Map<String, dynamic> map) {
    return LikedProfile(
      userDataId: map['userDataId'] as String,
      superLiked: map['superLiked'] as bool,
      liked: map['liked'] as bool,
      disLiked: map['disLiked'] as bool,
    );
  }

  String toJson() => json.encode(toMap());

  factory LikedProfile.fromJson(String source) =>
      LikedProfile.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'LikedProfile(userDataId: $userDataId, superLiked: $superLiked, liked: $liked, disLiked: $disLiked)';
  }

  @override
  bool operator ==(covariant LikedProfile other) {
    if (identical(this, other)) return true;

    return other.userDataId == userDataId &&
        other.superLiked == superLiked &&
        other.liked == liked &&
        other.disLiked == disLiked;
  }

  @override
  int get hashCode {
    return userDataId.hashCode ^
        superLiked.hashCode ^
        liked.hashCode ^
        disLiked.hashCode;
  }
}
