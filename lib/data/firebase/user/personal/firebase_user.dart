import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:servervanilla2026/domain/models/user/users/user_model.dart';

class FirebaseUser {
  static final fireStoreUserCollection = FirebaseFirestore.instance.collection(
    "users",
  );

  static Future<void> addUser(UserModel userInfo) async {
    return await fireStoreUserCollection
        .doc(userInfo.userId)
        .set(userInfo.toMap());
  }

  static Future<void> updatePageId(String? uid, String pageId) async {
    return await fireStoreUserCollection.doc(uid).update({"pageId": pageId});
  }

  static Future<void> updateBio(String? uid, String bio) async {
    return await fireStoreUserCollection.doc(uid).update({"bio": bio});
  }

  static Future<void> updateProfile(String? uid, String profileUrl) async {
    return await fireStoreUserCollection.doc(uid).update({
      "userProfile": profileUrl,
    });
  }

  static Future<void> deleteUserSubcollection({required String userId}) async {
    try {
      CollectionReference subcollectionRef = fireStoreUserCollection
          .doc(userId)
          .collection('usernames');

      QuerySnapshot snapshot = await subcollectionRef.get();

      for (DocumentSnapshot doc in snapshot.docs) {
        await doc.reference.delete();
      }

      await fireStoreUserCollection
          .doc(userId)
          .collection('usernames')
          .parent
          ?.delete();

      print("Successfully deleted usernames");
    } catch (e) {
      print("");
    }
  }

  static Future<void> deleteUserName({
    required String userId,
    required String userDataId,
  }) async {
    DocumentReference userNameDoc = FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('usernames')
        .doc(userDataId);

    try {
      await userNameDoc.delete();
      print("Username with ID $userDataId deleted successfully.");
    } catch (e) {
      print("Error deleting username: $e");
    }
  }

