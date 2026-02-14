import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseUserDetails {
  static final fireStoreUserDetailsCollection =
      FirebaseFirestore.instance.collection("userDetails");

  static Future<void> addUserDetails(
      {required String userDataId,
      required String chatId,
      required String sessionId,
      required String documentUrl,
      required String userName,
      required String otherUserDataId,
      required String fileType}) async {
    CollectionReference userDetailsCollection = fireStoreUserDetailsCollection;

    DocumentReference userDocument = userDetailsCollection.doc(userDataId);

    DocumentSnapshot pageSnapshot =
        await userDocument.collection('chatData').doc(otherUserDataId).get();

    if (!pageSnapshot.exists) {
      await userDocument.collection('chatData').doc(otherUserDataId).set({
        "otherUserDataId": otherUserDataId,
        "userName": userName,
      });
    }

    DocumentReference pageDocument =
        userDocument.collection('chatData').doc(otherUserDataId);

    DocumentSnapshot session =
        await pageDocument.collection('session').doc(sessionId).get();

    if (!session.exists) {
      await pageDocument.collection('session').doc(sessionId).set({
        "sessionId": sessionId,
      });
    }

    DocumentReference sessionDocument =
        pageDocument.collection('session').doc(sessionId);

    sessionDocument.collection('chatDocuments').doc(chatId).set({
      "fileType": fileType,
      "documentUrl": documentUrl,
      "chatDocumentsId": chatId,
      "timeStamp": Timestamp.now(),
    });
  }

  static Future<void> updateUserName({
    required String userDataId,
    required String userName,
  }) async {
    return await fireStoreUserDetailsCollection
        .doc(userDataId)
        .update({"userName": userName});
  }

  static Future<void> updateTypeOfUser({
    required String userDataId,
    required String userType,
  }) async {
    return await fireStoreUserDetailsCollection
        .doc(userDataId)
        .update({"userType": userType});
  }

  static Future<void> updatePlaceOfBirth({
    required String userDataId,
    required String placeOfBirth,
  }) async {
    DocumentReference birthDetailsDoc = fireStoreUserDetailsCollection
        .doc(userDataId)
        .collection('birthDetails')
        .doc('birth_details');

    DocumentSnapshot snapshot = await birthDetailsDoc.get();
    if (!snapshot.exists) {
      await birthDetailsDoc.set({"placeOfBirth": placeOfBirth});
    } else {
      await birthDetailsDoc.update({"placeOfBirth": placeOfBirth});
    }
  }

  static Future<void> updateDateOfBirth({
    required String userDataId,
    required String dateOfBirth,
  }) async {
    DocumentReference birthDetailsDoc = fireStoreUserDetailsCollection
        .doc(userDataId)
        .collection('birthDetails')
        .doc('birth_details');

    DocumentSnapshot snapshot = await birthDetailsDoc.get();
    if (!snapshot.exists) {
      await birthDetailsDoc.set({"dateOfBirth": dateOfBirth});
    } else {
      await birthDetailsDoc.update({"dateOfBirth": dateOfBirth});
    }
  }

  static Future<void> updateTimeOfBirth({
    required String userDataId,
    required String timeOfBirth,
  }) async {
    DocumentReference birthDetailsDoc = fireStoreUserDetailsCollection
        .doc(userDataId)
        .collection('birthDetails')
        .doc('birth_details');

    DocumentSnapshot snapshot = await birthDetailsDoc.get();
    if (!snapshot.exists) {
      await birthDetailsDoc.set({"timeOfBirth": timeOfBirth});
    } else {
      await birthDetailsDoc.update({"timeOfBirth": timeOfBirth});
    }
  }

  static Future<void> updateGender({
    required String userDataId,
    required String gender,
  }) async {
    DocumentReference birthDetailsDoc = fireStoreUserDetailsCollection
        .doc(userDataId)
        .collection('birthDetails')
        .doc('birth_details');

    DocumentSnapshot snapshot = await birthDetailsDoc.get();
    if (!snapshot.exists) {
      await birthDetailsDoc.set({"gender": gender});
    } else {
      await birthDetailsDoc.update({"gender": gender});
    }
  }

  static Future<void> updateCountry({
    required String userDataId,
    required String country,
  }) async {
    DocumentReference birthDetailsDoc = fireStoreUserDetailsCollection
        .doc(userDataId)
        .collection('birthDetails')
        .doc('birth_details');

    DocumentSnapshot snapshot = await birthDetailsDoc.get();
    if (!snapshot.exists) {
      await birthDetailsDoc.set({"country": country});
    } else {
      await birthDetailsDoc.update({"country": country});
    }
  }

  static Future<void> updateRelationship({
    required String userDataId,
    required String relationship,
  }) async {
    DocumentReference birthDetailsDoc = fireStoreUserDetailsCollection
        .doc(userDataId)
        .collection('birthDetails')
        .doc('birth_details');

    DocumentSnapshot snapshot = await birthDetailsDoc.get();
    if (!snapshot.exists) {
      await birthDetailsDoc.set({"relationship": relationship});
    } else {
      await birthDetailsDoc.update({"relationship": relationship});
    }
  }

  static Future<void> updateName({
    required String userDataId,
    required String name,
  }) async {
    DocumentReference birthDetailsDoc = fireStoreUserDetailsCollection
        .doc(userDataId)
        .collection('birthDetails')
        .doc('birth_details');

    DocumentSnapshot snapshot = await birthDetailsDoc.get();
    if (!snapshot.exists) {
      await birthDetailsDoc.set({"name": name});
    } else {
      await birthDetailsDoc.update({"name": name});
    }
  }

  static Future<String> getPlaceOfBirth(String userDataId) async {
    try {
      DocumentSnapshot snapshot =
          await fireStoreUserDetailsCollection.doc(userDataId).get();
      return snapshot.exists ? snapshot['placeOfBirth'] : "";
    } catch (e) {
      print('Error fetching place of birth: $e');
      rethrow;
    }
  }

  static Future<String> getDateOfBirth(String userDataId) async {
    try {
      DocumentSnapshot snapshot =
          await fireStoreUserDetailsCollection.doc(userDataId).get();
      return snapshot.exists ? snapshot['dateOfBirth'] : "";
    } catch (e) {
      print('Error fetching date of birth: $e');
      rethrow;
    }
  }

  static Future<String> getTimeOfBirth(String userDataId) async {
    try {
      DocumentSnapshot snapshot =
          await fireStoreUserDetailsCollection.doc(userDataId).get();
      return snapshot.exists ? snapshot['timeOfBirth'] : "";
    } catch (e) {
      print('Error fetching time of birth: $e');
      rethrow;
    }
  }

  static Future<void> updateBirthDetails({
    required String newDocId,
    required String userDataId,
    String placeOfBirth = '',
    String dateOfBirth = '',
    String timeOfBirth = '',
    String gender = '',
    String country = '',
    String relationship = '',
    String name = '',
  }) async {
    CollectionReference birthDetailsDoc = fireStoreUserDetailsCollection
        .doc(userDataId)
        .collection('birthDetails');

    Map<String, String?> dataToSave = {
      'placeOfBirth': placeOfBirth,
      'dateOfBirth': dateOfBirth,
      'timeOfBirth': timeOfBirth,
      'gender': gender,
      'country': country,
      'name': name,
      'relationship': relationship,
      'type': 'birthDetails',
    };

    await birthDetailsDoc.doc(newDocId).set(dataToSave);
  }

  static Future<bool> userDetailsExsists({required String userDataId}) async {
    DocumentReference documentReference =
        fireStoreUserDetailsCollection.doc(userDataId);
    DocumentSnapshot snapshot = await documentReference.get();
    return snapshot.exists;
  }

  static Future<String> getUserType({required String userDataId}) async {
    DocumentSnapshot docSnapshot =
        await fireStoreUserDetailsCollection.doc(userDataId).get();

    if (docSnapshot.exists) {
      var doc = docSnapshot.data() as Map<String, dynamic>;
      return doc["userType"];
    } else {
      return "";
    }
  }

  static Future<Map<String, dynamic>> getUserPersonalDetails(
      {required String userDataId}) async {
    DocumentSnapshot docSnapshot =
        await fireStoreUserDetailsCollection.doc(userDataId).get();

    if (docSnapshot.exists) {
      var doc = docSnapshot.data() as Map<String, dynamic>;

      String dateOfBirth = doc["dateOfBirth"];
      String placeOfBirth = doc["placeOfBirth"];
      String timeOfBirth = doc["timeOfBirth"];
      String timeZone = doc["timeZone"];

      return {
        "dateOfBirth": dateOfBirth,
        "placeOfBirth": placeOfBirth,
        "timeOfBirth": timeOfBirth,
        "timeZone": timeZone,
      };
    } else {
      return {
        "userType": "",
        "dateOfBirth": "",
        "placeOfBirth": "",
        "timeOfBirth": "",
        "timeZone": "",
      };
    }
  }

  static Future<List<String>> fetchUsernames() async {
    try {
      final QuerySnapshot snapshot =
          await FirebaseFirestore.instance.collection('userData').get();

      List<String> usernames = [];

      for (var doc in snapshot.docs) {
        final userData = doc.data() as Map<String, dynamic>;
        if (userData.containsKey('userName')) {
          usernames.add(userData['userName']);
        }
      }

      return usernames;
    } catch (e) {
      print("Error fetching usernames: $e");
      return [];
    }
  }

  static Future<void> checkUserDetails(
      {required String userDataId, required String userName}) async {
    try {
      DocumentSnapshot userDoc =
          await fireStoreUserDetailsCollection.doc(userDataId).get();

      if (userDoc.exists) {
        print('User details already exist. No action taken.');
        return;
      }

      await fireStoreUserDetailsCollection.doc(userDataId).set({
        'userDataId': userDataId,
        'userName': userName,
        'timeStamp': Timestamp.now(),
      });

      print('User details added successfully!');
    } catch (e) {
      print('Error adding user details: $e');
      rethrow;
    }
  }

  static Future<List<Map<String, String>>> getUserNamesAndIds() async {
    List<Map<String, String>> userNamesAndIds = [];

    CollectionReference userDataCollection =
        FirebaseFirestore.instance.collection('userData');

    try {
      QuerySnapshot userDataSnapshot = await userDataCollection.get();

      for (var userDoc in userDataSnapshot.docs) {
        String userDataId = userDoc.id;
        String userName = userDoc['userName'];

        userNamesAndIds.add({
          userName: userDataId,
        });
      }
    } catch (e) {
      print('Error fetching user data: $e');
    }

    return userNamesAndIds;
  }

  static Future<List<Map<String, String>>> getUserNamesForAstro() async {
    List<Map<String, String>> userNamesAndIds = [];

    try {
      CollectionReference userDataCollection =
          FirebaseFirestore.instance.collection('userDetails');

      QuerySnapshot userDataSnapshot = await userDataCollection.get();

      for (var userDoc in userDataSnapshot.docs) {
        var data = userDoc.data() as Map<String, dynamic>;
        if (data.containsKey('dateOfBirth') &&
            data.containsKey('placeOfBirth') &&
            data.containsKey('timeOfBirth') &&
            data.containsKey('timeZone')) {
          String userDataId = userDoc.id;
          String userName = data['userName'] ?? '';

          userNamesAndIds.add({
            'userName': userName,
            'userDataId': userDataId,
          });
        }
      }
    } catch (e) {
      print('Error fetching user data: $e');
    }

    return userNamesAndIds;
  }

  static Future<List<Map<String, String>>> getUserNamesAndTypes() async {
    List<Map<String, String>> userNamesAndTypes = [];

    CollectionReference userDetailsCollection =
        FirebaseFirestore.instance.collection('userDetails');

    try {
      QuerySnapshot userDetailsSnapshot = await userDetailsCollection.get();

      for (var userDoc in userDetailsSnapshot.docs) {
        String userDataId = userDoc.id;
        String userName = userDoc['userName'];
        String userType = userDoc['userType'];

        userNamesAndTypes.add({
          'userDataId': userDataId,
          'userName': userName,
          'userType': userType,
        });
      }
    } catch (e) {
      print('Error fetching user details: $e');
    }

    return userNamesAndTypes;
  }

  static Future<void> addPlaceOfBirthField() async {
    CollectionReference userDataCollection =
        FirebaseFirestore.instance.collection('userDetails');

    QuerySnapshot querySnapshot = await userDataCollection.get();

    querySnapshot.docs.forEach((doc) async {
      if (doc.exists &&
          (doc.data() as Map<String, dynamic>?)?.containsKey('placeOfBirth') ==
              false) {
        await userDataCollection.doc(doc.id).update({
          'placeOfBirth': '',
          'dateOfBirth': '',
          'timeOfBirth': '',
          'timeZone': '',
        });
        print('Added placeOfBirth field to document ${doc.id}');
      }
    });
  }

  static Future<List<Map<String, dynamic>>> fetchUserDetails() async {
    try {
      final CollectionReference usersCollection =
          fireStoreUserDetailsCollection;

      QuerySnapshot querySnapshot = await usersCollection.get();

      List<Map<String, dynamic>> allUserDetails = [];

      for (var userDoc in querySnapshot.docs) {
        Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;

        DocumentSnapshot birthDetailsDoc = await userDoc.reference
            .collection('birthDetails')
            .doc('birth_details')
            .get();

        if (birthDetailsDoc.exists) {
          Map<String, dynamic> birthDetailsData =
              birthDetailsDoc.data() as Map<String, dynamic>;
          userData['birthDetails'] = birthDetailsData;
        } else {
          userData['birthDetails'] = null;
        }

        allUserDetails.add(userData);
      }

      return allUserDetails;
    } catch (e) {
      print('Error fetching user details: $e');

      return [];
    }
  }

  static Future<bool> checkBirthDetailsExsist({
    required String userDataId,
  }) async {
    DocumentReference birthDetailsDoc = fireStoreUserDetailsCollection
        .doc(userDataId)
        .collection('birthDetails')
        .doc('birth_details');

    DocumentSnapshot snapshot = await birthDetailsDoc.get();
    if (snapshot.exists) {
      return true;
    } else {
      return false;
    }
  }

  static Future<void> addBirthDetails({
    required String userDataId,
    required String dateOfBirth,
    required String placeOfBirth,
    required String timeOfBirth,
  }) async {
    try {
      await fireStoreUserDetailsCollection
          .doc(userDataId)
          .collection('birthDetails')
          .doc('birthDetails')
          .set({
        'dateOfBirth': dateOfBirth,
        'placeOfBirth': placeOfBirth,
        'timeOfBirth': timeOfBirth,
        'timeStamp': Timestamp.now(),
      }, SetOptions(merge: true));

      print('Birth details added successfully!');
    } catch (e) {
      print('Error adding birth details: $e');
      rethrow;
    }
  }

  static Future<void> updateWorkDetails({
    required String userDataId,
    required String jobTitle,
    required String companyName,
    required String yearsOfExperience,
  }) async {
    try {
      await FirebaseFirestore.instance
          .collection('userDetails')
          .doc(userDataId)
          .collection('workDetails')
          .doc('workDetails')
          .set({
        'jobTitle': jobTitle,
        'companyName': companyName,
        'yearsOfExperience': yearsOfExperience,
        'timeStamp': Timestamp.now(),
      }, SetOptions(merge: true));

      print('Work details updated successfully!');
    } catch (e) {
      print('Error updating work details: $e');
      rethrow;
    }
  }

  static Future<void> updateFamilyDetails({
    required String userDataId,
    required String fatherName,
    required String motherName,
    required String numberOfSiblings,
  }) async {
    try {
      await FirebaseFirestore.instance
          .collection('userDetails')
          .doc(userDataId)
          .collection('familyDetails')
          .doc('familyDetails')
          .set({
        'fatherName': fatherName,
        'motherName': motherName,
        'numberOfSiblings': numberOfSiblings,
        'timeStamp': Timestamp.now(),
      }, SetOptions(merge: true));

      print('Family details updated successfully!');
    } catch (e) {
      print('Error updating family details: $e');
      rethrow;
    }
  }

  static Future<void> updateAstroDetails({
    required String userDataId,
    required String astroDetails,
  }) async {
    try {
      await FirebaseFirestore.instance
          .collection('userDetails')
          .doc(userDataId)
          .collection('astroDetails')
          .doc('astroDetails')
          .set({
        'astroDetails': astroDetails,
        'timeStamp': Timestamp.now(),
      }, SetOptions(merge: true));

      print('AstroDetails updated successfully!');
    } catch (e) {
      print('Error updating Astro details: $e');
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> fetchBirthDetails({
    required String userDataId,
  }) async {
    try {
      final DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('userDetails')
          .doc(userDataId)
          .collection('birthDetails')
          .doc('birthDetails')
          .get();

      if (snapshot.exists) {
        return snapshot.data() as Map<String, dynamic>;
      } else {
        print('No birth details found for user $userDataId');
        return {};
      }
    } catch (e) {
      print('Error fetching birth details: $e');
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> fetchWorkDetails({
    required String userDataId,
  }) async {
    try {
      final DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('userDetails')
          .doc(userDataId)
          .collection('workDetails')
          .doc('workDetails')
          .get();

      if (snapshot.exists) {
        return snapshot.data() as Map<String, dynamic>;
      } else {
        print('No work details found for user $userDataId');
        return {};
      }
    } catch (e) {
      print('Error fetching work details: $e');
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> fetchFamilyDetails({
    required String userDataId,
  }) async {
    try {
      final DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('userDetails')
          .doc(userDataId)
          .collection('familyDetails')
          .doc('familyDetails')
          .get();

      if (snapshot.exists) {
        return snapshot.data() as Map<String, dynamic>;
      } else {
        print('No family details found for user $userDataId');
        return {};
      }
    } catch (e) {
      print('Error fetching family details: $e');
      rethrow;
    }
  }

  static Future<Map<String, dynamic>> fetchAstroDetails({
    required String userDataId,
  }) async {
    try {
      final DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('userDetails')
          .doc(userDataId)
          .collection('astroDetails')
          .doc('astroDetails')
          .get();

      if (snapshot.exists) {
        return snapshot.data() as Map<String, dynamic>;
      } else {
        print('No astro details found for user $userDataId');
        return {};
      }
    } catch (e) {
      print('Error fetching astro details: $e');
      rethrow;
    }
  }

  
  static Future<void> deleteUserDataCollection(
      {required String userDataId}) async {
    return await fireStoreUserDetailsCollection.doc(userDataId).delete();
  }

  Future<void> updateSingleUserType() async {
    try {
      CollectionReference userDetails =
          FirebaseFirestore.instance.collection('userDetails');

      QuerySnapshot querySnapshot = await userDetails
          .where('userType', isEqualTo: 'business')
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        DocumentSnapshot doc = querySnapshot.docs.first;
        print("This is docId ${doc.id}");

        await doc.reference.update({'userType': 'system'});
        print("Successfully updated the userType for a single document.");
      } else {
        print("No document found with userType 'business'.");
      }
    } catch (e) {
      print("Error updating userType for a single document: $e");
    }
  }

  Future<void> updateAllUserTypes() async {
    try {
      CollectionReference userDetails =
          FirebaseFirestore.instance.collection('userDetails');

      QuerySnapshot querySnapshot =
          await userDetails.where('userType', isEqualTo: 'business').get();

      if (querySnapshot.docs.isNotEmpty) {
        for (QueryDocumentSnapshot doc in querySnapshot.docs) {
          await doc.reference.update({'userType': 'system'});
        }
        print(
            "Successfully updated all userTypes from 'business' to 'system'.");
      } else {
        print("No documents found with userType 'business'.");
      }
    } catch (e) {
      print("Error updating all userTypes: $e");
    }
  }

  Future<void> createUserRoles(String userId) async {
    try {
      var userRef =
          FirebaseFirestore.instance.collection('userDetails').doc(userId);

      var userDoc = await userRef.get();
      if (!userDoc.exists) {
        print("User document does not exist!");
        return;
      }

      var userRolesRef = userRef.collection('userRoles');

      var bossDocRef = await userRolesRef.add({
        'roleName': 'Boss',
        'roleDescription': '',
        'roleId': '',
      });

      await bossDocRef.update({
        'roleId': bossDocRef.id,
      });

      var colleagueDocRef = await userRolesRef.add({
        'roleName': 'Colleague',
        'roleDescription': '',
        'roleId': '',
      });

      await colleagueDocRef.update({
        'roleId': colleagueDocRef.id,
      });

      print("Boss role added with ID: ${bossDocRef.id}");
      print("Colleague role added with ID: ${colleagueDocRef.id}");

      print("Roles added successfully!");
    } catch (e) {
      print("Error adding roles: $e");
    }
  }

  Future<void> createRolesForAllUsers() async {
    try {
      var userDetailsRef = FirebaseFirestore.instance.collection('userDetails');
      var snapshot = await userDetailsRef.get();

      int totalUsers = snapshot.docs.length;
      int completedUsers = 0;

      for (var userDoc in snapshot.docs) {
        var userId = userDoc.id;
        var userRef = userDetailsRef.doc(userId);
        var userRolesRef = userRef.collection('userRoles');

        var roles = [
          {'roleName': 'Boss', 'roleDescription': ''},
          {'roleName': 'Colleague', 'roleDescription': ''}
        ];

        try {
          for (var role in roles) {
            var docRef = await userRolesRef.add(role);
            await docRef.update({'roleId': docRef.id});
          }
          completedUsers++;
        } catch (e) {
          print("Error adding roles for user $userId: $e");
        }
      }

      print(
          "$completedUsers out of $totalUsers users had roles added successfully!");
    } catch (e) {
      print("Error processing users: $e");
    }
  }

  Future<void> createRolesForLimitedUsers() async {
    try {
      var userDetailsRef = FirebaseFirestore.instance.collection('userDetails');
      var snapshot =
          await userDetailsRef.limit(2).get(); // Fetch only 1-2 documents

      int totalUsers = snapshot.docs.length;
      int completedUsers = 0;

      for (var userDoc in snapshot.docs) {
        var userId = userDoc.id;
        var userRef = userDetailsRef.doc(userId);
        var userRolesRef = userRef.collection('userRoles');

        var roles = [
          {'roleName': 'Boss', 'roleDescription': ''},
          {'roleName': 'Colleague', 'roleDescription': ''}
        ];

        try {
          for (var role in roles) {
            var docRef = await userRolesRef.add(role);
            await docRef.update({'roleId': docRef.id});
          }
          completedUsers++;
          print("Roles added successfully for user: $userId");
        } catch (e) {
          print("Error adding roles for user $userId: $e");
        }
      }

      print(
          "$completedUsers out of $totalUsers users had roles added successfully!");
    } catch (e) {
      print("Error processing users: $e");
    }
  }

  Future<List<String>> getAllDocumentIds() async {
    try {
      QuerySnapshot snapshot =
          await FirebaseFirestore.instance.collection('userData').get();

      List<String> documentIds = snapshot.docs.map((doc) => doc.id).toList();

      return documentIds;
    } catch (e) {
      print('Error getting document IDs: $e');
      return [];
    }
  }

  Future<void> synchronizeSingleUserDetail(String userId) async {
    try {
      QuerySnapshot userDataSnapshot =
          await FirebaseFirestore.instance.collection('userData').get();
      List<String> userDataIds =
          userDataSnapshot.docs.map((doc) => doc.id).toList();

      if (!userDataIds.contains(userId)) {
        CollectionReference rolesCollection = FirebaseFirestore.instance
            .collection('userDetails')
            .doc(userId)
            .collection('userRoles');
        QuerySnapshot rolesSnapshot = await rolesCollection.get();
        for (DocumentSnapshot roleDoc in rolesSnapshot.docs) {
          await roleDoc.reference.delete();
        }
        await FirebaseFirestore.instance
            .collection('userDetails')
            .doc(userId)
            .delete();

        print(
            'Removed user detail and userRoles sub-collection for userId: $userId');
      } else {
        print('UserId $userId exists in userData, no action needed.');
      }
    } catch (e) {
      print('Error synchronizing user detail: $e');
    }
  }

  Future<void> synchronizeUserDetails() async {
    try {
      QuerySnapshot userDataSnapshot =
          await FirebaseFirestore.instance.collection('userData').get();
      List<String> userDataIds =
          userDataSnapshot.docs.map((doc) => doc.id).toList();

      QuerySnapshot userDetailsSnapshot =
          await FirebaseFirestore.instance.collection('userDetails').get();
      List<String> userDetailsIds =
          userDetailsSnapshot.docs.map((doc) => doc.id).toList();

      List<String> idsToDelete =
          userDetailsIds.where((id) => !userDataIds.contains(id)).toList();

      for (String id in idsToDelete) {
        CollectionReference rolesCollection = FirebaseFirestore.instance
            .collection('userDetails')
            .doc(id)
            .collection('userRoles');
        QuerySnapshot rolesSnapshot = await rolesCollection.get();
        for (DocumentSnapshot roleDoc in rolesSnapshot.docs) {
          await roleDoc.reference.delete();
        }
        await FirebaseFirestore.instance
            .collection('userDetails')
            .doc(id)
            .delete();
      }

      print(
          'Removed ${idsToDelete.length} extra document(s) from userDetails.');
    } catch (e) {
      print('Error synchronizing userDetails: $e');
    }
  }

  Future<void> copyUserDetailsToUserDetails2() async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      QuerySnapshot userDetailsSnapshot =
          await firestore.collection('userDetails').get();

      for (var doc in userDetailsSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        await firestore.collection('userDetails2').doc(doc.id).set(data);
      }

      print("Successfully copied all documents to userDetails2!");
    } catch (e) {
      print("Error copying documents: $e");
    }
  }

  Future<void> getUserDetailsLength() async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      QuerySnapshot userDetailsSnapshot =
          await firestore.collection('userDetails').get();

      QuerySnapshot userDataSnapshot =
          await firestore.collection('userData').get();

      print("UserDetails length : ${userDetailsSnapshot.docs.length}");

      print("UserData length : ${userDataSnapshot.docs.length}");
    } catch (e) {
      print("Error fetching userDetails length: $e");
    }
  }

  Future<List<String>> findMissingDocumentIds() async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      QuerySnapshot userDataSnapshot =
          await firestore.collection('userData').get();
      List<String> userDataIds =
          userDataSnapshot.docs.map((doc) => doc.id).toList();

      QuerySnapshot userDetailsSnapshot =
          await firestore.collection('userDetails2').get();
      List<String> userDetailsIds =
          userDetailsSnapshot.docs.map((doc) => doc.id).toList();

      List<String> missingIds =
          userDataIds.where((id) => !userDetailsIds.contains(id)).toList();

      return missingIds;
    } catch (e) {
      print("Error finding missing document IDs: $e");
      return [];
    }
  }

  Future<void> copyUserTypeToUserData() async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      QuerySnapshot userDetailsSnapshot =
          await firestore.collection('userDetails').get();

      for (var userDetailsDoc in userDetailsSnapshot.docs) {
        String docId = userDetailsDoc.id;

        Map<String, dynamic> userDetailsData =
            userDetailsDoc.data() as Map<String, dynamic>;
        if (userDetailsData.containsKey('userType')) {
          String userType = userDetailsData['userType'];

          await firestore.collection('userData').doc(docId).set({
            'userType': userType,
          }, SetOptions(merge: true));
        } else {
          print(
              "Document $docId in userDetails does not have a 'userType' field.");
        }
      }

      print("Successfully copied 'userType' to userData collection.");
    } catch (e) {
      print("Error copying 'userType' field: $e");
    }
  }

  Future<void> findDocumentsWithoutUserType() async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      QuerySnapshot userDataSnapshot =
          await firestore.collection('userData').get();

      List<String> missingUserTypeIds = [];

      for (var doc in userDataSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        if (!data.containsKey('userType')) {
          missingUserTypeIds.add(doc.id);
        }
      }

      if (missingUserTypeIds.isEmpty) {
        print("All documents in userData have the 'userType' field.");
      } else {
        print(
            "Documents missing 'userType' field: ${missingUserTypeIds.join(', ')}");
      }

      print("Total documents missing 'userType': ${missingUserTypeIds.length}");
    } catch (e) {
      print("Error finding documents without 'userType': $e");
    }
  }

