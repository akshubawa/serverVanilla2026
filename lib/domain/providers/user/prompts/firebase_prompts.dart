import 'package:servervanilla2026/data/firebase/user/personal/firebase_prompts.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:servervanilla2026/domain/models/user/prompts/prompts_qs_model.dart';

part 'firebase_prompts.g.dart';

@riverpod
Future<String> addPrompt(
  AddPromptRef ref, {
  required PromptsModel prompt,
  required String userDataId,
  required String userName,
}) async {
  return await FirebasePrompts.addPrompts(
    promptsModel: prompt,
    userDataId: userDataId,
    userName: userName,
  );
}

@riverpod
Future<void> addResponse(
  AddResponseRef addResponseRef, {
  required String promptId,
  required String responses,
  required String userDataId,
}) {
  return FirebasePrompts.addResponse(
    promptId: promptId,
    response: responses,
    userDataId: userDataId,
  );
}

@riverpod
Future<List<Map<String, dynamic>>> getUserPrompts(
  GetUserPromptsRef ref, {
  required String userDataId,
  required String language,
}) {
  return FirebasePrompts.getUserPagePrompts(
    userDataId: userDataId,
    language: language,
  );
}

@riverpod
Future<void> updateResponses(
  UpdateResponsesRef updateResponsesRef, {
  required String response,
  required String userDataId,
  required String promptsId,
  required int index,
}) async {
  return await FirebasePrompts.updateResponses(
    response: response,
    promptsId: promptsId,
    index: index,
    userDataId: userDataId,
  );
}

@riverpod
Future<void> updatePrompt(
  UpdatePromptRef ref, {
  required String promptId,
  required String prompt,
  required String userDataId,
}) async {
  return await FirebasePrompts.updatePrompt(
    promptId: promptId,
    prompt: prompt,
    userDataId: userDataId,
  );
}

@riverpod
Future<void> deletePrompts(
  DeletePromptsRef ref, {
  required String promptId,
  required String userDataId,
}) {
  return FirebasePrompts.deletePrompt(
    promptId: promptId,
    userDataId: userDataId,
  );
}

@riverpod
Future<void> deleteResponses(
  DeleteResponsesRef ref, {
  required String promptId,
  required int index,
  required String userDataId,
}) {
  return FirebasePrompts.deleteResponse(
    promptId: promptId,
    index: index,
    userDataId: userDataId,
  );
}

@riverpod
Future<void> deleteUserDataPrompts(
  DeleteUserDataPromptsRef addResponseRef, {
  required String userDataId,
}) {
  return FirebasePrompts.deleteUserDataPrompts(userDataId: userDataId);
}
