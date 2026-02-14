// import 'dart:convert';

// import 'package:flutter/foundation.dart';

// class PostCollection {
//   String postId;
//   String userDataId;
//   List<PostCollection> posts;
//   PostCollection({
//     required this.postId,
//     required this.userDataId,
//     required this.posts,
//   });

//   PostCollection copyWith({
//     String? postId,
//     String? userDataId,
//     List<PostCollection>? posts,
//   }) {
//     return PostCollection(
//       postId: postId ?? this.postId,
//       userDataId: userDataId ?? this.userDataId,
//       posts: posts ?? this.posts,
//     );
//   }

//   Map<String, dynamic> toMap() {
//     return <String, dynamic>{
//       'postId': postId,
//       'userDataId': userDataId,
//       'posts': posts.map((x) => x.toMap()).toList(),
//     };
//   }

//   factory PostCollection.fromMap(Map<String, dynamic> map) {
//     return PostCollection(
//       postId: map['postId'] as String,
//       userDataId: map['userDataId'] as String,
//       posts: List<PostCollection>.from(
//         (map['posts'] as List<int>).map<PostCollection>(
//           (x) => PostCollection.fromMap(x as Map<String, dynamic>),
//         ),
//       ),
//     );
//   }

//   String toJson() => json.encode(toMap());

//   factory PostCollection.fromJson(String source) =>
//       PostCollection.fromMap(json.decode(source) as Map<String, dynamic>);

//   @override
//   String toString() =>
//       'PostCollection(postId: $postId, userDataId: $userDataId, posts: $posts)';

//   @override
//   bool operator ==(covariant PostCollection other) {
//     if (identical(this, other)) return true;

//     return other.postId == postId &&
//         other.userDataId == userDataId &&
//         listEquals(other.posts, posts);
//   }

//   @override
//   int get hashCode => postId.hashCode ^ userDataId.hashCode ^ posts.hashCode;
// }