Future<int?> getCollectionLength(String collectionPath) async {
  try {
    AggregateQuerySnapshot query = 
        await FirebaseFirestore.instance.collection(collectionPath).count().get();
    
    print("THis is ${query.count}");

    return query.count;
  } catch (e) {
    print("Error getting collection length: $e");
    return 0;
  }
}

Future<void> findMissingDocuments(String collection1, String collection2) async {
  try {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    // Fetch all document IDs from both collections
    QuerySnapshot snapshot1 = await firestore.collection(collection1).get();
    QuerySnapshot snapshot2 = await firestore.collection(collection2).get();

    // Convert to Sets for easy comparison
    Set<String> ids1 = snapshot1.docs.map((doc) => doc.id).toSet();
    Set<String> ids2 = snapshot2.docs.map((doc) => doc.id).toSet();

    // Find documents that exist in collection1 but not in collection2
    Set<String> missingInCollection2 = ids1.difference(ids2);
    // Find documents that exist in collection2 but not in collection1
    Set<String> missingInCollection1 = ids2.difference(ids1);

    // Print missing document IDs
    if (missingInCollection2.isNotEmpty) {
      print("Documents in '$collection1' but missing in '$collection2': $missingInCollection2");
    } else {
      print("No missing documents in '$collection2'.");
    }

    if (missingInCollection1.isNotEmpty) {
      print("Documents in '$collection2' but missing in '$collection1': $missingInCollection1");
    } else {
      print("No missing documents in '$collection1'.");
    }
  } catch (e) {
    print("Error finding missing documents: $e");
  }
}
}
