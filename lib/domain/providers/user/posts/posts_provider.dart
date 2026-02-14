import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_post.dart';
import 'package:servervanilla2026/domain/models/user/posts/post_model.dart';

part 'posts_provider.g.dart';

@riverpod
Future<List<PostModel>> fetchPostsUser(
  FetchPostsUserRef ref, {
  required String userDataId,
  required String language,
}) async {
  return await FirebasePosts.fetchPostsUser(userDataId, language);
}

@riverpod
Future<String> addPostCollection(
  AddPostCollectionRef ref, {
  required PostModel postCollection,
  required String userName,
  required String userDataId,
}) {
  return FirebasePosts.addPostCollection(
    userName: userName,
    userDataId: userDataId,
    postCollection: postCollection,
  );
}

@riverpod
Future<void> editPostCollection(
  EditPostCollectionRef ref, {
  required PostModel postCollection,
  required String userDataId,
  required int newPosition,
}) {
  return FirebasePosts.editPostCollection(
    postCollection: postCollection,
    userDataId: userDataId,
    newPosition: newPosition,
  );
}

@riverpod
Future<void> deleteUserDataPosts(
  DeleteUserDataPostsRef addResponseRef, {
  required String userDataId,
}) {
  return FirebasePosts.deleteUserDataPost(userDataId: userDataId);
}

@riverpod
Future<void> deletePost(
  DeletePostRef ref, {
  required String postId,
  required String userDataId,
}) async {
  return await FirebasePosts.deletePost(postId: postId, userDataId: userDataId);
}
