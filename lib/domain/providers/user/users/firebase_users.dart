import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_user.dart';
import 'package:servervanilla2026/domain/models/user/users/user_model.dart';

part 'firebase_users.g.dart';

@riverpod
Future<void> addUser(AddUserRef ref, {required UserModel userInfo}) async {
  return await FirebaseUser.addUser(userInfo);
}

@riverpod
Future<void> updateUserFollowers(
  UpdateUserFollowersRef ref, {
  required String visitorId,
  required String myUserId,
}) async {
  return await FirebaseUser.updateFollowing(myUserId, visitorId);
}

@riverpod
Future<List<Map<String, dynamic>>> allUsersFuture(
  AllUsersFutureRef streamUserLinksRef,
) {
  return FirebaseUser.getAllUsersFuture();
}

@riverpod
Future<void> updateUserProfile(
  UpdateUserProfileRef ref, {
  required String? uid,
  required String profileUrl,
}) async {
  return await FirebaseUser.updateProfile(uid, profileUrl);
}

@riverpod
Future<void> updatePage(
  UpdatePageRef ref, {
  required String? uid,
  required String pageId,
}) async {
  return await FirebaseUser.updatePageId(uid, pageId);
}

@riverpod
Future<void> updateBio(
  UpdateBioRef ref, {
  required String? uid,
  required String bio,
}) async {
  return await FirebaseUser.updateBio(uid, bio);
}

@riverpod
Stream<List<Map<String, dynamic>>> streamAllUsers(
  StreamAllUsersRef streamUserLinksRef,
) {
  return FirebaseUser.getAllUsers();
}

@riverpod
Stream<String> streamUserBio(
  StreamUserBioRef streamUserBioRef, {
  required String userId,
}) {
  return FirebaseUser.streamUserBio(userId);
}

@riverpod
Future<void> deleteUser(DeleteUserRef ref, {required String userId}) async {
  return await FirebaseUser.deleteUserCollection(userId);
}
