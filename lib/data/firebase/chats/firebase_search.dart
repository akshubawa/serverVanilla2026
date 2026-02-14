import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:servervanilla2026/domain/models/chats/search/search_model.dart';

class FirebaseSearch {
  static final fireStoreSearchCollection = FirebaseFirestore.instance
      .collection("searches");

  static Future<void> addToSearch(SearchModel searchInfo) async {
    return await fireStoreSearchCollection.add(searchInfo.toMap()).then((
      DocumentReference doc,
    ) {
      fireStoreSearchCollection.doc(doc.id).update({"searchId": doc.id});
    });
  }

  static Stream<List<DocumentSnapshot>> streamCollection() {
    return fireStoreSearchCollection
        .orderBy("timeStamp", descending: true)
        .snapshots()
        .map((querySnapshot) => querySnapshot.docs);
  }

  static Stream<List<DocumentSnapshot>> streamUserSearchCollection(
    List<String> userDataIds,
  ) {
    try {
      if (userDataIds.isEmpty) {
        return Stream.value([]);
      }

      return fireStoreSearchCollection
          .where("userDataId", whereIn: userDataIds)
          .orderBy("timeStamp", descending: true)
          .snapshots()
          .handleError((error, stackTrace) {})
          .map((querySnapshot) {
            return querySnapshot.docs;
          });
    } catch (e) {
      return Stream.value([]);
    }
  }

  static Future<void> deleteTroplSearchDocuments() async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    CollectionReference searchesCollection = firestore.collection('searches');

    List<String> usersToDelete = [
      'troplaiRetail',
      'troplaiBanking',
      'troplaiTravel',
      'troplaiRealEstate',
      'troplaiGovernment',
      'troplaiInsurance',
      'troplaiHealthcare',
      'troplaiEducation',
      'troplaiCommunication',
      'troplaiDemo',
      'troplaiConsumergoods',
      'troplaiHospitality',
      'troplaiLifeScience',
    ];

