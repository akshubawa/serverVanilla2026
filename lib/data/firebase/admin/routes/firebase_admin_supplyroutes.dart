// ignore_for_file: avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseAdminSupplyRoutes {
  static final fireStoreRoutesCollection =
      FirebaseFirestore.instance.collection("routesSupply");

  static Future<List<String>> getRouteIds() async {
    try {
      CollectionReference pagesRef = fireStoreRoutesCollection;

      QuerySnapshot querySnapshot = await pagesRef.orderBy('position').get();

      List<String> sortedRoutes = querySnapshot.docs.map((doc) {
        int position = doc['position'];
        String routeId = doc.id;
        return '$routeId: $position';
      }).toList();

      return sortedRoutes;
    } catch (e) {
      print('Error getting sorted route IDs: $e');
      return [];
    }
  }

  //Get only route Ids

  static Future<List<String>> getOnlyRouteIds() async {
    try {
      CollectionReference pagesRef = fireStoreRoutesCollection;

      QuerySnapshot querySnapshot = await pagesRef.orderBy('position').get();

      List<String> sortedRoutes = querySnapshot.docs.map((doc) {
        String routeId = doc.id;
        return routeId;
      }).toList();

      return sortedRoutes;
    } catch (e) {
      print('Error getting sorted route IDs: $e');
      return [];
    }
  }

  // Users UserDataId fetch
  static Future<String> getUserDataIdByUserName(
      String routeId, String userName) async {
    try {
      if (routeId.isEmpty) {
        print('Route ID is empty');
        return "";
      }

      CollectionReference usersCollection = FirebaseFirestore.instance
          .collection('routesSupply')
          .doc(routeId)
          .collection('users');

      userName = userName.trim();

      QuerySnapshot querySnapshot =
          await usersCollection.where('userName', isEqualTo: userName).get();

      print('Query Snapshot size: ${querySnapshot.docs.length}');
      if (querySnapshot.docs.isEmpty) {
        print('No user found with username: $userName');
        return "";
      }

      String userDataId = querySnapshot.docs.first.id;
      print("This is userDataId: $userDataId");
      return userDataId;
    } catch (e) {
      print('Error retrieving user data ID by username: $e');
      return "";
    }
  }

