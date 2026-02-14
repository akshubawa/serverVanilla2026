import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:servervanilla2026/data/firebase/user/details/firebase_userdemands.dart';

part 'userdemands_provider.g.dart';

@riverpod
Stream<List<Map<String, dynamic>>> streamAllUserDemands(
  StreamAllUserDemandsRef streamUserDemandsRef,
) {
  return FirebaseUserDemands.getAllUserDemandsStream();
}
