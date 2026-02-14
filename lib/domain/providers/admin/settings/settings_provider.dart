import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:servervanilla2026/data/firebase/admin/settings/firebase_settings.dart';

part 'settings_provider.g.dart';

@riverpod
Future<bool> checkAdminUser(CheckAdminUserRef ref, {required String userId}) {
  return FirebaseSettings.checkAdminUserId(userId);
}

@riverpod
Future<bool> checkIsOpenAi(CheckIsOpenAiRef ref) {
  return FirebaseSettings.checkIsOpenAi();
}

@riverpod
Future<bool> checkHomeUser(CheckHomeUserRef ref, {required String userId}) {
  return FirebaseSettings.checkHomeUserId(userId);
}

@riverpod
Future<bool> checkHomeUserData(
  CheckHomeUserDataRef ref, {
  required String userDataId,
}) {
  return FirebaseSettings.checkHomeUserDataId(userDataId);
}

@riverpod
Future<void> removeUserIdFromAdminUser(
  RemoveUserIdFromAdminUserRef ref, {
  required String removeUserId,
}) {
  return FirebaseSettings.removeUserIdFromAdminUser(removeUserId);
}

@riverpod
Future<String> getHomeUserDataId(GetHomeUserDataIdRef ref) async {
  return await FirebaseSettings.getHomeUserDataId();
}

@riverpod
Future<List<String>> getUserTypesFromSettings(
  GetUserTypesFromSettingsRef ref,
) async {
  return await FirebaseSettings.getUserTypesFromSettings();
}

@riverpod
Future<void> addUserIdToAdminUser(
  AddUserIdToAdminUserRef ref, {
  required String userId,
}) async {
  return await FirebaseSettings.addUserIdToAdminUser(userId);
}

@riverpod
Future<void> updateHomeUser(
  UpdateHomeUserRef ref, {
  required String userId,
}) async {
  return await FirebaseSettings.updateHomeUser(userId);
}

@riverpod
Future<void> updateHomeUserDataId(
  UpdateHomeUserDataIdRef ref, {
  required String userId,
  required String userDataId,
  required String userName,
}) async {
  return await FirebaseSettings.updateHomeUserDataId(
    userId,
    userDataId,
    userName,
  );
}

@riverpod
Stream<dynamic> streamFeaturedData(StreamFeaturedDataRef ref) {
  return FirebaseSettings.streamFeaturedData();
}

@riverpod
Stream<dynamic> streamCategoryData(StreamCategoryDataRef ref) {
  return FirebaseSettings.streamCategoryData();
}

@riverpod
Stream<dynamic> streamTrySayingData(StreamTrySayingDataRef ref) {
  return FirebaseSettings.streamTrySayingData();
}
