import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'shared_auth.g.dart';

@riverpod
Future<void> saveUser(SaveUserRef saveUserRef, String currentUser) async {
  await prefs()!.setString('currentUserData', currentUser);
}

@riverpod
Future<void> saveLanguage(
    SaveLanguageRef saveLanguageRef, Locale selectedLocale) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('selectedLanguage', selectedLocale.languageCode);
}

@riverpod
Future<Locale> getLanguage(GetLanguageRef getLanguageRef) async {
  final prefs = await SharedPreferences.getInstance();
  final languageCode =
      prefs.getString('selectedLanguage') ?? 'en'; 
  return Locale(languageCode);
}

@riverpod
Future<void> saveLanguageCode(
    SaveLanguageCodeRef saveLanguageCodeRef, String languageCode) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('languageCode', languageCode);
}

@riverpod
Future<String> getLanguageCode(GetLanguageCodeRef getLanguageCodeRef) async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getString('languageCode') ?? 'en'; 
}

@riverpod
Future<void> setIsAdmin(SetIsAdminRef isAdminRef,
    {required bool isAdmin}) async {
  await prefs()!.setBool('isAdmin', isAdmin);
}

@riverpod
bool getIsAdmin(GetIsAdminRef getIsAdminRef) {
  return prefs()!.getBool('isAdmin') ?? false;
}

@riverpod
Future<bool> clearIsAdmin(ClearIsAdminRef clearIsAdminRef) async {
  return prefs()!.remove('isAdmin');
}

@riverpod
String getUser(GetUserRef getUserRef) {
  return prefs()!.getString('currentUserData') ?? "";
}

@riverpod
Future<bool> removeUser(RemoveUserRef removeUserRef) {
  return prefs()!.remove('currentUserData');
}

@riverpod
Future<void> clearUser(ClearUserRef clearUserRef) {
  return prefs()!.clear();
}

@riverpod
Future<void> saveUserCollection(
    SaveUserCollectionRef saveUserCollectionRef, List<String> currentUserData) {
  return prefs()!.setStringList('userCollection', currentUserData);
}

@riverpod
List<String> getUserCollection(
    GetUserCollectionRef getUserCollection, List<String> currentUserData) {
  return prefs()!.getStringList('userCollection') ?? [];
}

@riverpod
Future<bool> removeUserCollection(
    RemoveUserCollectionRef removeUserCollectionRef) {
  return prefs()!.remove('userCollection');
}

@riverpod
Future<void> saveUserData(
    SaveUserDataRef saveUserDataRef, List<String> currentUserData) async {
  await prefs()!.setStringList('currentUserList', currentUserData);
}

@riverpod
List<String> getCurrentUserData(GetCurrentUserDataRef getUserDataRef) {
  return prefs()!.getStringList('currentUserList') ?? [];
}

@riverpod
Future<bool> removeUserData(RemoveUserDataRef removeUserDataRef) {
  return prefs()!.remove('currentUserList');
}

@riverpod
Future<void> setCurrentUserDataId(SetCurrentUserDataIdRef ref,
    {required String currentUserId}) async {
  await prefs()!.setString('currentUserDataId', currentUserId);
}

@riverpod
String getCurrentUserDataId(
  GetCurrentUserDataIdRef ref,
) {
  return prefs()!.getString('currentUserDataId') ?? "";
}

@riverpod
Future<bool> removeCurrentUserDataId(RemoveCurrentUserDataIdRef ref) {
  return prefs()!.remove('currentUserDataId');
}

class SharedPrefs {
  static SharedPreferences? prefs;

  Future<void> init() async {
    prefs = await SharedPreferences.getInstance();
  }
}

SharedPreferences? prefs() => SharedPrefs.prefs;