  static Future<String> getUserIdByEmail(String email) async {
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('users')
          .where('email', isEqualTo: email)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        return querySnapshot.docs.first.data()['userId'] as String;
      } else {
        return "";
      }
    } catch (e) {
      print("Error fetching userId: $e");
      return "";
    }
  }

  static Future<void> updateFollowing(String myUserId, String visitorId) async {
    try {
      return await fireStoreUserCollection
          .where("uId", isEqualTo: myUserId)
          .get()
          .then((QuerySnapshot querySnapshot) {
            for (var doc in querySnapshot.docs) {
              doc.reference.update({
                "following": FieldValue.arrayUnion([visitorId]),
              });
            }
          });
    } catch (e) {
      print(e);
      return;
    }
  }

  static Stream<String> streamUserBio(String userId) {
    if (userId.isEmpty) {
      return const Stream.empty();
    } else {
      return FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .snapshots()
          .map((snapshot) => snapshot.data()?['bio'] ?? '');
    }
  }

  static Stream<List<Map<String, dynamic>>> getAllUsers() {
    return FirebaseFirestore.instance.collection('users').snapshots().map((
      querySnapshot,
    ) {
      return querySnapshot.docs.map((doc) => doc.data()).toList();
    });
  }

  static Future<bool> doesUserDocumentExist(String docID) async {
    try {
      CollectionReference collection = fireStoreUserCollection;

      DocumentSnapshot docSnapshot = await collection.doc(docID).get();

      return docSnapshot.exists;
    } catch (e) {
      print('Error checking document existence: $e');
      return false;
    }
  }

  static Future<List<Map<String, dynamic>>> getAllUsersFuture() async {
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection('users')
        .get();
    List<Map<String, dynamic>> usersList = querySnapshot.docs
        .map((doc) => doc.data() as Map<String, dynamic>)
        .toList();
    return usersList;
  }

  static Future<void> deleteUserCollection(String userId) async {
    DocumentReference userDoc = fireStoreUserCollection.doc(userId);
    CollectionReference usernamesCollection = userDoc.collection('usernames');

    try {
      QuerySnapshot usernamesSnapshot = await usernamesCollection.get();

      for (QueryDocumentSnapshot doc in usernamesSnapshot.docs) {
        await doc.reference.delete();
      }

      await userDoc.delete();

      print(
        "User document and its 'usernames' sub-collection deleted successfully.",
      );
    } catch (e) {
      print("Error deleting user document and sub-collection: $e");
    }
  }

  static Future<void> updateUserNameforall({
    required String userId,
    required String userDataId,
    required String newUserName,
  }) async {
    try {
      DocumentReference userNameDoc = FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .collection('usernames')
          .doc(userDataId);
      final userDataCollection = FirebaseFirestore.instance.collection(
        "userData",
      );
      final userDetailsCollection = FirebaseFirestore.instance.collection(
        "userDetails",
      );

      final userChatsCollection = FirebaseFirestore.instance.collection(
        "userChats",
      );

      var userChatsSnapshot = await userChatsCollection.get();
      for (var chatDoc in userChatsSnapshot.docs) {
        if (chatDoc.id == userDataId) {
          await chatDoc.reference.update({'userName': newUserName});
        }

        var usersCollection = chatDoc.reference.collection('users');

        var userDoc = await usersCollection.doc(userDataId).get();
        if (userDoc.exists) {
          await userDoc.reference.update({'userName': newUserName});
        }
      }

      await userNameDoc.update({
        'userName': newUserName,
        'timeStamp': Timestamp.now(),
      });
      await userDataCollection.doc(userDataId).update({
        "userName": newUserName,
      });
      await userDetailsCollection.doc(userDataId).update({
        "userName": newUserName,
      });
    } catch (e) {
      print("Error updating ${e.toString()}");
    }
  }

  static Future<void> changeEmailUser({
    required String oldDocId,
    required String newDocId,
    required String newEmail,
  }) async {
    print("Inside function old docID $oldDocId");
    print("Inside function new docID $newDocId");
    final firestore = FirebaseFirestore.instance;

    try {
      final oldDocRef = firestore.collection('users').doc(oldDocId);
      final newDocRef = firestore.collection('users').doc(newDocId);

      final oldDocSnapshot = await oldDocRef.get();

      if (!oldDocSnapshot.exists) {
        throw Exception('Old document does not exist');
      }

      final oldDocData = oldDocSnapshot.data()!;

      await oldDocRef.update({'markedOld': true});

      oldDocData.remove('markedOld');
      oldDocData['email'] = newEmail;
      oldDocData['userId'] = newDocId;

      await newDocRef.set(oldDocData);

      print(
        'Document copied to new ID, old document marked, email, and userId updated successfully!',
      );
    } catch (e) {
      print('Error: $e');
    }
  }

  static Future<void> changeEmailDeleteUser({
    required String oldDocId,
    required String newDocId,
    required String newEmail,
  }) async {
    print("Inside function old docID $oldDocId");
    print("Inside function new docID $newDocId");
    final firestore = FirebaseFirestore.instance;

    try {
      final oldDocRef = firestore.collection('users').doc(oldDocId);
      final newDocRef = firestore.collection('users').doc(newDocId);

      final oldDocSnapshot = await oldDocRef.get();

      if (!oldDocSnapshot.exists) {
        throw Exception('Old document does not exist');
      }

      final oldDocData = oldDocSnapshot.data()!;
      await oldDocRef.update({'markedOld': true});

      oldDocData.remove('markedOld');
      oldDocData['email'] = newEmail;
      oldDocData['userId'] = newDocId;

      await newDocRef.set(oldDocData);

      final oldUsernamesSubColRef = oldDocRef.collection('usernames');
      final newUsernamesSubColRef = newDocRef.collection('usernames');

      final usernamesSnapshot = await oldUsernamesSubColRef.get();

      for (final doc in usernamesSnapshot.docs) {
        await newUsernamesSubColRef.doc(doc.id).set(doc.data());
      }

      for (final doc in usernamesSnapshot.docs) {
        await oldUsernamesSubColRef.doc(doc.id).delete();
      }

      await oldDocRef.delete();

      print('Document copied to new ID successfully!');
    } catch (e) {
      print('Error: $e');
    }
  }

  static Future<List<String>> getEmailsFromUserIds(List<String> userIds) async {
    CollectionReference users = FirebaseFirestore.instance.collection('users');

    List<String> emails = [];

    try {
      for (String userId in userIds) {
        DocumentSnapshot docSnapshot = await users.doc(userId).get();
        if (docSnapshot.exists && docSnapshot['email'] != null) {
          emails.add(docSnapshot['email']);
        } else {
          print("No email found for userId: $userId");
        }
      }

      return emails;
    } catch (e) {
      print("Error fetching emails: $e");
      return [];
    }
  }

  Future<void> migrateUserData(String userId) async {
    DocumentReference userDocRef = FirebaseFirestore.instance
        .collection('users')
        .doc(userId);

    try {
      DocumentSnapshot userDocSnapshot = await userDocRef.get();

      if (userDocSnapshot.exists) {
        List<dynamic> userDataArray = userDocSnapshot.get('userData');

        for (var item in userDataArray) {
          item.forEach((userDataId, userName) async {
            CollectionReference userDataCollection = userDocRef.collection(
              'usernames',
            );
            await userDataCollection.doc(userDataId).set({
              'userDataId': userDataId,
              'userName': userName,
              'timeStamp': Timestamp.now(),
            });
          });
        }
        print("UserData migration completed successfully.");
      } else {
        print("User document does not exist.");
      }
    } catch (e) {
      print("Error migrating userData: $e");
    }
  }

  Future<void> migrateAllUsers() async {
    CollectionReference usersCollection = FirebaseFirestore.instance.collection(
      'users',
    );

    try {
      QuerySnapshot usersSnapshot = await usersCollection.get();
      int index = 0;
      for (QueryDocumentSnapshot userDoc in usersSnapshot.docs) {
        String userId = userDoc.id;
        var userData = userDoc.data();

        if (userData != null &&
            (userData as Map<String, dynamic>).containsKey('userData')) {
          List<dynamic> userDataArray = userDoc.get('userData');

          for (var item in userDataArray) {
            item.forEach((userDataId, userName) async {
              CollectionReference userDataCollection = usersCollection
                  .doc(userId)
                  .collection('usernames');

              await userDataCollection.doc(userDataId).set({
                'userDataId': userDataId,
                'userName': userName,
                'timeStamp': Timestamp.now(),
              });
            });
          }
          index++;
          print(
            "UserData migration completed i.e$index out of ${usersSnapshot.size} for user: $userId",
          );
        } else {
          print("UserData not found or is null for user: $userId");
        }
      }

      print("Migration completed for all users.");
    } catch (e) {
      print("Error migrating userData for all users: $e");
    }
  }

  static Future<void> addUserName({
    required String userId,
    required String userName,
    required String userDataId,
  }) async {
    CollectionReference usernamesCollection = FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('usernames');

    try {
      await usernamesCollection.doc(userDataId).set({
        'userDataId': userDataId,
        'userName': userName,
        'timeStamp': Timestamp.now(),
      });

      print("Username added/updated successfully.");
    } catch (e) {
      print("Error adding/updating username: $e");
    }
  }

  static Future<List<Map<String, dynamic>>> fetchUsernames(
    String userId,
  ) async {
    CollectionReference usernamesCollection = FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('usernames');

    List<Map<String, String>> usernamesList = [];

    try {
      QuerySnapshot snapshot = await usernamesCollection.get();

      for (QueryDocumentSnapshot doc in snapshot.docs) {
        String userDataId = doc.id;
        String userName = doc.get('userName');
        usernamesList.add({userDataId: userName});
      }

      print("Usernames fetched successfully for user: $userId");
      return usernamesList;
    } catch (e) {
      print("Error fetching usernames: $e");
      return [];
    }
  }

  static Future<List<String>> fetchOnlyUsernames(String userId) async {
    CollectionReference usernamesCollection = FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .collection('usernames');

    List<String> usernamesList = [];

    try {
      QuerySnapshot snapshot = await usernamesCollection.get();

      for (QueryDocumentSnapshot doc in snapshot.docs) {
        String userDataId = doc.id;

        usernamesList.add(userDataId);
      }

      print("Usernames fetched successfully for user: $userId");
      return usernamesList;
    } catch (e) {
      print("Error fetching usernames: $e");
      return [];
    }
  }

  Future<void> removeUserDataField(String userId) async {
    try {
      DocumentReference userDoc = FirebaseFirestore.instance
          .collection('users')
          .doc(userId);

      await userDoc.update({'userData': FieldValue.delete()});

      print('userData field removed successfully');
    } catch (e) {
      print('Failed to remove userData field: $e');
    }
  }

  Future<void> removeUserDataFieldForAllUsers() async {
    try {
      CollectionReference usersCollection = FirebaseFirestore.instance
          .collection('users');
      QuerySnapshot querySnapshot = await usersCollection.get();
      for (DocumentSnapshot userDoc in querySnapshot.docs) {
        if (userDoc.exists && userDoc.data() != null) {
          Map<String, dynamic> data = userDoc.data() as Map<String, dynamic>;

          if (data.containsKey('userData')) {
            await userDoc.reference.update({'userData': FieldValue.delete()});
            print('Removed for user: ${userDoc.id}');
          } else {
            print('userData field does not exist');
          }
        }
      }
      print('Finished removing userData field for all users');
    } catch (e) {
      print('Failed to remove userData field for all users: ${e.toString()}');
    }
  }
}
