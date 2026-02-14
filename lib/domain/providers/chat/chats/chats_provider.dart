import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';

part 'chats_provider.g.dart';

@riverpod
Future<Map<String, dynamic>> addOpenAiMessage(
  Ref ref, {
  required String myUserDataId,
  required String myPageId,
  required String otherUserDataId,
  required String otherUserId,
  required String otherPageId,
  required String sessionId,
  required String answer,
  required String prompt,
  required String backStory,
  required bool isSent,
  required String chatId,
  required String messageType,
  required List responses,
  required List<Map<String, dynamic>> previousChats,
  String userRole = "",
  String roleDescription = "",
  String backText = "",
  String askedUser = "",
  String otherUser = "",
}) async {
  return await NewFirebaseChats.addOpenAiMessage(
    roleDescription: roleDescription,
    userRole: userRole,
    responses: responses,
    prompt: prompt,
    otherUserId: otherUserId,
    sessionId: sessionId,
    myUserDataId: myUserDataId,
    backText: backText,
    askedUser: askedUser,
    otherUser: otherUser,
    backStory: backStory,
    isSent: isSent,
    otherUserDataId: otherUserDataId,
    chatId: chatId,
    previousChats: previousChats,
    messageType: messageType,
  );
}

@riverpod
Future<Map<String, String>> addGeminiMessage(
  Ref ref, {
  required String myUserDataId,
  required String otherPageId,
  required String sessionId,
  required String answer,
  required String prompt,
  String backText = "",
  String askedUser = "",
  required String backStory,
  String otherUser = "",
}) async {
  return await NewFirebaseChats.addGeminiMessage(
    otherPageId: otherPageId,
    prompt: prompt,
    sessionId: sessionId,
    myUserDataId: myUserDataId,
    answer: answer,
    backText: backText,
    otherUser: otherUser,
    askedUser: askedUser,
    backStory: backStory,
  );
}

@riverpod
Future<String> addChat(
  Ref ref, {
  required String userDataId,
  required String otherUserDataId,
  required String sessionId,
  required String userInput,
  required bool isSent,
  required String messageType,
  String appResponse = "",
}) async {
  return await NewFirebaseChats.addChat(
    sessionId: sessionId,
    userDataId: userDataId,
    appResponse: appResponse,
    userInput: userInput,
    isSent: isSent,
    messageType: messageType,
    otherUserDataId: otherUserDataId,
  );
}

@riverpod
Future<List<String>> getChatsUserNames(Ref ref) async {
  return await NewFirebaseChats.getChatsUserNames();
}

@riverpod
Stream<List<Map<String, dynamic>>> streamAllChats(
  StreamAllChatsRef streamUserLinksRef,
) {
  return NewFirebaseChats.getAllChatsStream();
}

@riverpod
Stream<List<Map<String, dynamic>>> streamMyChats(
  Ref streamUserLinksRef, {
  required List<String> userDataList,
}) {
  return NewFirebaseChats.getMyChatsStream(userDataList);
}

@riverpod
Stream<List<Map<String, dynamic>>> streamAllNewChats(Ref streamUserLinksRef) {
  return NewFirebaseChats.getAllChatsStream();
}

@riverpod
Future<List<Map<String, dynamic>>> getNewFutureChats(
  Ref ref, {
  required String userId,
  required String otherUserDataId,
  required String sessionId,
  required bool isSent,
}) async {
  return await NewFirebaseChats.getFutureChats(
    otherUserDataId: otherUserDataId,
    sessionId: sessionId,
    userId: userId,
    isSent: isSent,
  );
}

@riverpod
Future<List<Map<String, dynamic>>> getNewPageChats(
  Ref ref, {
  required String userId,
}) async {
  return await NewFirebaseChats.getPageChats(userId: userId);
}

@riverpod
Future<List<Map<String, dynamic>>> getNewSessionChats(
  Ref ref, {
  required String userId,
  required String otherUserDataId,
  required int sessionLimit,
}) async {
  return await NewFirebaseChats.getSessionChats(
    otherUserDataId: otherUserDataId,
    userId: userId,
    limit: sessionLimit,
  );
}

@riverpod
Future<int> getNewChatsPageCount(Ref ref, {required String userDataId}) async {
  return await NewFirebaseChats.getChatsPageCount(userDataId);
}

@riverpod
Future<int> getNewTotalLikedProfileCount(
  Ref ref, {
  required String userDataId,
}) async {
  return await NewFirebaseChats.getTotalLikedProfileCount(userDataId);
}

@riverpod
Future<String> addChatUser(
  Ref ref, {
  required String userDataId,
  required String otherUserDataId,
  required Timestamp time,
  required String otherUserName,
  required String promptOrPost,
  required String username,
  required String sessionId,
  required bool isPost,
}) async {
  return await NewFirebaseChats.addChatUser(
    userDataId: userDataId,
    otherUserDataId: otherUserDataId,
    time: time,
    otherUserName: otherUserName,
    promptOrPost: promptOrPost,
    username: username,
    isPost: isPost,
    sessionId: sessionId,
  );
}
