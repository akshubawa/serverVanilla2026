import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:servervanilla2026/data/firebase/admin/mails/firebase_mail.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_search.dart';
import 'package:servervanilla2026/domain/models/admin/mail/mail_model.dart';
import 'package:servervanilla2026/domain/models/chats/message/message_add_model.dart';
import 'package:servervanilla2026/domain/models/chats/search/search_model.dart';

part 'firebase_admin.g.dart';

@riverpod
bool isUserCheck(IsUserCheckRef ref, {required bool isUser}) {
  return isUser;
}

@riverpod
Future<void> addtoMail(AddtoMailRef ref, {required MailModel mail}) async {
  return await FirebaseMail.addMail(mail);
}

@riverpod
Future<void> addSearch(AddSearchRef ref, {required SearchModel search}) async {
  return await FirebaseSearch.addToSearch(search);
}

@riverpod
Stream<List<DocumentSnapshot>> streamSearch(
  StreamSearchRef streamUserLinksRef,
) {
  return FirebaseSearch.streamCollection();
}

@riverpod
Stream<List<DocumentSnapshot>> streamUserSearch(
  StreamUserSearchRef streamUserSearchRef, {
  required List<String> userDataList,
}) {
  return FirebaseSearch.streamUserSearchCollection(userDataList);
}

@riverpod
Stream<List<MessageAdd>> streamUserMails(
  StreamUserMailsRef streamUserMailsRef, {
  required String email,
}) {
  return FirebaseMail.getMailStream(email);
}