// Users fetch
  static Future<List<String>> fetchRouteUsersWithPosition(
      String routeId) async {
    try {
      CollectionReference usersCollection = FirebaseFirestore.instance
          .collection('routesSupply')
          .doc(routeId)
          .collection('users');

      QuerySnapshot querySnapshot =
          await usersCollection.orderBy('position').get();

      List<String> userDetails = querySnapshot.docs.map((doc) {
        return "${doc['userName']} : ${doc['position']}";
      }).toList();

      return userDetails;
    } catch (e) {
      print('Error fetching user details: $e');
      return [];
    }
  }

  // users add

  static Future<void> addUserWithNextPosition(
      {required String routeId,
      required String userDataId,
      required String userName}) async {
    try {
      CollectionReference usersCollection = FirebaseFirestore.instance
          .collection('routesSupply')
          .doc(routeId)
          .collection('users');

      QuerySnapshot querySnapshot = await usersCollection
          .orderBy('position', descending: true)
          .limit(1)
          .get();

      int nextPosition = 1;

      if (querySnapshot.docs.isNotEmpty) {
        var highestPositionDoc = querySnapshot.docs.first;
        nextPosition = highestPositionDoc['position'] + 1;
      }

      await usersCollection.doc(userDataId).set({
        'userDataId': userDataId,
        'userName': userName,
        'position': nextPosition,
      });

      print('User added successfully with position $nextPosition');
    } catch (e) {
      print('Error adding user: $e');
    }
  }

  //edit users
  static Future<void> editUserWithPosition({
    required String routeId,
    required String previousUserDataId,
    required String userDataId,
    required String userName,
    required int newPosition,
  }) async {
    try {
      CollectionReference usersCollection = FirebaseFirestore.instance
          .collection('routesSupply')
          .doc(routeId)
          .collection('users');

      await usersCollection.doc(previousUserDataId).delete();

      QuerySnapshot querySnapshot =
          await usersCollection.orderBy('position').get();

      for (var doc in querySnapshot.docs) {
        int currentPosition = doc['position'];
        if (currentPosition >= newPosition) {
          await usersCollection.doc(doc.id).update({
            'position': currentPosition + 1,
          });
        }
      }

      await usersCollection.doc(userDataId).set({
        'userDataId': userDataId,
        'userName': userName,
        'position': newPosition,
      });
      QuerySnapshot updatedQuerySnapshot =
          await usersCollection.orderBy('position').get();
      for (int i = 0; i < updatedQuerySnapshot.docs.length; i++) {
        String docId = updatedQuerySnapshot.docs[i].id;
        await usersCollection.doc(docId).update({
          'position': i + 1,
        });
      }

      print('User edited successfully with new position $newPosition');
    } catch (e) {
      print('Error editing user: $e');
    }
  }

  // Delete User
  static Future<void> deleteUserAndReorder(
      {required String routeId, required String userDataId}) async {
    try {
      CollectionReference usersCollection = FirebaseFirestore.instance
          .collection('routesSupply')
          .doc(routeId)
          .collection('users');

      DocumentSnapshot userDoc = await usersCollection.doc(userDataId).get();
      if (!userDoc.exists) {
        print('User with ID $userDataId does not exist');
        return;
      }

      int deletedPosition = userDoc['position'];

      await usersCollection.doc(userDataId).delete();
      print('User with ID $userDataId deleted');

      QuerySnapshot querySnapshot =
          await usersCollection.orderBy('position').get();

      for (var doc in querySnapshot.docs) {
        int currentPosition = doc['position'];
        if (currentPosition > deletedPosition) {
          await usersCollection.doc(doc.id).update({
            'position': currentPosition - 1,
          });
        }
      }

      QuerySnapshot updatedQuerySnapshot =
          await usersCollection.orderBy('position').get();
      for (int i = 0; i < updatedQuerySnapshot.docs.length; i++) {
        String docId = updatedQuerySnapshot.docs[i].id;
        await usersCollection.doc(docId).update({
          'position': i + 1,
        });
      }

      print('Users reordered successfully after deletion');
    } catch (e) {
      print('Error deleting and reordering users: $e');
    }
  }

  // Add route documents
  static Future<void> addRoutePage({
    required String pageName,
    required String url,
    required String buttonText,
  }) async {
    CollectionReference pages = fireStoreRoutesCollection;

    try {
      QuerySnapshot snapshot =
          await pages.where('position', isNotEqualTo: 99).get();
      int maxPosition = 0;

      for (var doc in snapshot.docs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];
          if (position > maxPosition) {
            maxPosition = position;
          }
        }
      }

      // Step 3: Calculate the new position
      int newPosition = maxPosition + 1;

      // Step 4: Add the new page with the new position
      await pages.doc(pageName).set(
        {
          'buttonText': buttonText,
          'url': url,
          'timeStamp': Timestamp.now(),
          'position': newPosition, // Add the position field
        },
        SetOptions(merge: true),
      );

      print('Page added successfully with position $newPosition');
    } catch (e) {
      print('Failed to add page: $e');
    }
  }

  static Future<bool> checkForRestoreRoute({
    required String pageName,
  }) async {
    CollectionReference pages = fireStoreRoutesCollection;

    try {
      DocumentReference subPageDoc = pages.doc(pageName);
      DocumentSnapshot snapshot = await subPageDoc.get();

      if (snapshot.exists) {
        Map<String, dynamic>? data = snapshot.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];

          if (position == -1 || position == 99) {
            return true;
          }
        }
      } else {}

      return false;
    } catch (e) {
      print('Failed to check position : $e');
      return false;
    }
  }

  // update route documents

  //restore route document
  static Future<void> restoreRoutePosition({
    required String pageName,
    required int newPosition,
  }) async {
    CollectionReference pages = fireStoreRoutesCollection;

    try {
      QuerySnapshot querySnapshot =
          await pages.where('position', isNotEqualTo: -1).get();

      List<QueryDocumentSnapshot> documents = querySnapshot.docs
          .where((doc) => doc.id != 'supplyHome' && doc['position'] != 99)
          .toList();

      documents.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      for (QueryDocumentSnapshot doc in documents) {
        int currentPosition = doc['position'] as int;
        if (currentPosition >= newPosition) {
          await pages.doc(doc.id).update({
            'position': currentPosition + 1,
          });
        }
      }

      await pages.doc(pageName).update({
        'position': newPosition,
      });

      print('Page $pageName position updated to $newPosition successfully!');
    } catch (e) {
      print('Error updating page position: $e');
    }
  }

  // Delete route documents
  static Future<void> deleteRoutePage({
    required String pageName,
  }) async {
    CollectionReference pages = fireStoreRoutesCollection;

    try {
      DocumentReference pageDocRef = pages.doc(pageName);
      await pageDocRef.update({
        'position': -1,
      });
      print('Page $pageName position updated to -1 successfully!');

      QuerySnapshot querySnapshot =
          await pages.where('position', isNotEqualTo: -1).get();
      List<QueryDocumentSnapshot> documents = querySnapshot.docs
          .where((doc) => doc.id != 'supplyHome' && doc['position'] != 99)
          .toList();

      documents.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      int newPosition = 1;
      for (QueryDocumentSnapshot doc in documents) {
        await pages.doc(doc.id).update({
          'position': newPosition,
        });
        newPosition++;
      }

      print('All documents re-sequenced successfully!');
    } catch (e) {
      print('Error updating page and re-sequencing documents: $e');
    }
  }

  static Future<void> deleteDrawerRoutePage({
    required String pageName,
  }) async {
    CollectionReference pages = fireStoreRoutesCollection;

    try {
      DocumentReference pageDocRef = pages.doc(pageName);
      await pageDocRef.update({'position': 99});
      print('Page $pageName position updated to 99 successfully!');

      QuerySnapshot querySnapshot =
          await pages.where('position', isNotEqualTo: -1).get();

      List<QueryDocumentSnapshot> documents = querySnapshot.docs
          .where((doc) => doc.id != 'supplyHome' && doc['position'] != 99)
          .toList();

      documents.sort((a, b) {
        return (a['position'] as int).compareTo(b['position'] as int);
      });

      int newPosition = 1;
      for (QueryDocumentSnapshot doc in documents) {
        await pages.doc(doc.id).update({'position': newPosition});
        newPosition++;
      }

      print('All documents re-sequenced successfully!');
    } catch (e) {
      print('Error updating page and re-sequencing documents: $e');
    }
  }

  // Get subPages documents
  static Future<List<String>> getRouteSubPage(
      {required String selectedRoute}) async {
    try {
      CollectionReference instancesRef =
          fireStoreRoutesCollection.doc(selectedRoute).collection('subPages');

      QuerySnapshot querySnapshot = await instancesRef.get();

      List<String> documentIds =
          querySnapshot.docs.map((doc) => doc.id).toList();
      return documentIds;
    } catch (e) {
      print('Error getting document IDs: $e');
      return [];
    }
  }

  static Future<String> getSubPageId({
    required String selectedRoute,
    required String selectedSubPage,
  }) async {
    try {
      DocumentReference subPageRef = fireStoreRoutesCollection
          .doc(selectedRoute)
          .collection('subPages')
          .doc(selectedSubPage);

      DocumentSnapshot subPageSnapshot = await subPageRef.get();

      if (subPageSnapshot.exists) {
        return subPageSnapshot['pageID'].toString();
      } else {
        print('SubPage does not exist in the selected route');
        return "";
      }
    } catch (e) {
      print('Error getting pageId: $e');
      return "";
    }
  }

  // Add subPages documents
  static Future<void> addSubPage(
      {required String pageName,
      required String subPageName,
      required String pageId,
      required bool isUpdate}) async {
    CollectionReference pages = fireStoreRoutesCollection;

    try {
      CollectionReference instances =
          pages.doc(pageName).collection('subPages');
      QuerySnapshot snapshot = await instances.get();
      int maxPosition = 0;
      bool subPageExists = false;

      for (var doc in snapshot.docs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data != null) {
          if (doc.id == subPageName) {
            subPageExists = true;

            await instances.doc(subPageName).update({
              'pageID': pageId,
            });
            print('SubPage updated successfully.');
            return;
          }

          if (data.containsKey('position')) {
            int position = data['position'];
            if (position > maxPosition) {
              maxPosition = position;
            }
          }
        }
      }

      int newPosition = maxPosition + 1;

      if (isUpdate) {
        await instances.doc(subPageName).set({
          'pageID': pageId,
          'position': newPosition,
        }, SetOptions(merge: true));
      }
      if (!isUpdate) {
        await instances.doc(subPageName).set({
          'pageID': pageId,
        }, SetOptions(merge: true));
      }

      print('SubPage added successfully with position $newPosition.');
    } catch (e) {
      print('Failed to add or update subPage: $e');
    }
  }

  static Future<bool> checkForRestoreSubPages({
    required String pageName,
    required String subPageName,
  }) async {
    CollectionReference pages = fireStoreRoutesCollection;

    try {
      DocumentReference subPageDoc =
          pages.doc(pageName).collection('subPages').doc(subPageName);
      DocumentSnapshot snapshot = await subPageDoc.get();

      if (snapshot.exists) {
        Map<String, dynamic>? data = snapshot.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];

          // Check if position is -1
          if (position == -1 || position == 99) {
            print('SubPage "$subPageName" has position -1');
            return true; // Return true if position -1 is found
          }
        }
      } else {
        print('SubPage "$subPageName" does not exist.');
      }

      return false; // Return false if position is not -1 or document does not exist
    } catch (e) {
      print('Failed to check position for subPage: $e');
      return false; // Handle failure appropriately
    }
  }

  //Restore subpage position
  static Future<void> restoreSubPagePosition({
    required String pageName,
    required String instanceName,
    required int newPosition,
  }) async {
    CollectionReference subPagesCollection =
        fireStoreRoutesCollection.doc(pageName).collection('subPages');

    try {
      QuerySnapshot subPagesSnapshot =
          await subPagesCollection.where('position', isNotEqualTo: -1).get();
      List<QueryDocumentSnapshot> subPageDocs = subPagesSnapshot.docs;

      subPageDocs = subPageDocs.where((doc) {
        return (doc['position'] as int) != 99;
      }).toList();

      subPageDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      for (QueryDocumentSnapshot doc in subPageDocs) {
        int currentPosition = doc['position'] as int;
        if (currentPosition >= newPosition && doc.id != instanceName) {
          await subPagesCollection.doc(doc.id).update({
            'position': currentPosition + 1,
          });
        }
      }

      DocumentReference instanceDocRef = subPagesCollection.doc(instanceName);
      await instanceDocRef.update({
        'position': newPosition,
      });

      int nextPosition = 1;
      for (QueryDocumentSnapshot doc in subPageDocs) {
        if (doc.id != instanceName && doc['position'] >= 1) {
          await subPagesCollection.doc(doc.id).update({
            'position': nextPosition,
          });
          nextPosition++;
        }
      }

      print('All subPages re-sequenced successfully!');
    } catch (e) {
      print('Error updating instance and re-sequencing subPages: $e');
    }
  }

  // Delete subPages documents
  static Future<void> deleteSubPage({
    required String pageName,
    required String instanceName,
  }) async {
    CollectionReference subPagesCollection =
        fireStoreRoutesCollection.doc(pageName).collection('subPages');

    try {
      DocumentReference instanceDocRef = subPagesCollection.doc(instanceName);

      await instanceDocRef.update({
        'position': -1,
      });
      print('Instance $instanceName position updated to -1 successfully!');

      QuerySnapshot subPagesSnapshot =
          await subPagesCollection.where('position', isNotEqualTo: -1).get();

      List<QueryDocumentSnapshot> subPageDocs = subPagesSnapshot.docs;
      subPageDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      int newPosition = 1;
      for (QueryDocumentSnapshot subPageDoc in subPageDocs) {
        await subPagesCollection.doc(subPageDoc.id).update({
          'position': newPosition,
        });
        newPosition++;
      }

      print('All subPages re-sequenced successfully!');
    } catch (e) {
      print('Error updating instance or its subPages: $e');
    }
  }

  // Get subRoutes documents
  static Future<List<String>> getRouteSubRoutes(
      {required String selectedRoute}) async {
    try {
      CollectionReference instancesRef =
          fireStoreRoutesCollection.doc(selectedRoute).collection('subRoutes');

      QuerySnapshot querySnapshot = await instancesRef.get();

      List<String> documentIds =
          querySnapshot.docs.map((doc) => doc.id).toList();
      return documentIds;
    } catch (e) {
      print('Error getting document IDs: $e');
      return [];
    }
  }

  // Add subRoutsdocuments

  static Future<void> addSubRoute({
    required String pageName,
    required String subRouteName,
    required String buttonText,
    required String url,
  }) async {
    CollectionReference pages = fireStoreRoutesCollection;

    try {
      CollectionReference instances =
          pages.doc(pageName).collection('subRoutes');

      QuerySnapshot snapshot = await instances.get();
      int maxPosition = 0;

      for (var doc in snapshot.docs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];
          if (position > maxPosition) {
            maxPosition = position;
          }
        }
      }

      int newPosition = maxPosition + 1;

      await instances.doc(subRouteName).set(
        {
          'buttonText': buttonText,
          'url': url,
          'timeStamp': Timestamp.now(),
          'position': newPosition,
        },
        SetOptions(merge: true),
      );

      print('SubRoute added successfully with position $newPosition');
    } catch (e) {
      print('Failed to add page or instance: $e');
    }
  }

  static Future<String?> fetchSubRouteUrlField({
    required String route0,
    required String route1,
  }) async {
    try {
      CollectionReference pages = fireStoreRoutesCollection;
      DocumentSnapshot subRouteDoc =
          await pages.doc(route0).collection('subRoutes').doc(route1).get();

      if (subRouteDoc.exists) {
        Map<String, dynamic>? data =
            subRouteDoc.data() as Map<String, dynamic>?;
        return data?['url'] as String?;
      } else {
        print('SubRoute document does not exist.');
        return null;
      }
    } catch (e) {
      print('Failed to fetch URL field: $e');
      return null;
    }
  }

  static Future<bool> checkForRestoreSubRoute({
    required String pageName,
    required String subRoute,
  }) async {
    CollectionReference pages = fireStoreRoutesCollection;

    try {
      DocumentReference subPageDoc =
          pages.doc(pageName).collection('subRoutes').doc(subRoute);
      DocumentSnapshot snapshot = await subPageDoc.get();

      if (snapshot.exists) {
        Map<String, dynamic>? data = snapshot.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];

          if (position == -1 || position == 99) {
            return true;
          }
        }
      } else {}

      return false;
    } catch (e) {
      print('Failed to check position : $e');
      return false;
    }
  }

  static Future<void> restoreSubRoutePosition({
    required String pageName,
    required String subRouteName,
    required int newPosition,
  }) async {
    CollectionReference subRoutesCollection =
        fireStoreRoutesCollection.doc(pageName).collection('subRoutes');

    try {
      QuerySnapshot subRoutesSnapshot =
          await subRoutesCollection.where('position', isNotEqualTo: -1).get();

      List<QueryDocumentSnapshot> subRouteDocs = subRoutesSnapshot.docs;
      subRouteDocs = subRouteDocs.where((doc) {
        return (doc['position'] as int) != 99;
      }).toList();

      subRouteDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      for (QueryDocumentSnapshot doc in subRouteDocs) {
        int currentPosition = doc['position'] as int;
        if (currentPosition >= newPosition && doc.id != subRouteName) {
          await subRoutesCollection.doc(doc.id).update({
            'position': currentPosition + 1,
          });
        }
      }

      DocumentReference subRouteDocRef = subRoutesCollection.doc(subRouteName);
      await subRouteDocRef.update({
        'position': newPosition,
      });
      print(
          'SubRoute $subRouteName position updated to $newPosition successfully!');

      int nextPosition = 1;
      for (QueryDocumentSnapshot subRouteDoc in subRouteDocs) {
        if (subRouteDoc.id != subRouteName && subRouteDoc['position'] >= 1) {
          await subRoutesCollection.doc(subRouteDoc.id).update({
            'position': nextPosition,
          });
          nextPosition++;
        }
      }

      print('SubRoutes re-sequenced successfully!');
    } catch (e) {
      print('Error updating subRoute or resequencing subRoutes: $e');
    }
  }

  // delete sub route and its subPages
  static Future<void> deleteSubRoute({
    required String pageName,
    required String subRouteName,
  }) async {
    CollectionReference subRoutesCollection =
        fireStoreRoutesCollection.doc(pageName).collection('subRoutes');

    try {
      DocumentReference subRouteDocRef = subRoutesCollection.doc(subRouteName);

      await subRouteDocRef.update({
        'position': -1,
      });
      print('SubRoute $subRouteName position updated to -1 successfully!');

      QuerySnapshot subRoutesSnapshot =
          await subRoutesCollection.where('position', isNotEqualTo: -1).get();

      List<QueryDocumentSnapshot> subRouteDocs = subRoutesSnapshot.docs;

      subRouteDocs = subRouteDocs.where((doc) {
        return (doc['position'] as int) != 99;
      }).toList();

      subRouteDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      int newPosition = 1;
      for (QueryDocumentSnapshot subRouteDoc in subRouteDocs) {
        await subRoutesCollection.doc(subRouteDoc.id).update({
          'position': newPosition,
        });
        newPosition++;
      }

      print('SubRoutes re-sequenced successfully!');
    } catch (e) {
      print('Error updating subRoute or resequencing subRoutes: $e');
    }
  }

  static Future<void> deleteDrawerSubRoute({
    required String pageName,
    required String subRouteName,
  }) async {
    CollectionReference subRoutesCollection =
        fireStoreRoutesCollection.doc(pageName).collection('subRoutes');

    try {
      DocumentReference subRouteDocRef = subRoutesCollection.doc(subRouteName);

      await subRouteDocRef.update({
        'position': 99,
      });
      print('SubRoute $subRouteName position updated to -1 successfully!');

      QuerySnapshot subRoutesSnapshot =
          await subRoutesCollection.where('position', isNotEqualTo: -1).get();

      List<QueryDocumentSnapshot> subRouteDocs = subRoutesSnapshot.docs;

      subRouteDocs = subRouteDocs.where((doc) {
        return (doc['position'] as int) != 99;
      }).toList();

      subRouteDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      int newPosition = 1;
      for (QueryDocumentSnapshot subRouteDoc in subRouteDocs) {
        await subRoutesCollection.doc(subRouteDoc.id).update({
          'position': newPosition,
        });
        newPosition++;
      }

      print('SubRoutes re-sequenced successfully!');
    } catch (e) {
      print('Error updating subRoute or resequencing subRoutes: $e');
    }
  }

  // Get subPages in sub routesSupply documents
  static Future<List<String>> getSubRoutePagesDocumentIds(
      {required String routeName, required String subRouteName}) async {
    CollectionReference subPagesRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRouteName)
        .collection('subPages');

    try {
      QuerySnapshot querySnapshot = await subPagesRef.get();

      List<String> documentIds =
          querySnapshot.docs.map((doc) => doc.id).toList();

      return documentIds;
    } catch (e) {
      print('Error fetching subPages documents: $e');
      return [];
    }
  }

  static Future<String> getSubRoutePageId({
    required String routeName,
    required String subRouteName,
    required String subPageId,
  }) async {
    try {
      DocumentReference subPageRef = fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRouteName)
          .collection('subPages')
          .doc(subPageId);

      DocumentSnapshot subPageSnapshot = await subPageRef.get();

      if (subPageSnapshot.exists) {
        return subPageSnapshot['pageID'].toString();
      } else {
        print('SubPage does not exist in the specified subRoute');
        return "";
      }
    } catch (e) {
      print('Error fetching pageId: $e');
      return "";
    }
  }

  // Add subPages in sub routesSupply documents
  static Future<void> addSubRoutePage(
      {required String routeName,
      required String subRouteName,
      required String subPageId,
      required Map<String, dynamic> pageData,
      required bool isUpdate}) async {
    CollectionReference subPagesCollection = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRouteName)
        .collection('subPages');

    try {
      QuerySnapshot snapshot = await subPagesCollection.get();
      int maxPosition = 0;

      for (var doc in snapshot.docs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];
          if (position > maxPosition) {
            maxPosition = position;
          }
        }
      }

      int newPosition = maxPosition + 1;

      if (isUpdate) {
        await subPagesCollection.doc(subPageId).set(
          {
            ...pageData,
            'position': newPosition,
          },
          SetOptions(merge: true),
        );
      }

      if (!isUpdate) {
        await subPagesCollection.doc(subPageId).set(
          {
            ...pageData,
          },
          SetOptions(merge: true),
        );
      }

      print('Document $subPageId added/updated successfully');
    } catch (e) {
      print('Error adding/updating subPages document: $e');
    }
  }

  static Future<bool> checkForRestoreSubRoutePage({
    required String routeName,
    required String subRouteName,
    required String subPageId,
  }) async {
    try {
      DocumentReference subPageDoc = fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRouteName)
          .collection('subPages')
          .doc(subPageId);
      DocumentSnapshot snapshot = await subPageDoc.get();

      if (snapshot.exists) {
        Map<String, dynamic>? data = snapshot.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];

          if (position == -1 || position == 99) {
            return true;
          }
        }
      } else {}

      return false;
    } catch (e) {
      print('Failed to check position : $e');
      return false;
    }
  }

  static Future<void> restoreSubRouteSubPagePosition({
    required String routeName,
    required String subRouteName,
    required String subPageId,
    required int newPosition,
  }) async {
    DocumentReference subPageRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRouteName)
        .collection('subPages')
        .doc(subPageId);

    try {
      QuerySnapshot subPagesSnapshot = await fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRouteName)
          .collection('subPages')
          .where('position', isNotEqualTo: -1)
          .get();

      List<QueryDocumentSnapshot> subPageDocs = subPagesSnapshot.docs;

      subPageDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      for (QueryDocumentSnapshot doc in subPageDocs) {
        int currentPosition = doc['position'] as int;
        if (currentPosition >= newPosition && doc.id != subPageId) {
          await fireStoreRoutesCollection
              .doc(routeName)
              .collection('subRoutes')
              .doc(subRouteName)
              .collection('subPages')
              .doc(doc.id)
              .update({
            'position': currentPosition + 1,
          });
        }
      }

      await subPageRef.update({
        'position': newPosition,
      });
      print('Position field updated for document $subPageId in subPages!');

      int nextPosition = 1;
      for (QueryDocumentSnapshot doc in subPageDocs) {
        if (doc.id != subPageId && doc['position'] >= 1) {
          await fireStoreRoutesCollection
              .doc(routeName)
              .collection('subRoutes')
              .doc(subRouteName)
              .collection('subPages')
              .doc(doc.id)
              .update({
            'position': nextPosition,
          });
          nextPosition++;
        }
      }

      print('All subPages re-sequenced successfully!');
    } catch (e) {
      print('Error updating subPages document: $e');
    }
  }

  // Delete subPages in sub routesSupply documents
  static Future<void> deleteSpecificSubRoutePage({
    required String routeName,
    required String subRouteName,
    required String subPageId,
  }) async {
    DocumentReference subPageRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRouteName)
        .collection('subPages')
        .doc(subPageId);

    try {
      await subPageRef.update({
        'position': -1,
      });

      print(
          'Position field updated to -1 for document $subPageId in subPages!');

      QuerySnapshot subPagesSnapshot = await fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRouteName)
          .collection('subPages')
          .where('position', isNotEqualTo: -1)
          .get();

      List<QueryDocumentSnapshot> subPageDocs = subPagesSnapshot.docs;
      subPageDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      int newPosition = 1;
      for (QueryDocumentSnapshot subPageDoc in subPageDocs) {
        await fireStoreRoutesCollection
            .doc(routeName)
            .collection('subRoutes')
            .doc(subRouteName)
            .collection('subPages')
            .doc(subPageDoc.id)
            .update({
          'position': newPosition,
        });
        newPosition++;
      }

      print('All subPages re-sequenced successfully!');
    } catch (e) {
      print('Error updating subPages document: $e');
    }
  }

  static Future<List<String>> getSubSubRouteDocumentIds(
      {required String routeName, required String subRouteName}) async {
    CollectionReference subPagesRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRouteName)
        .collection('subRoutes');

    try {
      QuerySnapshot querySnapshot = await subPagesRef.get();

      List<String> documentIds =
          querySnapshot.docs.map((doc) => doc.id).toList();

      return documentIds;
    } catch (e) {
      print('Error fetching subPages documents: $e');
      return [];
    }
  }

  static Future<void> addSubSubRoute({
    required String pageName,
    required String subRouteName,
    required String subSubRouteName,
    required String buttonText,
    required String url,
  }) async {
    CollectionReference pages = fireStoreRoutesCollection;

    try {
      CollectionReference instances = pages
          .doc(pageName)
          .collection('subRoutes')
          .doc(subRouteName)
          .collection("subRoutes");

      QuerySnapshot snapshot = await instances.get();
      int maxPosition = 0;

      for (var doc in snapshot.docs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];
          if (position > maxPosition) {
            maxPosition = position;
          }
        }
      }

      int newPosition = maxPosition + 1;

      await instances.doc(subSubRouteName).set(
        {
          'buttonText': buttonText,
          'url': url,
          'timeStamp': Timestamp.now(),
          'position': newPosition,
        },
        SetOptions(merge: true),
      );

      print('SubRoute added successfully with position $newPosition');
    } catch (e) {
      print('Failed to add page or instance: $e');
    }
  }

  static Future<String?> fetchSubSubRouteUrlField(
      {required String route0,
      required String subRoute1,
      required String subRoute2}) async {
    try {
      CollectionReference pages = fireStoreRoutesCollection;
      DocumentSnapshot subRouteDoc = await pages
          .doc(route0)
          .collection('subRoutes')
          .doc(subRoute1)
          .collection("subRoutes")
          .doc(subRoute2)
          .get();

      if (subRouteDoc.exists) {
        Map<String, dynamic>? data =
            subRouteDoc.data() as Map<String, dynamic>?;
        return data?['url'] as String?;
      } else {
        print('SubRoute document does not exist.');
        return null;
      }
    } catch (e) {
      print('Failed to fetch URL field: $e');
      return null;
    }
  }

  static Future<bool> checkForRestoreSubSubRoute({
    required String routeName,
    required String subRouteName,
    required String subRouteId,
  }) async {
    try {
      DocumentReference subPageDoc = fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRouteName)
          .collection('subRoutes')
          .doc(subRouteId);
      DocumentSnapshot snapshot = await subPageDoc.get();

      if (snapshot.exists) {
        Map<String, dynamic>? data = snapshot.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];

          if (position == -1 || position == 99) {
            return true;
          }
        }
      } else {}

      return false;
    } catch (e) {
      print('Failed to check position : $e');
      return false;
    }
  }

  static Future<void> restoreSubSubRoutePosition({
    required String routeName,
    required String subRouteName,
    required String subRouteId,
    required int newPosition,
  }) async {
    DocumentReference subRouteRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRouteName)
        .collection('subRoutes')
        .doc(subRouteId);

    try {
      QuerySnapshot subRoutesSnapshot = await fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRouteName)
          .collection('subRoutes')
          .where('position', isNotEqualTo: -1)
          .get();

      List<QueryDocumentSnapshot> subRouteDocs = subRoutesSnapshot.docs;
      subRouteDocs = subRouteDocs.where((doc) {
        return (doc['position'] as int) != 99;
      }).toList();
      subRouteDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      for (QueryDocumentSnapshot doc in subRouteDocs) {
        int currentPosition = doc['position'] as int;
        if (currentPosition >= newPosition && doc.id != subRouteId) {
          await fireStoreRoutesCollection
              .doc(routeName)
              .collection('subRoutes')
              .doc(subRouteName)
              .collection('subRoutes')
              .doc(doc.id)
              .update({
            'position': currentPosition + 1,
          });
        }
      }

      await subRouteRef.update({
        'position': newPosition,
      });
      print('Position field updated for document $subRouteId in subRoutes!');

      int nextPosition = 1;
      for (QueryDocumentSnapshot doc in subRouteDocs) {
        if (doc.id != subRouteId && doc['position'] >= 1) {
          await fireStoreRoutesCollection
              .doc(routeName)
              .collection('subRoutes')
              .doc(subRouteName)
              .collection('subRoutes')
              .doc(doc.id)
              .update({
            'position': nextPosition,
          });
          nextPosition++;
        }
      }

      print('All subRoutes re-sequenced successfully!');
    } catch (e) {
      print('Error updating subRoutes document: $e');
    }
  }

  static Future<void> deleteSpecificSubSubRoute({
    required String routeName,
    required String subRouteName,
    required String subRouteId,
  }) async {
    DocumentReference subRouteRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRouteName)
        .collection('subRoutes')
        .doc(subRouteId);

    try {
      await subRouteRef.update({
        'position': -1,
      });

      print(
          'Position field updated to -1 for document $subRouteId in subRoutes!');

      QuerySnapshot subRoutesSnapshot = await fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRouteName)
          .collection('subRoutes')
          .where('position', isNotEqualTo: -1)
          .get();

      List<QueryDocumentSnapshot> subRouteDocs = subRoutesSnapshot.docs;
      subRouteDocs = subRouteDocs.where((doc) {
        return (doc['position'] as int) != 99;
      }).toList();
      subRouteDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      int newPosition = 1;
      for (QueryDocumentSnapshot subRouteDoc in subRouteDocs) {
        await fireStoreRoutesCollection
            .doc(routeName)
            .collection('subRoutes')
            .doc(subRouteName)
            .collection('subRoutes')
            .doc(subRouteDoc.id)
            .update({
          'position': newPosition,
        });
        newPosition++;
      }

      print('All subRoutes re-sequenced successfully!');
    } catch (e) {
      print('Error updating subRoutes document: $e');
    }
  }

  static Future<void> deleteDrawerSpecificSubSubRoute({
    required String routeName,
    required String subRouteName,
    required String subRouteId,
  }) async {
    DocumentReference subRouteRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRouteName)
        .collection('subRoutes')
        .doc(subRouteId);

    try {
      await subRouteRef.update({
        'position': 99,
      });

      print(
          'Position field updated to -1 for document $subRouteId in subRoutes!');

      QuerySnapshot subRoutesSnapshot = await fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRouteName)
          .collection('subRoutes')
          .where('position', isNotEqualTo: -1)
          .get();

      List<QueryDocumentSnapshot> subRouteDocs = subRoutesSnapshot.docs;
      subRouteDocs = subRouteDocs.where((doc) {
        return (doc['position'] as int) != 99;
      }).toList();
      subRouteDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      int newPosition = 1;
      for (QueryDocumentSnapshot subRouteDoc in subRouteDocs) {
        await fireStoreRoutesCollection
            .doc(routeName)
            .collection('subRoutes')
            .doc(subRouteName)
            .collection('subRoutes')
            .doc(subRouteDoc.id)
            .update({
          'position': newPosition,
        });
        newPosition++;
      }

      print('All subRoutes re-sequenced successfully!');
    } catch (e) {
      print('Error updating subRoutes document: $e');
    }
  }

  static Future<List<String>> getSubSubRouteSubPage(
      {required String selectedRoute,
      required String selectedSubRoute,
      required String selectedSubSubRoute}) async {
    try {
      CollectionReference instancesRef = fireStoreRoutesCollection
          .doc(selectedRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute)
          .collection('subRoutes')
          .doc(selectedSubSubRoute)
          .collection('subPages');

      QuerySnapshot querySnapshot = await instancesRef.get();

      List<String> documentIds =
          querySnapshot.docs.map((doc) => doc.id).toList();
      return documentIds;
    } catch (e) {
      print('Error getting document IDs: $e');
      return [];
    }
  }

  static Future<String> getSubPage2Id({
    required String routeName,
    required String subRoute1,
    required String subRoute2,
    required String subPageId,
  }) async {
    try {
      DocumentReference subPageRef = fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRoute1)
          .collection('subRoutes')
          .doc(subRoute2)
          .collection('subPages')
          .doc(subPageId);

      DocumentSnapshot subPageSnapshot = await subPageRef.get();

      if (subPageSnapshot.exists) {
        return subPageSnapshot['pageID'].toString();
      } else {
        print('SubPage does not exist in the specified subRoute');
        return "";
      }
    } catch (e) {
      print('Error fetching pageId: $e');
      return "";
    }
  }

  static Future<void> addSubSubPage({
    required String pageName,
    required String subPageName,
    required String selectedSubRoute,
    required String selectedSubSubRoute,
    required String pageId,
    required bool isUpdate,
  }) async {
    try {
      CollectionReference instances = fireStoreRoutesCollection
          .doc(pageName)
          .collection('subRoutes')
          .doc(selectedSubRoute)
          .collection('subRoutes')
          .doc(selectedSubSubRoute)
          .collection('subPages');
      QuerySnapshot snapshot = await instances.get();
      int maxPosition = 0;

      for (var doc in snapshot.docs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];
          if (position > maxPosition) {
            maxPosition = position;
          }
        }
      }

      int newPosition = maxPosition + 1;

      if (isUpdate) {
        await instances.doc(subPageName).set({
          'pageID': pageId,
          'position': newPosition,
        }, SetOptions(merge: true));
      }
      if (!isUpdate) {
        await instances.doc(subPageName).set({
          'pageID': pageId,
        }, SetOptions(merge: true));
      }

      print('SubPage added successfully with position $newPosition');
    } catch (e) {
      print('Failed to add page or instance: $e');
    }
  }

  static Future<bool> checkForRestoreSubSubPage({
    required String pageName,
    required String instanceName,
    required String selectedSubRoute,
    required String selectedSubSubRoute,
  }) async {
    try {
      DocumentReference subPageDoc = fireStoreRoutesCollection
          .doc(pageName)
          .collection('subRoutes')
          .doc(selectedSubRoute)
          .collection('subRoutes')
          .doc(selectedSubSubRoute)
          .collection('subPages')
          .doc(instanceName);
      DocumentSnapshot snapshot = await subPageDoc.get();

      if (snapshot.exists) {
        Map<String, dynamic>? data = snapshot.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];

          if (position == -1 || position == 99) {
            return true;
          }
        }
      } else {}

      return false;
    } catch (e) {
      print('Failed to check position : $e');
      return false;
    }
  }

  static Future<void> restoreSubSubPagePosition({
    required String pageName,
    required String instanceName,
    required String selectedSubRoute,
    required String selectedSubSubRoute,
    required int newPosition,
  }) async {
    CollectionReference subPagesCollection = fireStoreRoutesCollection
        .doc(pageName)
        .collection('subRoutes')
        .doc(selectedSubRoute)
        .collection('subRoutes')
        .doc(selectedSubSubRoute)
        .collection('subPages');

    try {
      DocumentReference instanceDocRef = subPagesCollection.doc(instanceName);

      QuerySnapshot subPagesSnapshot =
          await subPagesCollection.where('position', isNotEqualTo: -1).get();

      List<QueryDocumentSnapshot> subPageDocs = subPagesSnapshot.docs;
      subPageDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      for (QueryDocumentSnapshot doc in subPageDocs) {
        int currentPosition = doc['position'] as int;
        if (currentPosition >= newPosition && doc.id != instanceName) {
          await subPagesCollection.doc(doc.id).update({
            'position': currentPosition + 1,
          });
        }
      }

      await instanceDocRef.update({
        'position': newPosition,
      });
      print('Position field updated for instance $instanceName!');

      int nextPosition = 1;
      for (QueryDocumentSnapshot doc in subPageDocs) {
        if (doc.id != instanceName && doc['position'] >= 1) {
          await subPagesCollection.doc(doc.id).update({
            'position': nextPosition,
          });
          nextPosition++;
        }
      }

      print('All subPages re-sequenced successfully!');
    } catch (e) {
      print('Error updating subPages document: $e');
    }
  }

  static Future<void> deleteSubSubPage({
    required String pageName,
    required String instanceName,
    required String selectedSubRoute,
    required String selectedSubSubRoute,
  }) async {
    CollectionReference subPagesCollection = fireStoreRoutesCollection
        .doc(pageName)
        .collection('subRoutes')
        .doc(selectedSubRoute)
        .collection('subRoutes')
        .doc(selectedSubSubRoute)
        .collection('subPages');

    try {
      DocumentReference instanceDocRef = subPagesCollection.doc(instanceName);

      await instanceDocRef.update({
        'position': -1,
      });

      print('Position field updated to -1 for instance $instanceName!');

      QuerySnapshot subPagesSnapshot =
          await subPagesCollection.where('position', isNotEqualTo: -1).get();

      List<QueryDocumentSnapshot> subPageDocs = subPagesSnapshot.docs;
      subPageDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      int newPosition = 1;
      for (QueryDocumentSnapshot subPageDoc in subPageDocs) {
        await subPagesCollection.doc(subPageDoc.id).update({
          'position': newPosition,
        });
        newPosition++;
      }

      print('All subPages re-sequenced successfully!');
    } catch (e) {
      print('Error updating instance or its subPages: $e');
    }
  }

  static Future<void> copyRouteToTopLevel({
    required String sourceRouteName,
  }) async {
    try {
      CollectionReference fireStoreRoutesCollection =
          FirebaseFirestore.instance.collection("routesSupply");

      DocumentReference sourceRef =
          fireStoreRoutesCollection.doc(sourceRouteName);

      DocumentSnapshot sourceDoc = await sourceRef.get();

      if (sourceDoc.exists) {
        Map<String, dynamic> sourceData =
            sourceDoc.data() as Map<String, dynamic>;

        // Create a new document at the top level
        DocumentReference newRouteRef =
            fireStoreRoutesCollection.doc(sourceRouteName + "_copy");

        await newRouteRef.set(sourceData);

        await _copySub2Collection(sourceRef, newRouteRef, 'subPages');
        await _copySub2Collection(sourceRef, newRouteRef, 'subRoutes');

        print("Successfully copied route to top level under /routesSupply/");
      } else {
        throw Exception("Source Route does not exist!");
      }
    } catch (e) {
      print('Error copying Route to top level: $e');
    }
  }

  static Future<void> copySubRouteToTopLevel({
  required String sourceRouteName,
  required String sourceSubRouteName,
}) async {
  try {
    CollectionReference fireStoreRoutesCollection =
        FirebaseFirestore.instance.collection("routesSupply");

    // Reference to the selected subRoute
    DocumentReference sourceRef = fireStoreRoutesCollection
        .doc(sourceRouteName)
        .collection('subRoutes')
        .doc(sourceSubRouteName);

    DocumentSnapshot sourceDoc = await sourceRef.get();

    if (sourceDoc.exists) {
      Map<String, dynamic> sourceData =
          sourceDoc.data() as Map<String, dynamic>;

      // Ensure the copied subRoute is now at the top level under `/routesSupply/`
      DocumentReference newRouteRef = fireStoreRoutesCollection.doc(sourceSubRouteName);

      await newRouteRef.set(sourceData);

      // Copy all subPages and subRoutes under this new top-level route
      await _copySub2Collection(sourceRef, newRouteRef, 'subPages');
      await _copySub2Collection(sourceRef, newRouteRef, 'subRoutes');

      print("Successfully copied subRoute to top level under /routesSupply/");
    } else {
      throw Exception("Source SubRoute does not exist!");
    }
  } catch (e) {
    print('Error copying subRoute to top level: $e');
  }
}


  static Future<void> copyRouteIntoAnotherRouteSubRoutes({
    required String sourceRouteName,
    required String destinationRouteName,
  }) async {
    try {
      CollectionReference fireStoreRoutesCollection =
          FirebaseFirestore.instance.collection("routesSupply");

      DocumentReference sourceRef =
          fireStoreRoutesCollection.doc(sourceRouteName);

      DocumentReference destinationRef = fireStoreRoutesCollection
          .doc(destinationRouteName)
          .collection('subRoutes')
          .doc(sourceRouteName);

      DocumentSnapshot sourceDoc = await sourceRef.get();

      if (sourceDoc.exists) {
        Map<String, dynamic> sourceData =
            sourceDoc.data() as Map<String, dynamic>;

        await destinationRef.set(sourceData);

        await _copySub2Collection(sourceRef, destinationRef, 'subPages');
        await _copySub2Collection(sourceRef, destinationRef, 'subRoutes');
      } else {
        throw Exception("Source Route does not exist!");
      }
    } catch (e) {
      print('Error copying Route into another Route\'s subRoutes: $e');
    }
  }

  static Future<void> _copySub2Collection(
    DocumentReference sourceRef,
    DocumentReference destinationRef,
    String subCollectionName,
  ) async {
    try {
      CollectionReference sourceSubCollection =
          sourceRef.collection(subCollectionName);

      QuerySnapshot subCollectionSnapshot = await sourceSubCollection.get();

      for (QueryDocumentSnapshot doc in subCollectionSnapshot.docs) {
        DocumentReference destinationDocRef =
            destinationRef.collection(subCollectionName).doc(doc.id);

        await destinationDocRef.set(doc.data() as Map<String, dynamic>);

        if (subCollectionName == 'subRoutes') {
          await _copySubCollection(
              doc.reference, destinationDocRef, 'subPages');
          await _copySubCollection(
              doc.reference, destinationDocRef, 'subRoutes');
        }
      }
    } catch (e) {
      print('Error copying subCollection $subCollectionName: $e');
    }
  }

  static Future<void> copySubRouteOrSubSubRoute({
    required String sourceRouteName,
    required String sourceSubRouteName,
    String? sourceSubSubRouteName,
    required String destinationRouteName,
    String? destinationSubRouteName,
  }) async {
    try {
      CollectionReference fireStoreRoutesCollection =
          FirebaseFirestore.instance.collection("routesSupply");

      if (sourceSubSubRouteName != null) {
        print("Copying SubSubRoute...");
        await _copySubSubRoute(
          fireStoreRoutesCollection,
          sourceRouteName,
          sourceSubRouteName,
          sourceSubSubRouteName,
          destinationRouteName,
          destinationSubRouteName!,
        );
      } else if (destinationSubRouteName != null) {
        print("Copying SubRoute...");
        await _copySubRoute(
          fireStoreRoutesCollection,
          sourceRouteName,
          sourceSubRouteName,
          destinationRouteName,
          destinationSubRouteName,
        );
        print("Copied SubRoute...");
      } else {
        throw Exception(
            "Destination SubRoute name cannot be null for sub-route copy.");
      }
    } catch (e) {
      print('Error copying subRoute or subSubRoute: $e');
    }
  }

  static Future<void> _copySubRoute(
    CollectionReference fireStoreRoutesCollection,
    String sourceRouteName,
    String sourceSubRouteName,
    String destinationRouteName,
    String? destinationSubRouteName,
  ) async {
    try {
      DocumentReference sourceRef = fireStoreRoutesCollection
          .doc(sourceRouteName)
          .collection('subRoutes')
          .doc(sourceSubRouteName);

      DocumentSnapshot sourceDoc = await sourceRef.get();

      if (sourceDoc.exists) {
        DocumentReference destinationRef;
        if (destinationSubRouteName != null &&
            destinationSubRouteName == "Not Selected") {
          QuerySnapshot previousSubRoutesSnapshot =
              await fireStoreRoutesCollection
                  .doc(destinationRouteName)
                  .collection('subRoutes')
                  .where('position', isLessThan: 0)
                  .orderBy('position', descending: true)
                  .limit(1)
                  .get();

          if (previousSubRoutesSnapshot.docs.isNotEmpty) {
            String previousSubRouteId = previousSubRoutesSnapshot.docs.first.id;
            destinationRef = fireStoreRoutesCollection
                .doc(destinationRouteName)
                .collection('subRoutes')
                .doc(previousSubRouteId)
                .collection('subRoutes')
                .doc(sourceSubRouteName);
          } else {
            destinationRef = fireStoreRoutesCollection
                .doc(destinationRouteName)
                .collection('subRoutes')
                .doc(sourceSubRouteName);
          }
        } else {
          destinationRef = fireStoreRoutesCollection
              .doc(destinationRouteName)
              .collection('subRoutes')
              .doc(destinationSubRouteName!)
              .collection('subRoutes')
              .doc(sourceSubRouteName);
        }

        Map<String, dynamic> sourceData =
            sourceDoc.data() as Map<String, dynamic>;

        String sourceUrl = sourceData['url'] ?? '';
        if (sourceUrl.isNotEmpty) {
          List<String> urlParts = sourceUrl.split('/');
          if (urlParts.isNotEmpty) {
            if (urlParts.length > 1) {
              urlParts[1] = destinationRouteName;
              if (destinationSubRouteName != "Not Selected") {
                urlParts[2] = destinationSubRouteName;
              }
            }
            sourceData['url'] = '/${urlParts.sublist(1).join('/')}';
          }
        }

        int highestPosition = await _getHighestPosition(
          fireStoreRoutesCollection
              .doc(destinationRouteName)
              .collection('subRoutes'),
        );
        sourceData['position'] = highestPosition + 1;

        await destinationRef.set(sourceData);

        await _copySubCollection(sourceRef, destinationRef, 'subPages');
        await _copySubCollection(sourceRef, destinationRef, 'subRoutes');

        // await sourceRef.update({'position': -1});
      }
    } catch (e) {
      print('Error copying subRoute: $e');
    }
  }

  static Future<void> _copySubSubRoute(
    CollectionReference fireStoreRoutesCollection,
    String sourceRouteName,
    String sourceSubRouteName,
    String sourceSubSubRouteName,
    String destinationRouteName,
    String destinationSubRouteName,
  ) async {
    try {
      DocumentReference sourceRef = fireStoreRoutesCollection
          .doc(sourceRouteName)
          .collection('subRoutes')
          .doc(sourceSubRouteName)
          .collection('subRoutes')
          .doc(sourceSubSubRouteName);

      DocumentSnapshot sourceDoc = await sourceRef.get();

      if (sourceDoc.exists) {
        DocumentReference destinationRef;
        if (destinationSubRouteName == "Not Selected") {
          QuerySnapshot previousSubRoutesSnapshot =
              await fireStoreRoutesCollection
                  .doc(destinationRouteName)
                  .collection('subRoutes')
                  .where('position', isLessThan: 0)
                  .orderBy('position', descending: true)
                  .limit(1)
                  .get();

          if (previousSubRoutesSnapshot.docs.isNotEmpty) {
            String previousSubRouteId = previousSubRoutesSnapshot.docs.first.id;
            destinationRef = fireStoreRoutesCollection
                .doc(destinationRouteName)
                .collection('subRoutes')
                .doc(previousSubRouteId)
                .collection('subRoutes')
                .doc(sourceSubSubRouteName);
          } else {
            destinationRef = fireStoreRoutesCollection
                .doc(destinationRouteName)
                .collection('subRoutes')
                .doc(sourceSubSubRouteName);
          }
        } else {
          destinationRef = fireStoreRoutesCollection
              .doc(destinationRouteName)
              .collection('subRoutes')
              .doc(destinationSubRouteName)
              .collection('subRoutes')
              .doc(sourceSubSubRouteName);
        }

        Map<String, dynamic> sourceData =
            sourceDoc.data() as Map<String, dynamic>;

        int highestPosition = await _getHighestPosition(
          fireStoreRoutesCollection
              .doc(destinationRouteName)
              .collection('subRoutes')
              .doc(destinationSubRouteName)
              .collection('subRoutes'),
        );

        String sourceUrl = sourceData['url'];

        if (sourceUrl.contains(sourceSubRouteName)) {
          sourceUrl.replaceAll(sourceSubRouteName, destinationSubRouteName);
        }

        sourceData['position'] = highestPosition + 1;

        await destinationRef.set(sourceData);

        await _copySubCollection(sourceRef, destinationRef, 'subPages');

        // await sourceRef.update({'position': -1});
      }
    } catch (e) {
      print('Error copying subSubRoute: $e');
    }
  }

  static Future<void> _copySubCollection(
    DocumentReference sourceRef,
    DocumentReference destinationRef,
    String subCollectionName,
  ) async {
    try {
      CollectionReference sourceSubCollection =
          sourceRef.collection(subCollectionName);

      QuerySnapshot subCollectionSnapshot = await sourceSubCollection.get();

      for (QueryDocumentSnapshot doc in subCollectionSnapshot.docs) {
        DocumentReference destinationDocRef =
            destinationRef.collection(subCollectionName).doc(doc.id);

        await destinationDocRef.set(doc.data() as Map<String, dynamic>);

        if (subCollectionName == 'subRoutes') {
          await _copySubCollection(
              sourceSubCollection.doc(doc.id), destinationDocRef, 'subPages');
        }
      }
    } catch (e) {
      print('Error copying subCollection $subCollectionName: $e');
    }
  }

  static Future<int> _getHighestPosition(
      CollectionReference collectionRef) async {
    try {
      QuerySnapshot querySnapshot = await collectionRef
          .orderBy('position', descending: true)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        return querySnapshot.docs.first['position'] as int;
      } else {
        return 0;
      }
    } catch (e) {
      print('Error getting highest position: $e');
      return 0;
    }
  }

  static Future<List<String>> getSubRoute3DocumentIds(
      {required String routeName,
      required String subRouteName,
      required String subRouteName2}) async {
    CollectionReference subPagesRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRouteName)
        .collection('subRoutes')
        .doc(subRouteName2)
        .collection('subRoutes');

    try {
      QuerySnapshot querySnapshot = await subPagesRef.get();

      List<String> documentIds =
          querySnapshot.docs.map((doc) => doc.id).toList();

      return documentIds;
    } catch (e) {
      print('Error fetching subPages documents: $e');
      return [];
    }
  }

  static Future<void> addSubRoute3({
    required String pageName,
    required String subRouteName,
    required String subRoute2,
    required String subRoute3Name,
    required String buttonText,
    required String url,
  }) async {
    CollectionReference pages = fireStoreRoutesCollection;

    try {
      CollectionReference instances = pages
          .doc(pageName)
          .collection('subRoutes')
          .doc(subRouteName)
          .collection("subRoutes")
          .doc(subRoute2)
          .collection("subRoutes");

      QuerySnapshot snapshot = await instances.get();
      int maxPosition = 0;

      for (var doc in snapshot.docs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];
          if (position > maxPosition) {
            maxPosition = position;
          }
        }
      }

      int newPosition = maxPosition + 1;

      await instances.doc(subRoute3Name).set(
        {
          'buttonText': buttonText,
          'url': url,
          'timeStamp': Timestamp.now(),
          'position': newPosition,
        },
        SetOptions(merge: true),
      );

      print('SubRoute added successfully with position $newPosition');
    } catch (e) {
      print('Failed to add page or instance: $e');
    }
  }

  static Future<String?> fetchSubRoute3UrlField(
      {required String route0,
      required String subRoute1,
      required String subRoute2,
      required String subRoute3}) async {
    try {
      CollectionReference pages = fireStoreRoutesCollection;
      DocumentSnapshot subRouteDoc = await pages
          .doc(route0)
          .collection('subRoutes')
          .doc(subRoute1)
          .collection("subRoutes")
          .doc(subRoute2)
          .collection("subRoutes")
          .doc(subRoute3)
          .get();

      if (subRouteDoc.exists) {
        Map<String, dynamic>? data =
            subRouteDoc.data() as Map<String, dynamic>?;
        return data?['url'] as String?;
      } else {
        print('SubRoute document does not exist.');
        return null;
      }
    } catch (e) {
      print('Failed to fetch URL field: $e');
      return null;
    }
  }

  static Future<bool> checkForRestoreSubRoute3({
    required String routeName,
    required String subRouteName,
    required String subRouteId,
    required String subRouteId3,
  }) async {
    try {
      DocumentReference subPageDoc = fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRouteName)
          .collection('subRoutes')
          .doc(subRouteId)
          .collection('subRoutes')
          .doc(subRouteId3);
      DocumentSnapshot snapshot = await subPageDoc.get();

      if (snapshot.exists) {
        Map<String, dynamic>? data = snapshot.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];

          if (position == -1 || position == 99) {
            return true;
          }
        }
      } else {}

      return false;
    } catch (e) {
      print('Failed to check position : $e');
      return false;
    }
  }

  static Future<void> restoreSubRoute3Position({
    required String routeName,
    required String subRouteName,
    required String subRouteId,
    required String subRoute3,
    required int newPosition,
  }) async {
    DocumentReference subRouteRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRouteName)
        .collection('subRoutes')
        .doc(subRouteId)
        .collection('subRoutes')
        .doc(subRoute3);

    try {
      QuerySnapshot subRoutesSnapshot = await fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRouteName)
          .collection('subRoutes')
          .doc(subRouteId)
          .collection('subRoutes')
          .where('position', isNotEqualTo: -1)
          .get();

      List<QueryDocumentSnapshot> subRouteDocs = subRoutesSnapshot.docs;
      subRouteDocs = subRouteDocs.where((doc) {
        return (doc['position'] as int) != 99;
      }).toList();
      subRouteDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      for (QueryDocumentSnapshot doc in subRouteDocs) {
        int currentPosition = doc['position'] as int;
        if (currentPosition >= newPosition && doc.id != subRoute3) {
          await fireStoreRoutesCollection
              .doc(routeName)
              .collection('subRoutes')
              .doc(subRouteName)
              .collection('subRoutes')
              .doc(subRouteId)
              .collection('subRoutes')
              .doc(doc.id)
              .update({
            'position': currentPosition + 1,
          });
        }
      }

      await subRouteRef.update({
        'position': newPosition,
      });
      print('Position field updated for document $subRouteId in subRoutes!');

      int nextPosition = 1;
      for (QueryDocumentSnapshot doc in subRouteDocs) {
        if (doc.id != subRoute3 && doc['position'] >= 1) {
          await fireStoreRoutesCollection
              .doc(routeName)
              .collection('subRoutes')
              .doc(subRouteName)
              .collection('subRoutes')
              .doc(subRouteId)
              .collection('subRoutes')
              .doc(doc.id)
              .update({
            'position': nextPosition,
          });
          nextPosition++;
        }
      }

      print('All subRoutes re-sequenced successfully!');
    } catch (e) {
      print('Error updating subRoutes document: $e');
    }
  }

  static Future<void> deleteSpecificSubRoute3({
    required String routeName,
    required String subRouteName,
    required String subRouteId,
    required String subRoute3,
  }) async {
    DocumentReference subRouteRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRouteName)
        .collection('subRoutes')
        .doc(subRouteId)
        .collection('subRoutes')
        .doc(subRoute3);

    try {
      await subRouteRef.update({
        'position': -1,
      });

      print(
          'Position field updated to -1 for document $subRoute3 in subRoutes!');

      QuerySnapshot subRoutesSnapshot = await fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRouteName)
          .collection('subRoutes')
          .doc(subRouteId)
          .collection('subRoutes')
          .where('position', isNotEqualTo: -1)
          .get();

      List<QueryDocumentSnapshot> subRouteDocs = subRoutesSnapshot.docs;
      subRouteDocs = subRouteDocs.where((doc) {
        return (doc['position'] as int) != 99;
      }).toList();
      subRouteDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      int newPosition = 1;
      for (QueryDocumentSnapshot subRouteDoc in subRouteDocs) {
        await fireStoreRoutesCollection
            .doc(routeName)
            .collection('subRoutes')
            .doc(subRouteName)
            .collection('subRoutes')
            .doc(subRouteId)
            .collection('subRoutes')
            .doc(subRouteDoc.id)
            .update({
          'position': newPosition,
        });
        newPosition++;
      }

      print('All subRoutes re-sequenced successfully!');
    } catch (e) {
      print('Error updating subRoutes document: $e');
    }
  }

  static Future<void> deleteDrawerSpecificSubRoute3({
    required String routeName,
    required String subRouteName,
    required String subRouteId,
    required String subRoute3,
  }) async {
    DocumentReference subRouteRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRouteName)
        .collection('subRoutes')
        .doc(subRouteId)
        .collection('subRoutes')
        .doc(subRoute3);

    try {
      await subRouteRef.update({
        'position': 99,
      });

      print(
          'Position field updated to -1 for document $subRoute3 in subRoutes!');

      QuerySnapshot subRoutesSnapshot = await fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRouteName)
          .collection('subRoutes')
          .doc(subRouteId)
          .collection('subRoutes')
          .where('position', isNotEqualTo: -1)
          .get();

      List<QueryDocumentSnapshot> subRouteDocs = subRoutesSnapshot.docs;
      subRouteDocs = subRouteDocs.where((doc) {
        return (doc['position'] as int) != 99;
      }).toList();
      subRouteDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      int newPosition = 1;
      for (QueryDocumentSnapshot subRouteDoc in subRouteDocs) {
        await fireStoreRoutesCollection
            .doc(routeName)
            .collection('subRoutes')
            .doc(subRouteName)
            .collection('subRoutes')
            .doc(subRouteId)
            .collection('subRoutes')
            .doc(subRouteDoc.id)
            .update({
          'position': newPosition,
        });
        newPosition++;
      }

      print('All subRoutes re-sequenced successfully!');
    } catch (e) {
      print('Error updating subRoutes document: $e');
    }
  }

  static Future<List<String>> getSubRouteSubPage3({
    required String selectedRoute,
    required String selectedSubRoute,
    required String selectedSubRoute2,
    required String selectedSubRoute3,
  }) async {
    try {
      CollectionReference instancesRef = fireStoreRoutesCollection
          .doc(selectedRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute2)
          .collection('subRoutes')
          .doc(selectedSubRoute3)
          .collection('subPages');

      QuerySnapshot querySnapshot = await instancesRef.get();

      List<String> documentIds =
          querySnapshot.docs.map((doc) => doc.id).toList();
      return documentIds;
    } catch (e) {
      print('Error getting document IDs: $e');
      return [];
    }
  }

  static Future<String> getSubPage3Id({
    required String selectedRoute,
    required String selectedSubRoute,
    required String selectedSubRoute2,
    required String selectedSubRoute3,
    required String subPageId,
  }) async {
    try {
      DocumentReference subPageRef = fireStoreRoutesCollection
          .doc(selectedRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute2)
          .collection('subRoutes')
          .doc(selectedSubRoute3)
          .collection('subPages')
          .doc(subPageId);

      DocumentSnapshot subPageSnapshot = await subPageRef.get();

      if (subPageSnapshot.exists) {
        return subPageSnapshot['pageID'].toString();
      } else {
        print('SubPage does not exist in the specified subRoute');
        return "";
      }
    } catch (e) {
      print('Error fetching pageId: $e');
      return "";
    }
  }

  static Future<void> addSubRouteSubPage3(
      {required String pageName,
      required String subPageName,
      required String selectedSubRoute,
      required String selectedSubRoute2,
      required String selectedSubRoute3,
      required String pageId,
      required bool isUpdate}) async {
    try {
      CollectionReference instances = fireStoreRoutesCollection
          .doc(pageName)
          .collection('subRoutes')
          .doc(selectedSubRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute2)
          .collection('subRoutes')
          .doc(selectedSubRoute3)
          .collection('subPages');
      QuerySnapshot snapshot = await instances.get();
      int maxPosition = 0;

      for (var doc in snapshot.docs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];
          if (position > maxPosition) {
            maxPosition = position;
          }
        }
      }

      int newPosition = maxPosition + 1;

      if (isUpdate) {
        await instances.doc(subPageName).set({
          'pageID': pageId,
          'position': newPosition,
        }, SetOptions(merge: true));
      }

      if (!isUpdate) {
        await instances.doc(subPageName).set({
          'pageID': pageId,
        }, SetOptions(merge: true));
      }

      print('SubPage added successfully with position $newPosition');
    } catch (e) {
      print('Failed to add page or instance: $e');
    }
  }

  static Future<bool> checkForRestoreSubRouteSubPage3({
    required String pageName,
    required String instanceName,
    required String selectedSubRoute,
    required String selectedSubRoute2,
    required String selectedSubRoute3,
  }) async {
    try {
      DocumentReference subPageDoc = fireStoreRoutesCollection
          .doc(pageName)
          .collection('subRoutes')
          .doc(selectedSubRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute2)
          .collection('subRoutes')
          .doc(selectedSubRoute3)
          .collection('subPages')
          .doc(instanceName);
      DocumentSnapshot snapshot = await subPageDoc.get();

      if (snapshot.exists) {
        Map<String, dynamic>? data = snapshot.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];

          if (position == -1 || position == 99) {
            return true;
          }
        }
      } else {}

      return false;
    } catch (e) {
      print('Failed to check position : $e');
      return false;
    }
  }

  static Future<void> restoreSubRouteSubPage3Position({
    required String pageName,
    required String instanceName,
    required String selectedSubRoute,
    required String selectedSubRoute2,
    required String selectedSubRoute3,
    required int newPosition,
  }) async {
    CollectionReference subPagesCollection = fireStoreRoutesCollection
        .doc(pageName)
        .collection('subRoutes')
        .doc(selectedSubRoute)
        .collection('subRoutes')
        .doc(selectedSubRoute2)
        .collection('subRoutes')
        .doc(selectedSubRoute3)
        .collection('subPages');

    try {
      DocumentReference instanceDocRef = subPagesCollection.doc(instanceName);

      QuerySnapshot subPagesSnapshot =
          await subPagesCollection.where('position', isNotEqualTo: -1).get();
      List<QueryDocumentSnapshot> subPageDocs = subPagesSnapshot.docs;

      subPageDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      for (QueryDocumentSnapshot doc in subPageDocs) {
        int currentPosition = doc['position'] as int;
        if (currentPosition >= newPosition && doc.id != instanceName) {
          await subPagesCollection.doc(doc.id).update({
            'position': currentPosition + 1,
          });
        }
      }

      await instanceDocRef.update({
        'position': newPosition,
      });
      print('Position field updated for instance $instanceName!');

      int nextPosition = 1;
      for (QueryDocumentSnapshot doc in subPageDocs) {
        if (doc.id != instanceName && doc['position'] >= 1) {
          await subPagesCollection.doc(doc.id).update({
            'position': nextPosition,
          });
          nextPosition++;
        }
      }

      print('All subPages re-sequenced successfully!');
    } catch (e) {
      print('Error updating subPages document: $e');
    }
  }

  static Future<void> deleteSubRouteSubPage3({
    required String pageName,
    required String instanceName,
    required String selectedSubRoute,
    required String selectedSubRoute2,
    required String selectedSubRoute3,
  }) async {
    CollectionReference subPagesCollection = fireStoreRoutesCollection
        .doc(pageName)
        .collection('subRoutes')
        .doc(selectedSubRoute)
        .collection('subRoutes')
        .doc(selectedSubRoute2)
        .collection('subRoutes')
        .doc(selectedSubRoute3)
        .collection('subPages');

    try {
      DocumentReference instanceDocRef = subPagesCollection.doc(instanceName);

      await instanceDocRef.update({
        'position': -1,
      });

      print('Position field updated to -1 for instance $instanceName!');

      QuerySnapshot subPagesSnapshot =
          await subPagesCollection.where('position', isNotEqualTo: -1).get();

      List<QueryDocumentSnapshot> subPageDocs = subPagesSnapshot.docs;

      subPageDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      int newPosition = 1;
      for (QueryDocumentSnapshot subPageDoc in subPageDocs) {
        await subPagesCollection.doc(subPageDoc.id).update({
          'position': newPosition,
        });
        newPosition++;
      }

      print('All subPages re-sequenced successfully!');
    } catch (e) {
      print('Error updating instance or its subPages: $e');
    }
  }

  static Future<List<String>> getSubRoute4DocumentIds(
      {required String routeName,
      required String subRouteName,
      required String subRouteName2,
      required String subRouteName3}) async {
    CollectionReference subPagesRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRouteName)
        .collection('subRoutes')
        .doc(subRouteName2)
        .collection('subRoutes')
        .doc(subRouteName3)
        .collection('subRoutes');

    try {
      QuerySnapshot querySnapshot = await subPagesRef.get();

      List<String> documentIds =
          querySnapshot.docs.map((doc) => doc.id).toList();

      return documentIds;
    } catch (e) {
      print('Error fetching subPages documents: $e');
      return [];
    }
  }

  static Future<void> addSubRoute4({
    required String pageName,
    required String subRouteName,
    required String subRoute2,
    required String subRoute3,
    required String subRoute4Name,
    required String buttonText,
    required String url,
  }) async {
    CollectionReference pages = fireStoreRoutesCollection;

    try {
      CollectionReference instances = pages
          .doc(pageName)
          .collection('subRoutes')
          .doc(subRouteName)
          .collection("subRoutes")
          .doc(subRoute2)
          .collection("subRoutes")
          .doc(subRoute3)
          .collection("subRoutes");

      QuerySnapshot snapshot = await instances.get();
      int maxPosition = 0;

      for (var doc in snapshot.docs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];
          if (position > maxPosition) {
            maxPosition = position;
          }
        }
      }

      int newPosition = maxPosition + 1;

      await instances.doc(subRoute4Name).set(
        {
          'buttonText': buttonText,
          'url': url,
          'timeStamp': Timestamp.now(),
          'position': newPosition,
        },
        SetOptions(merge: true),
      );

      print('SubRoute added successfully with position $newPosition');
    } catch (e) {
      print('Failed to add page or instance: $e');
    }
  }

  static Future<bool> checkForRestoreSubRoute4({
    required String routeName,
    required String subRouteId1,
    required String subRouteId2,
    required String subRouteId3,
    required String subRouteId4,
  }) async {
    try {
      DocumentReference subPageDoc = fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRouteId1)
          .collection('subRoutes')
          .doc(subRouteId2)
          .collection('subRoutes')
          .doc(subRouteId3)
          .collection('subRoutes')
          .doc(subRouteId4);
      DocumentSnapshot snapshot = await subPageDoc.get();

      if (snapshot.exists) {
        Map<String, dynamic>? data = snapshot.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];

          if (position == -1 || position == 99) {
            return true;
          }
        }
      } else {}

      return false;
    } catch (e) {
      print('Failed to check position : $e');
      return false;
    }
  }

  static Future<void> restoreSubRoute4Position({
    required String routeName,
    required String subRoute1,
    required String subRoute2,
    required String subRoute3,
    required String subRoute4,
    required int newPosition,
  }) async {
    DocumentReference subRouteRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRoute1)
        .collection('subRoutes')
        .doc(subRoute2)
        .collection('subRoutes')
        .doc(subRoute3)
        .collection('subRoutes')
        .doc(subRoute4);

    try {
      QuerySnapshot subRoutesSnapshot = await fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRoute1)
          .collection('subRoutes')
          .doc(subRoute2)
          .collection('subRoutes')
          .doc(subRoute3)
          .collection('subRoutes')
          .where('position', isNotEqualTo: -1)
          .get();

      List<QueryDocumentSnapshot> subRouteDocs = subRoutesSnapshot.docs;
      subRouteDocs = subRouteDocs.where((doc) {
        return (doc['position'] as int) != 99;
      }).toList();
      subRouteDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      for (QueryDocumentSnapshot doc in subRouteDocs) {
        int currentPosition = doc['position'] as int;
        if (currentPosition >= newPosition && doc.id != subRoute4) {
          await fireStoreRoutesCollection
              .doc(routeName)
              .collection('subRoutes')
              .doc(subRoute1)
              .collection('subRoutes')
              .doc(subRoute2)
              .collection('subRoutes')
              .doc(subRoute3)
              .collection('subRoutes')
              .doc(doc.id)
              .update({
            'position': currentPosition + 1,
          });
        }
      }

      await subRouteRef.update({
        'position': newPosition,
      });
      print('Position field updated for document  in subRoutes!');

      int nextPosition = 1;
      for (QueryDocumentSnapshot doc in subRouteDocs) {
        if (doc.id != subRoute4 && doc['position'] >= 1) {
          await fireStoreRoutesCollection
              .doc(routeName)
              .collection('subRoutes')
              .doc(subRoute1)
              .collection('subRoutes')
              .doc(subRoute2)
              .collection('subRoutes')
              .doc(subRoute3)
              .collection('subRoutes')
              .doc(doc.id)
              .update({
            'position': nextPosition,
          });
          nextPosition++;
        }
      }

      print('All subRoutes re-sequenced successfully!');
    } catch (e) {
      print('Error updating subRoutes document: $e');
    }
  }

  static Future<void> deleteSpecificSubRoute4({
    required String routeName,
    required String subRoute1,
    required String subRoute2,
    required String subRoute3,
    required String subRoute4,
  }) async {
    DocumentReference subRouteRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRoute1)
        .collection('subRoutes')
        .doc(subRoute2)
        .collection('subRoutes')
        .doc(subRoute3)
        .collection('subRoutes')
        .doc(subRoute4);

    try {
      await subRouteRef.update({
        'position': -1,
      });

      print('Position field updated to -1 for document in subRoutes!');

      QuerySnapshot subRoutesSnapshot = await fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRoute1)
          .collection('subRoutes')
          .doc(subRoute2)
          .collection('subRoutes')
          .doc(subRoute3)
          .collection('subRoutes')
          .where('position', isNotEqualTo: -1)
          .get();

      List<QueryDocumentSnapshot> subRouteDocs = subRoutesSnapshot.docs;
      subRouteDocs = subRouteDocs.where((doc) {
        return (doc['position'] as int) != 99;
      }).toList();
      subRouteDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      int newPosition = 1;
      for (QueryDocumentSnapshot subRouteDoc in subRouteDocs) {
        await fireStoreRoutesCollection
            .doc(routeName)
            .collection('subRoutes')
            .doc(subRoute2)
            .collection('subRoutes')
            .doc(subRoute3)
            .collection('subRoutes')
            .doc(subRouteDoc.id)
            .update({
          'position': newPosition,
        });
        newPosition++;
      }

      print('All subRoutes re-sequenced successfully!');
    } catch (e) {
      print('Error updating subRoutes document: $e');
    }
  }

  static Future<void> deleteDrawerSpecificSubRoute4({
    required String routeName,
    required String subRoute1,
    required String subRoute2,
    required String subRoute3,
    required String subRoute4,
  }) async {
    DocumentReference subRouteRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRoute1)
        .collection('subRoutes')
        .doc(subRoute2)
        .collection('subRoutes')
        .doc(subRoute3)
        .collection('subRoutes')
        .doc(subRoute4);

    try {
      await subRouteRef.update({
        'position': 99,
      });

      print('Position field updated to -1 for document in subRoutes!');

      QuerySnapshot subRoutesSnapshot = await fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRoute1)
          .collection('subRoutes')
          .doc(subRoute2)
          .collection('subRoutes')
          .doc(subRoute3)
          .collection('subRoutes')
          .where('position', isNotEqualTo: -1)
          .get();

      List<QueryDocumentSnapshot> subRouteDocs = subRoutesSnapshot.docs;
      subRouteDocs = subRouteDocs.where((doc) {
        return (doc['position'] as int) != 99;
      }).toList();
      subRouteDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      int newPosition = 1;
      for (QueryDocumentSnapshot subRouteDoc in subRouteDocs) {
        await fireStoreRoutesCollection
            .doc(routeName)
            .collection('subRoutes')
            .doc(subRoute2)
            .collection('subRoutes')
            .doc(subRoute3)
            .collection('subRoutes')
            .doc(subRouteDoc.id)
            .update({
          'position': newPosition,
        });
        newPosition++;
      }

      print('All subRoutes re-sequenced successfully!');
    } catch (e) {
      print('Error updating subRoutes document: $e');
    }
  }

  static Future<List<String>> getSubRouteSubPage4({
    required String selectedRoute,
    required String selectedSubRoute,
    required String selectedSubRoute2,
    required String selectedSubRoute3,
    required String selectedSubRoute4,
  }) async {
    try {
      CollectionReference instancesRef = fireStoreRoutesCollection
          .doc(selectedRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute2)
          .collection('subRoutes')
          .doc(selectedSubRoute3)
          .collection('subRoutes')
          .doc(selectedSubRoute4)
          .collection('subPages');

      QuerySnapshot querySnapshot = await instancesRef.get();

      List<String> documentIds =
          querySnapshot.docs.map((doc) => doc.id).toList();
      return documentIds;
    } catch (e) {
      print('Error getting document IDs: $e');
      return [];
    }
  }

  static Future<String> getSubPage4Id({
    required String selectedRoute,
    required String selectedSubRoute,
    required String selectedSubRoute2,
    required String selectedSubRoute3,
    required String selectedSubRoute4,
    required String subPageId,
  }) async {
    try {
      DocumentReference subPageRef = fireStoreRoutesCollection
          .doc(selectedRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute2)
          .collection('subRoutes')
          .doc(selectedSubRoute3)
          .collection('subRoutes')
          .doc(selectedSubRoute4)
          .collection('subPages')
          .doc(subPageId);

      DocumentSnapshot subPageSnapshot = await subPageRef.get();

      if (subPageSnapshot.exists) {
        return subPageSnapshot['pageID'].toString();
      } else {
        print('SubPage does not exist in the specified subRoute');
        return "";
      }
    } catch (e) {
      print('Error fetching pageId: $e');
      return "";
    }
  }

  // static Future<void> addSubRouteSubPage4({
  //   required String pageName,
  //   required String subPageName,
  //   required String selectedSubRoute,
  //   required String selectedSubRoute2,
  //   required String selectedSubRoute3,
  //   required String selectedSubRoute4,
  //   required String pageId,
  //   required bool isUpdate,
  // }) async {
  //   try {
  //     CollectionReference instances = fireStoreRoutesCollection
  //         .doc(pageName)
  //         .collection('subRoutes')
  //         .doc(selectedSubRoute)
  //         .collection('subRoutes')
  //         .doc(selectedSubRoute2)
  //         .collection('subRoutes')
  //         .doc(selectedSubRoute3)
  //         .collection('subPages')
  //         .doc(selectedSubRoute4)
  //         .collection('subPages');
  //     QuerySnapshot snapshot = await instances.get();
  //     int maxPosition = 0;

  //     for (var doc in snapshot.docs) {
  //       Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

  //       if (data != null && data.containsKey('position')) {
  //         int position = data['position'];
  //         if (position > maxPosition) {
  //           maxPosition = position;
  //         }
  //       }
  //     }

  //     int newPosition = maxPosition + 1;

  //     if (isUpdate) {
  //       await instances.doc(subPageName).set({
  //         'pageID': pageId,
  //         'position': newPosition,
  //       }, SetOptions(merge: true));
  //     }

  //     if (!isUpdate) {
  //       await instances.doc(subPageName).set({
  //         'pageID': pageId,
  //         // 'position': newPosition,
  //       }, SetOptions(merge: true));
  //     }

  //     print('SubPage added successfully with position $newPosition');
  //   } catch (e) {
  //     print('Failed to add page or instance: $e');
  //   }
  // }

  static Future<void> addSubRouteSubPage4(
      {required String pageName,
      required String subPageName,
      required String selectedSubRoute,
      required String selectedSubRoute2,
      required String selectedSubRoute3,
      required String selectedSubRoute4,
      required String pageId,
      required bool isUpdate}) async {
    try {
      CollectionReference instances = fireStoreRoutesCollection
          .doc(pageName)
          .collection('subRoutes')
          .doc(selectedSubRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute2)
          .collection('subRoutes')
          .doc(selectedSubRoute3)
          .collection('subRoutes')
          .doc(selectedSubRoute4)
          .collection('subPages');
      QuerySnapshot snapshot = await instances.get();
      int maxPosition = 0;

      for (var doc in snapshot.docs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];
          if (position > maxPosition) {
            maxPosition = position;
          }
        }
      }

      int newPosition = maxPosition + 1;

      if (isUpdate) {
        await instances.doc(subPageName).set({
          'pageID': pageId,
          'position': newPosition,
        }, SetOptions(merge: true));
      }

      if (!isUpdate) {
        await instances.doc(subPageName).set({
          'pageID': pageId,
        }, SetOptions(merge: true));
      }

      print('SubPage added successfully with position $newPosition');
    } catch (e) {
      print('Failed to add page or instance: $e');
    }
  }

  static Future<bool> checkForRestoreSubRouteSubPage4({
    required String pageName,
    required String instanceName,
    required String selectedSubRoute,
    required String selectedSubRoute2,
    required String selectedSubRoute3,
    required String selectedSubRoute4,
  }) async {
    try {
      DocumentReference subPageDoc = fireStoreRoutesCollection
          .doc(pageName)
          .collection('subRoutes')
          .doc(selectedSubRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute2)
          .collection('subRoutes')
          .doc(selectedSubRoute3)
          .collection('subRoutes')
          .doc(selectedSubRoute4)
          .collection('subPages')
          .doc(instanceName);
      DocumentSnapshot snapshot = await subPageDoc.get();

      if (snapshot.exists) {
        Map<String, dynamic>? data = snapshot.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];

          if (position == -1 || position == 99) {
            return true;
          }
        }
      } else {}

      return false;
    } catch (e) {
      print('Failed to check position : $e');
      return false;
    }
  }

  static Future<void> restoreSubRouteSubPage4Position({
    required String pageName,
    required String instanceName,
    required String selectedSubRoute,
    required String selectedSubRoute2,
    required String selectedSubRoute3,
    required String selectedSubRoute4,
    required int newPosition,
  }) async {
    CollectionReference subPagesCollection = fireStoreRoutesCollection
        .doc(pageName)
        .collection('subRoutes')
        .doc(selectedSubRoute)
        .collection('subRoutes')
        .doc(selectedSubRoute2)
        .collection('subRoutes')
        .doc(selectedSubRoute3)
        .collection('subRoutes')
        .doc(selectedSubRoute4)
        .collection('subPages');

    try {
      DocumentReference instanceDocRef = subPagesCollection.doc(instanceName);

      QuerySnapshot subPagesSnapshot =
          await subPagesCollection.where('position', isNotEqualTo: -1).get();
      List<QueryDocumentSnapshot> subPageDocs = subPagesSnapshot.docs;
      subPageDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      for (QueryDocumentSnapshot doc in subPageDocs) {
        int currentPosition = doc['position'] as int;
        if (currentPosition >= newPosition && doc.id != instanceName) {
          await subPagesCollection.doc(doc.id).update({
            'position': currentPosition + 1,
          });
        }
      }

      await instanceDocRef.update({
        'position': newPosition,
      });
      print('Position field updated for instance $instanceName!');

      int nextPosition = 1;
      for (QueryDocumentSnapshot doc in subPageDocs) {
        if (doc.id != instanceName && doc['position'] >= 1) {
          await subPagesCollection.doc(doc.id).update({
            'position': nextPosition,
          });
          nextPosition++;
        }
      }

      print('All subPages re-sequenced successfully!');
    } catch (e) {
      print('Error updating subPages document: $e');
    }
  }

  static Future<void> deleteSubRouteSubPage4({
    required String pageName,
    required String instanceName,
    required String selectedSubRoute,
    required String selectedSubRoute2,
    required String selectedSubRoute3,
    required String selectedSubRoute4,
  }) async {
    CollectionReference subPagesCollection = fireStoreRoutesCollection
        .doc(pageName)
        .collection('subRoutes')
        .doc(selectedSubRoute)
        .collection('subRoutes')
        .doc(selectedSubRoute2)
        .collection('subRoutes')
        .doc(selectedSubRoute3)
        .collection('subRoutes')
        .doc(selectedSubRoute4)
        .collection('subPages');

    try {
      DocumentReference instanceDocRef = subPagesCollection.doc(instanceName);

      await instanceDocRef.update({
        'position': -1,
      });

      print('Position field updated to -1 for instance $instanceName!');

      QuerySnapshot subPagesSnapshot =
          await subPagesCollection.where('position', isNotEqualTo: -1).get();

      List<QueryDocumentSnapshot> subPageDocs = subPagesSnapshot.docs;
      subPageDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      int newPosition = 1;
      for (QueryDocumentSnapshot subPageDoc in subPageDocs) {
        await subPagesCollection.doc(subPageDoc.id).update({
          'position': newPosition,
        });
        newPosition++;
      }

      print('All subPages re-sequenced successfully!');
    } catch (e) {
      print('Error updating instance or its subPages: $e');
    }
  }

  static Future<List<String>> getSubRoute5DocumentIds({
    required String routeName,
    required String subRouteName,
    required String subRouteName2,
    required String subRouteName3,
    required String subRouteName4,
  }) async {
    CollectionReference subPagesRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRouteName)
        .collection('subRoutes')
        .doc(subRouteName2)
        .collection('subRoutes')
        .doc(subRouteName3)
        .collection('subRoutes')
        .doc(subRouteName4)
        .collection('subRoutes');

    try {
      QuerySnapshot querySnapshot = await subPagesRef.get();

      List<String> documentIds =
          querySnapshot.docs.map((doc) => doc.id).toList();

      return documentIds;
    } catch (e) {
      print('Error fetching subPages documents: $e');
      return [];
    }
  }

  static Future<void> addSubRoute5({
    required String pageName,
    required String subRouteName,
    required String subRoute2,
    required String subRoute3,
    required String subRoute4,
    required String subRoute5Name,
    required String buttonText,
    required String url,
  }) async {
    CollectionReference pages = fireStoreRoutesCollection;

    try {
      CollectionReference instances = pages
          .doc(pageName)
          .collection('subRoutes')
          .doc(subRouteName)
          .collection("subRoutes")
          .doc(subRoute2)
          .collection("subRoutes")
          .doc(subRoute3)
          .collection("subRoutes")
          .doc(subRoute4)
          .collection("subRoutes");

      QuerySnapshot snapshot = await instances.get();
      int maxPosition = 0;

      for (var doc in snapshot.docs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];
          if (position > maxPosition) {
            maxPosition = position;
          }
        }
      }

      int newPosition = maxPosition + 1;

      await instances.doc(subRoute5Name).set(
        {
          'buttonText': buttonText,
          'url': url,
          'timeStamp': Timestamp.now(),
          'position': newPosition,
        },
        SetOptions(merge: true),
      );

      print('SubRoute added successfully with position $newPosition');
    } catch (e) {
      print('Failed to add page or instance: $e');
    }
  }

  static Future<bool> checkForRestoreSubRoute5({
    required String routeName,
    required String subRouteId1,
    required String subRouteId2,
    required String subRouteId3,
    required String subRouteId4,
    required String subRouteId5,
  }) async {
    try {
      DocumentReference subPageDoc = fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRouteId1)
          .collection('subRoutes')
          .doc(subRouteId2)
          .collection('subRoutes')
          .doc(subRouteId3)
          .collection('subRoutes')
          .doc(subRouteId4)
          .collection('subRoutes')
          .doc(subRouteId5);
      DocumentSnapshot snapshot = await subPageDoc.get();

      if (snapshot.exists) {
        Map<String, dynamic>? data = snapshot.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];

          if (position == -1 || position == 99) {
            return true;
          }
        }
      } else {}

      return false;
    } catch (e) {
      print('Failed to check position : $e');
      return false;
    }
  }

  static Future<void> restoreSubRoute5Position({
    required String routeName,
    required String subRoute1,
    required String subRoute2,
    required String subRoute3,
    required String subRoute4,
    required String subRoute5,
    required int newPosition,
  }) async {
    DocumentReference subRouteRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRoute1)
        .collection('subRoutes')
        .doc(subRoute2)
        .collection('subRoutes')
        .doc(subRoute3)
        .collection('subRoutes')
        .doc(subRoute4)
        .collection('subRoutes')
        .doc(subRoute5);

    try {
      QuerySnapshot subRoutesSnapshot = await fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRoute1)
          .collection('subRoutes')
          .doc(subRoute2)
          .collection('subRoutes')
          .doc(subRoute3)
          .collection('subRoutes')
          .doc(subRoute4)
          .collection('subRoutes')
          .where('position', isNotEqualTo: -1)
          .get();

      List<QueryDocumentSnapshot> subRouteDocs = subRoutesSnapshot.docs;
      subRouteDocs = subRouteDocs.where((doc) {
        return (doc['position'] as int) != 99;
      }).toList();
      subRouteDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      for (QueryDocumentSnapshot doc in subRouteDocs) {
        int currentPosition = doc['position'] as int;
        if (currentPosition >= newPosition && doc.id != subRoute5) {
          await fireStoreRoutesCollection
              .doc(routeName)
              .collection('subRoutes')
              .doc(subRoute1)
              .collection('subRoutes')
              .doc(subRoute2)
              .collection('subRoutes')
              .doc(subRoute3)
              .collection('subRoutes')
              .doc(subRoute4)
              .collection('subRoutes')
              .doc(doc.id)
              .update({
            'position': currentPosition + 1,
          });
        }
      }

      await subRouteRef.update({
        'position': newPosition,
      });
      print('Position field updated for document  in subRoutes!');

      int nextPosition = 1;
      for (QueryDocumentSnapshot doc in subRouteDocs) {
        if (doc.id != subRoute5 && doc['position'] >= 1) {
          await fireStoreRoutesCollection
              .doc(routeName)
              .collection('subRoutes')
              .doc(subRoute1)
              .collection('subRoutes')
              .doc(subRoute2)
              .collection('subRoutes')
              .doc(subRoute3)
              .collection('subRoutes')
              .doc(subRoute4)
              .collection('subRoutes')
              .doc(doc.id)
              .update({
            'position': nextPosition,
          });
          nextPosition++;
        }
      }

      print('All subRoutes re-sequenced successfully!');
    } catch (e) {
      print('Error updating subRoutes document: $e');
    }
  }

  static Future<void> deleteSpecificSubRoute5({
    required String routeName,
    required String subRoute1,
    required String subRoute2,
    required String subRoute3,
    required String subRoute4,
    required String subRoute5,
  }) async {
    DocumentReference subRouteRef = fireStoreRoutesCollection
        .doc(routeName)
        .collection('subRoutes')
        .doc(subRoute1)
        .collection('subRoutes')
        .doc(subRoute2)
        .collection('subRoutes')
        .doc(subRoute3)
        .collection('subRoutes')
        .doc(subRoute4)
        .collection('subRoutes')
        .doc(subRoute5);

    try {
      await subRouteRef.update({
        'position': -1,
      });

      print('Position field updated to -1 for document in subRoutes!');

      QuerySnapshot subRoutesSnapshot = await fireStoreRoutesCollection
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRoute1)
          .collection('subRoutes')
          .doc(subRoute2)
          .collection('subRoutes')
          .doc(subRoute3)
          .collection('subRoutes')
          .doc(subRoute4)
          .collection('subRoutes')
          .where('position', isNotEqualTo: -1)
          .get();

      List<QueryDocumentSnapshot> subRouteDocs = subRoutesSnapshot.docs;
      subRouteDocs = subRouteDocs.where((doc) {
        return (doc['position'] as int) != 99;
      }).toList();
      subRouteDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      int newPosition = 1;
      for (QueryDocumentSnapshot subRouteDoc in subRouteDocs) {
        await fireStoreRoutesCollection
            .doc(routeName)
            .collection('subRoutes')
            .doc(subRoute2)
            .collection('subRoutes')
            .doc(subRoute3)
            .collection('subRoutes')
            .doc(subRoute4)
            .collection('subRoutes')
            .doc(subRouteDoc.id)
            .update({
          'position': newPosition,
        });
        newPosition++;
      }

      print('All subRoutes re-sequenced successfully!');
    } catch (e) {
      print('Error updating subRoutes document: $e');
    }
  }

  static Future<List<String>> getSubRouteSubPage5({
    required String selectedRoute,
    required String selectedSubRoute,
    required String selectedSubRoute2,
    required String selectedSubRoute3,
    required String selectedSubRoute4,
    required String selectedSubRoute5,
  }) async {
    try {
      CollectionReference instancesRef = fireStoreRoutesCollection
          .doc(selectedRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute2)
          .collection('subRoutes')
          .doc(selectedSubRoute3)
          .collection('subRoutes')
          .doc(selectedSubRoute4)
          .collection('subRoutes')
          .doc(selectedSubRoute5)
          .collection('subPages');

      QuerySnapshot querySnapshot = await instancesRef.get();

      List<String> documentIds =
          querySnapshot.docs.map((doc) => doc.id).toList();
      return documentIds;
    } catch (e) {
      print('Error getting document IDs: $e');
      return [];
    }
  }

  static Future<String> getSubPage5Id({
    required String selectedRoute,
    required String selectedSubRoute,
    required String selectedSubRoute2,
    required String selectedSubRoute3,
    required String selectedSubRoute4,
    required String selectedSubRoute5,
    required String subPageId,
  }) async {
    try {
      DocumentReference subPageRef = fireStoreRoutesCollection
          .doc(selectedRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute2)
          .collection('subRoutes')
          .doc(selectedSubRoute3)
          .collection('subRoutes')
          .doc(selectedSubRoute4)
          .collection('subRoutes')
          .doc(selectedSubRoute5)
          .collection('subPages')
          .doc(subPageId);

      DocumentSnapshot subPageSnapshot = await subPageRef.get();

      if (subPageSnapshot.exists) {
        return subPageSnapshot['pageID'].toString();
      } else {
        print('SubPage does not exist in the specified subRoute');
        return "";
      }
    } catch (e) {
      print('Error fetching pageId: $e');
      return "";
    }
  }

  static Future<void> addSubRouteSubPage5({
    required String pageName,
    required String subPageName,
    required String selectedSubRoute,
    required String selectedSubRoute2,
    required String selectedSubRoute3,
    required String selectedSubRoute4,
    required String selectedSubRoute5,
    required String pageId,
  }) async {
    try {
      CollectionReference instances = fireStoreRoutesCollection
          .doc(pageName)
          .collection('subRoutes')
          .doc(selectedSubRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute2)
          .collection('subRoutes')
          .doc(selectedSubRoute3)
          .collection('subRoutes')
          .doc(selectedSubRoute4)
          .collection('subRoutes')
          .doc(selectedSubRoute5)
          .collection('subPages');
      QuerySnapshot snapshot = await instances.get();
      int maxPosition = 0;

      for (var doc in snapshot.docs) {
        Map<String, dynamic>? data = doc.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];
          if (position > maxPosition) {
            maxPosition = position;
          }
        }
      }

      int newPosition = maxPosition + 1;

      await instances.doc(subPageName).set(
        {
          'pageID': pageId,
          'position': newPosition,
        },
      );

      print('SubPage added successfully with position $newPosition');
    } catch (e) {
      print('Failed to add page or instance: $e');
    }
  }

  static Future<bool> checkForRestoreSubRouteSubPage5({
    required String pageName,
    required String instanceName,
    required String selectedSubRoute,
    required String selectedSubRoute2,
    required String selectedSubRoute3,
    required String selectedSubRoute4,
    required String selectedSubRoute5,
  }) async {
    try {
      DocumentReference subPageDoc = fireStoreRoutesCollection
          .doc(pageName)
          .collection('subRoutes')
          .doc(selectedSubRoute)
          .collection('subRoutes')
          .doc(selectedSubRoute2)
          .collection('subRoutes')
          .doc(selectedSubRoute3)
          .collection('subRoutes')
          .doc(selectedSubRoute4)
          .collection('subRoutes')
          .doc(selectedSubRoute5)
          .collection('subPages')
          .doc(instanceName);
      DocumentSnapshot snapshot = await subPageDoc.get();

      if (snapshot.exists) {
        Map<String, dynamic>? data = snapshot.data() as Map<String, dynamic>?;

        if (data != null && data.containsKey('position')) {
          int position = data['position'];

          if (position == -1 || position == 99) {
            return true;
          }
        }
      } else {}

      return false;
    } catch (e) {
      print('Failed to check position : $e');
      return false;
    }
  }

  static Future<void> restoreSubRouteSubPage5Position({
    required String pageName,
    required String instanceName,
    required String selectedSubRoute,
    required String selectedSubRoute2,
    required String selectedSubRoute3,
    required String selectedSubRoute4,
    required String selectedSubRoute5,
    required int newPosition,
  }) async {
    CollectionReference subPagesCollection = fireStoreRoutesCollection
        .doc(pageName)
        .collection('subRoutes')
        .doc(selectedSubRoute)
        .collection('subRoutes')
        .doc(selectedSubRoute2)
        .collection('subRoutes')
        .doc(selectedSubRoute3)
        .collection('subRoutes')
        .doc(selectedSubRoute4)
        .collection('subRoutes')
        .doc(selectedSubRoute5)
        .collection('subPages');

    try {
      DocumentReference instanceDocRef = subPagesCollection.doc(instanceName);

      QuerySnapshot subPagesSnapshot =
          await subPagesCollection.where('position', isNotEqualTo: -1).get();
      List<QueryDocumentSnapshot> subPageDocs = subPagesSnapshot.docs;
      subPageDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      for (QueryDocumentSnapshot doc in subPageDocs) {
        int currentPosition = doc['position'] as int;
        if (currentPosition >= newPosition && doc.id != instanceName) {
          await subPagesCollection.doc(doc.id).update({
            'position': currentPosition + 1,
          });
        }
      }

      await instanceDocRef.update({
        'position': newPosition,
      });
      print('Position field updated for instance $instanceName!');

      int nextPosition = 1;
      for (QueryDocumentSnapshot doc in subPageDocs) {
        if (doc.id != instanceName && doc['position'] >= 1) {
          await subPagesCollection.doc(doc.id).update({
            'position': nextPosition,
          });
          nextPosition++;
        }
      }

      print('All subPages re-sequenced successfully!');
    } catch (e) {
      print('Error updating subPages document: $e');
    }
  }

  static Future<void> deleteSubRouteSubPage5({
    required String pageName,
    required String instanceName,
    required String selectedSubRoute,
    required String selectedSubRoute2,
    required String selectedSubRoute3,
    required String selectedSubRoute4,
    required String selectedSubRoute5,
  }) async {
    CollectionReference subPagesCollection = fireStoreRoutesCollection
        .doc(pageName)
        .collection('subRoutes')
        .doc(selectedSubRoute)
        .collection('subRoutes')
        .doc(selectedSubRoute2)
        .collection('subRoutes')
        .doc(selectedSubRoute3)
        .collection('subRoutes')
        .doc(selectedSubRoute4)
        .collection('subRoutes')
        .doc(selectedSubRoute5)
        .collection('subPages');

    try {
      DocumentReference instanceDocRef = subPagesCollection.doc(instanceName);

      await instanceDocRef.update({
        'position': -1,
      });

      print('Position field updated to -1 for instance $instanceName!');

      QuerySnapshot subPagesSnapshot =
          await subPagesCollection.where('position', isNotEqualTo: -1).get();

      List<QueryDocumentSnapshot> subPageDocs = subPagesSnapshot.docs;
      subPageDocs.sort(
          (a, b) => (a['position'] as int).compareTo(b['position'] as int));

      int newPosition = 1;
      for (QueryDocumentSnapshot subPageDoc in subPageDocs) {
        await subPagesCollection.doc(subPageDoc.id).update({
          'position': newPosition,
        });
        newPosition++;
      }

      print('All subPages re-sequenced successfully!');
    } catch (e) {
      print('Error updating instance or its subPages: $e');
    }
  }

  static Future<String> fetchHomePageID() async {
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('routesSupply')
          .doc("supplyHome")
          .collection('subPages')
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        return querySnapshot.docs.first.get('pageID') as String;
      } else {
        return "";
      }
    } catch (e) {
      print('Error fetching pageID: $e');
      return "";
    }
  }

  static Future<void> copySubCollections({
    required String mainCollection,
    required String sourceDocId,
    required String targetDocId,
    required List<String> subCollectionNames,
  }) async {
    final firestore = FirebaseFirestore.instance;

    final additionalSubCollections = ['subPages', 'subRoutes'];

    final allSubCollections = [
      ...subCollectionNames,
      ...additionalSubCollections
    ];

    Future<void> deleteSubcollections(
        String targetDocPath, List<String> collectionsToProcess) async {
      for (final subCollectionName in collectionsToProcess) {
        final targetCollection =
            firestore.doc(targetDocPath).collection(subCollectionName);
        final querySnapshot = await targetCollection.get();

        final batch = firestore.batch();
        for (final doc in querySnapshot.docs) {
          batch.delete(doc.reference);
        }
        await batch.commit();
      }
    }

    Future<void> copyRecursive(String sourcePath, String targetPath,
        List<String> collectionsToProcess) async {
      final sourceDoc = firestore.doc(sourcePath);
      final sourceSnapshot = await sourceDoc.get();

      if (!sourceSnapshot.exists) {
        throw Exception("Source document does not exist at $sourcePath");
      }

      if (sourcePath != '$mainCollection/$sourceDocId') {
        final sourceData = sourceSnapshot.data();
        if (sourceData != null) {
          await firestore.doc(targetPath).set(sourceData);
        }
      }

      for (final subCollectionName in collectionsToProcess) {
        final sourceCollection =
            firestore.collection('$sourcePath/$subCollectionName');
        final querySnapshot = await sourceCollection.get();

        for (final doc in querySnapshot.docs) {
          final subDocSourcePath = '$sourcePath/$subCollectionName/${doc.id}';
          final subDocTargetPath = '$targetPath/$subCollectionName/${doc.id}';

          await copyRecursive(
              subDocSourcePath, subDocTargetPath, collectionsToProcess);
        }
      }
    }

    final sourceDocPath = '$mainCollection/$sourceDocId';
    final targetDocPath = '$mainCollection/$targetDocId';

    await deleteSubcollections(targetDocPath, allSubCollections);
    await copyRecursive(sourceDocPath, targetDocPath, subCollectionNames);
  }

  static Future<void> deleteSubRoutesAndPages() async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    DocumentReference appHomeDocRef =
        firestore.collection('routesSupply').doc('supplyHome');

    Future<void> deleteSubcollectionDocuments(
        CollectionReference collectionRef) async {
      QuerySnapshot snapshot = await collectionRef.get();
      for (var doc in snapshot.docs) {
        CollectionReference subPagesRef = doc.reference.collection('subPages');
        await deleteSubcollectionDocuments(subPagesRef);

        CollectionReference subRoutesRef =
            doc.reference.collection('subRoutes');
        await deleteSubcollectionDocuments(subRoutesRef);

        await doc.reference.delete();
      }
    }

    CollectionReference subRoutesRef = appHomeDocRef.collection('subRoutes');
    await deleteSubcollectionDocuments(subRoutesRef);

    CollectionReference subPagesRef = appHomeDocRef.collection('subPages');
    await deleteSubcollectionDocuments(subPagesRef);
  }
}
