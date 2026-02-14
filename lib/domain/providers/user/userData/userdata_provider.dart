import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';

part 'userdata_provider.g.dart';

@riverpod
Future<String> addUserData(
  AddUserDataRef ref, {
  required UserData userInfo,
}) async {
  return await FirebaseUserData.addUser(userInfo);
}

@riverpod
Future<UserData?> getUserData(
  GetUserDataRef ref, {
  required String userId,
}) async {
  return await FirebaseUserData.getUserData(userId);
}

@riverpod
Future<void> updateDescription(
  UpdateDescriptionRef ref, {
  required String userId,
  required String description,
}) async {
  return await FirebaseUserData.updateDescription(userId, description);
}

@riverpod
Future<void> updateKnowledgeBase(
  UpdateKnowledgeBaseRef ref, {
  required String userDataId,
  required String knowledgeBase,
}) async {
  return await FirebaseUserData.updateKnowledgeBase(userDataId, knowledgeBase);
}

@riverpod
Future<void> updatebackStory(
  UpdatebackStoryRef ref, {
  required String userId,
  required String backStory,
}) async {
  return await FirebaseUserData.updatebackStory(userId, backStory);
}

@riverpod
Future<void> updatePersona(
  UpdatePersonaRef ref, {
  required String userId,
  required String persona,
}) async {
  return await FirebaseUserData.updatePersona(userId, persona);
}

@riverpod
Future<void> updateTagline(
  UpdateTaglineRef ref, {
  required String userId,
  required String tagLine,
}) async {
  return await FirebaseUserData.updateTagline(userId, tagLine);
}

@riverpod
Future<UserData?> getUserNamesData(
  GetUserNamesDataRef ref, {
  required String userName,
}) async {
  return await FirebaseUserData.getUserNameData(userName);
}

@riverpod
Future<UserData?> getUserDataUsingUserId(
  GetUserDataUsingUserIdRef ref, {
  required String userId,
}) async {
  return await FirebaseUserData.getUserDataUsingUserId(userId);
}

@riverpod
Future<UserData?> getUserDataUsingDataId(
  GetUserDataUsingDataIdRef ref, {
  required String userDataId,
}) async {
  return await FirebaseUserData.getUserDataUsingDataId(userDataId);
}

@riverpod
Future<void> updateUserDataProfile(
  UpdateUserDataProfileRef ref, {
  required String userDataId,
  required String userProfileLink,
}) async {
  return await FirebaseUserData.updateUserProfile(
    userDataId: userDataId,
    userProfileLink: userProfileLink,
  );
}

@riverpod
Future<void> updateUserName(
  UpdateUserNameRef ref, {
  required String userdataId,
  required String userName,
}) async {
  return await FirebaseUserData.updateUserName(
    userName: userName,
    userdataId: userdataId,
  );
}

@riverpod
Future<void> rateResponse(
  RateResponseRef ref, {
  required String userId,
  required String chatId,
  required double stars,
}) async {
  return await FirebaseUserData.rateResponse(userId, chatId, stars);
}

@riverpod
Future<List<Map<String, dynamic>>> getAllUserData(GetAllUserDataRef ref) async {
  return await FirebaseUserData.getAllUserData();
}

@riverpod
Future<List<String>> fetchUsernames(FetchUsernamesRef ref) async {
  return await FirebaseUserData.fetchListUsernames();
}

@riverpod
Future<bool> isFollowing(
  IsFollowingRef ref, {
  required String userDataId,
  required String followingUserDataId,
}) async {
  return await FirebaseUserData.isFollowing(
    followingUserDataId: followingUserDataId,
    userDataId: userDataId,
  );
}

@riverpod
Future<void> followUser(
  FollowUserRef followUserRef, {
  required String followingUserDataId,
  required String myUserDataId,
}) async {
  return await FirebaseUserData.followUser(
    followingUserDataId: followingUserDataId,
    myUserDataId: myUserDataId,
  );
}

@riverpod
Future<void> unfollowUser(
  UnfollowUserRef ref, {
  required String followingUserDataId,
  required String myUserDataId,
}) async {
  return await FirebaseUserData.unfollowUser(
    followingUserDataId: followingUserDataId,
    myUserDataId: myUserDataId,
  );
}

@riverpod
Future<void> likedProfile(
  LikedProfileRef ref, {
  required String userDataId,
  required String otherUserDataId,
  bool superLiked = false,
  bool liked = false,
  bool disLiked = false,
}) async {
  return await FirebaseUserData.likedProfile(
    userDataId: userDataId,
    superLiked: superLiked,
    liked: liked,
    disLiked: disLiked,
    otherUserDataId: otherUserDataId,
  );
}

@riverpod
Future<Map<String, bool>> getLikedStatus(
  GetLikedStatusRef ref, {
  required String myUserDataId,
  required String otherUserDataId,
}) async {
  return await FirebaseUserData.getLikedStatus(
    myUserDataId: myUserDataId,
    otherUserDataId: otherUserDataId,
  );
}

@riverpod
Future<void> deleteUserDataSubcollection(
  DeleteUserDataSubcollectionRef ref, {
  required String userDataId,
  required String subCollection,
}) async {
  return await FirebaseUserData.deleteUserDataSubcollection(
    userDataId: userDataId,
    subcollectionName: subCollection,
  );
}

@riverpod
Future<void> deleteUserData(
  DeleteUserDataRef ref, {
  required String userDataId,
}) async {
  return await FirebaseUserData.deleteUserDataCollection(
    userDataId: userDataId,
  );
}

@riverpod
Stream<List<Map<String, dynamic>>> streamAllUsersData(
  StreamAllUsersDataRef streamUserLinksRef,
) {
  return FirebaseUserData.getAllUserDataStream();
}

@riverpod
Stream<List<Map<String, dynamic>>> streamMyUsersData(
  StreamMyUsersDataRef streamMyUserDataRef, {
  required List<String> userDataList,
}) {
  return FirebaseUserData.getMyUserDataStream(userDataList);
}