    try {
      QuerySnapshot searchedUserSnapshot = await searchesCollection
          .where('searchedUser', whereIn: usersToDelete)
          .get();

      for (QueryDocumentSnapshot doc in searchedUserSnapshot.docs) {
        await doc.reference.delete();
      }

      QuerySnapshot searchingUserSnapshot = await searchesCollection
          .where('searchingUser', whereIn: usersToDelete)
          .get();

      for (QueryDocumentSnapshot doc in searchingUserSnapshot.docs) {
        await doc.reference.delete();
      }

      print(
        'Documents deleted successfully where searchedUser or searchingUser is from the specified list.',
      );
    } catch (e) {
      print('Error deleting documents: $e');
    }
  }

  static Future<void> deleteDocumentsBeforeTimestamp(
    Timestamp deleteBeforeTimestamp,
  ) async {
    try {
      CollectionReference searchesCollection = FirebaseFirestore.instance
          .collection('searches');

      QuerySnapshot snapshot = await searchesCollection
          .where('timeStamp', isLessThan: deleteBeforeTimestamp)
          .get();

      for (QueryDocumentSnapshot doc in snapshot.docs) {
        await doc.reference.delete();
      }
      print('Documents deleted successfully');
    } catch (e) {
      print('Error deleting documents: $e');
    }
  }

  static Future<void> updateSearchDocuments({
    required String searchedUser,
    required String searchingUser,
    required String newSearchingUserDataId,
  }) async {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    final CollectionReference searches = firestore.collection('searches');

    try {
      final QuerySnapshot querySnapshot = await searches
          .where('searchedUser', isEqualTo: searchedUser)
          .where('searchingUser', isEqualTo: searchingUser)
          .get();

      if (querySnapshot.docs.isEmpty) {
        print('No documents found with the given criteria.');
        return;
      }
      for (QueryDocumentSnapshot doc in querySnapshot.docs) {
        await doc.reference.update({
          'searchingUserDataId': newSearchingUserDataId,
        });
      }

      print('Documents successfully updated.');
    } catch (e) {
      print('Error updating documents: $e');
    }
  }

  static Future<void> deleteSearchesBySearchedUser(String searchedUser) async {
    CollectionReference searchesCollection = fireStoreSearchCollection;

    try {
      QuerySnapshot querySnapshot = await searchesCollection
          .where('searchedUser', isEqualTo: searchedUser)
          .get();

      WriteBatch batch = FirebaseFirestore.instance.batch();

      for (QueryDocumentSnapshot document in querySnapshot.docs) {
        batch.delete(document.reference);
      }

      await batch.commit();

      print('Documents deleted successfully');
    } catch (e) {
      print('Error deleting documents: $e');
    }
  }

  static Future<void> deleteSearchesBySearchingUser({
    required String searchingUser,
  }) async {
    CollectionReference searchesCollection = fireStoreSearchCollection;

    try {
      QuerySnapshot querySnapshot = await searchesCollection
          .where('searchingUser', isEqualTo: searchingUser)
          .get();

      WriteBatch batch = FirebaseFirestore.instance.batch();

      for (QueryDocumentSnapshot document in querySnapshot.docs) {
        batch.delete(document.reference);
      }

      await batch.commit();

      print('Documents deleted successfully');
    } catch (e) {
      print('Error deleting documents: $e');
    }
  }

  static Future<List<Map<String, dynamic>>> getDocumentsBySearch({
    required String searchedUserDataId,
  }) async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    CollectionReference searchesCollection = firestore.collection('searches');

    Query query;
    if (searchedUserDataId.isNotEmpty) {
      query = searchesCollection.where(
        'userDataId',
        isEqualTo: searchedUserDataId,
      );
    } else {
      return [];
    }

    QuerySnapshot querySnapshot = await query.get();
    List<Map<String, dynamic>> results = querySnapshot.docs
        .map((doc) => doc.data() as Map<String, dynamic>)
        .toList();

    return results;
  }

  static Future<void> deleteSearchByUserDataId({
    required String userDataId,
  }) async {
    try {
      final CollectionReference searchesCollection = FirebaseFirestore.instance
          .collection('searches');

      QuerySnapshot userDataIdSnapshot = await searchesCollection
          .where('userDataId', isEqualTo: userDataId)
          .get();

      for (QueryDocumentSnapshot doc in userDataIdSnapshot.docs) {
        await searchesCollection.doc(doc.id).delete();
      }

      QuerySnapshot searchingUserDataIdSnapshot = await searchesCollection
          .where('searchingUserDataId', isEqualTo: userDataId)
          .get();

      for (QueryDocumentSnapshot doc in searchingUserDataIdSnapshot.docs) {
        await searchesCollection.doc(doc.id).delete();
      }

      print('Documents with ID "$userDataId" deleted.');
    } catch (e) {
      print('Error deleting documents: $e');
    }
  }

  static Future<void> updateSearchedUser({
    required String userDataId,
    required String newSearchedUserValue,
  }) async {
    try {
      final CollectionReference searchesCollection = FirebaseFirestore.instance
          .collection('searches');
      QuerySnapshot querySnapshot = await searchesCollection
          .where('userDataId', isEqualTo: userDataId)
          .get();

      if (querySnapshot.docs.isEmpty) {
        print('No document found with userDataId: $userDataId');
        return;
      }

      for (QueryDocumentSnapshot doc in querySnapshot.docs) {
        await searchesCollection.doc(doc.id).update({
          'searchedUser': newSearchedUserValue,
        });
      }

      print('SearchedUser updated $userDataId');
    } catch (e) {
      print('Error updating searchedUser: $e');
    }
  }

  static Future<void> updateSearchingUserDataId({
    required String searchingUserDataId,
    required String newSearchingUserValue,
  }) async {
    try {
      final CollectionReference searchesCollection = FirebaseFirestore.instance
          .collection('searches');
      QuerySnapshot querySnapshot = await searchesCollection
          .where('searchingUserDataId', isEqualTo: searchingUserDataId)
          .get();

      if (querySnapshot.docs.isEmpty) {
        print(
          'No document found for searchingUserDataId : $searchingUserDataId',
        );
        return;
      }

      for (QueryDocumentSnapshot doc in querySnapshot.docs) {
        await searchesCollection.doc(doc.id).update({
          'searchingUser': newSearchingUserValue,
        });
      }

      print('SearchingUser updated $searchingUserDataId');
    } catch (e) {
      print('Error updating searchedUser: $e');
    }
  }

  Future<void> cleanInvalidSearchesBatch(int limit) async {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    try {
      final userDataSnapshot = await firestore.collection('userData').get();
      final Set<String> userDataIds = userDataSnapshot.docs
          .map((doc) => doc.id)
          .toSet();

      final searchesSnapshot = await firestore
          .collection('searches')
          .limit(limit)
          .get();

      for (var searchDoc in searchesSnapshot.docs) {
        final searchUserDataId = searchDoc.data()['userDataId'] as String?;
        if (searchUserDataId != null &&
            !userDataIds.contains(searchUserDataId)) {
          print("SearchUserDataId $searchUserDataId");
          await firestore.collection('searches').doc(searchDoc.id).delete();
          print('Deleted invalid search document: ${searchDoc.id}');
        }
      }

      print('Batch clean-up completed.');
    } catch (e) {
      print('Error cleaning searches collection (batch): $e');
    }
  }

  Future<void> cleanInvalidSearchingBatch(int limit) async {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    try {
      final userDataSnapshot = await firestore.collection('userData').get();
      final Set<String> userDataIds = userDataSnapshot.docs
          .map((doc) => doc.id)
          .toSet();

      final searchesSnapshot = await firestore
          .collection('searches')
          .limit(limit)
          .get();

      int totalChecked = 0;
      int totalDeleted = 0;

      for (var searchDoc in searchesSnapshot.docs) {
        totalChecked++;
        final searchData = searchDoc.data();
        final searchingUserDataId =
            searchData['searchingUserDataId'] as String?;

        if (searchingUserDataId == null) {
          print(
            'Skipping document ${searchDoc.id}: No searchingUserDataId field.',
          );
          continue;
        }

        if (!userDataIds.contains(searchingUserDataId)) {
          await firestore.collection('searches').doc(searchDoc.id).delete();
          totalDeleted++;
          print('Deleted invalid search document: ${searchDoc.id}');
        }
      }

      final remainingSearchesCount =
          (await firestore.collection('searches').get()).size;

      print('Batch clean-up completed.');
      print('Total documents checked: $totalChecked');
      print('Total documents deleted: $totalDeleted');
      print(
        'Total remaining documents in searches collection: $remainingSearchesCount',
      );
    } catch (e) {
      print('Error cleaning searches collection (batch): $e');
    }
  }

  Future<void> cleanInvalidSearches() async {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    try {
      final userDataSnapshot = await firestore.collection('userData').get();
      final Set<String> userDataIds = userDataSnapshot.docs
          .map((doc) => doc.id)
          .toSet();

      final searchesSnapshot = await firestore.collection('searches').get();

      for (var searchDoc in searchesSnapshot.docs) {
        final searchUserDataId = searchDoc.data()['userDataId'] as String?;
        print("SearchUserDataId $searchUserDataId");
        if (searchUserDataId != null &&
            !userDataIds.contains(searchUserDataId)) {
          await firestore.collection('searches').doc(searchDoc.id).delete();
          print('Deleted invalid search document: ${searchDoc.id}');
        }
      }

      print('Clean-up completed.');
    } catch (e) {
      print('Error cleaning searches collection: $e');
    }
  }
}
