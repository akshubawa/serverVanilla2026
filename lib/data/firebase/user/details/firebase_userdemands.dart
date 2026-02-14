import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseUserDemands {
  static final fireStoreUserDemandsCollection =
      FirebaseFirestore.instance.collection("userDemands");

  static Stream<List<Map<String, dynamic>>> getAllUserDemandsStream() {
    return fireStoreUserDemandsCollection.snapshots().map(
      (querySnapshot) {
        return querySnapshot.docs.map((doc) => doc.data()).toList();
      },
    );
  }

  // static Future<void> fetchUserDemands() async {
  //   try {
  //     CollectionReference userDemandsRef =
  //         FirebaseFirestore.instance.collection('userDemands');

  //     QuerySnapshot userDemandsSnapshot = await userDemandsRef.get();

  //     for (var userDemandDoc in userDemandsSnapshot.docs) {
  //       var userDemandData = userDemandDoc.data() as Map<String, dynamic>?;

  //       if (userDemandData != null &&
  //           userDemandData.containsKey('userDataId') &&
  //           userDemandData.containsKey('userName')) {
  //         String userDataId = userDemandData['userDataId'];
  //         String userName = userDemandData['userName'];

  //         print('UserDataId: $userDataId, UserName: $userName');
  //         CollectionReference usersRef =
  //             userDemandsRef.doc(userDemandDoc.id).collection('users');
  //         QuerySnapshot usersSnapshot = await usersRef.get();

  //         for (var userDoc in usersSnapshot.docs) {
  //           var userData = userDoc.data() as Map<String, dynamic>?;

  //           if (userData != null &&
  //               userData.containsKey('userDataId') &&
  //               userData.containsKey('userName')) {
  //             String userSubDataId = userData['userDataId'];
  //             String userSubName = userData['userName'];

  //             print(
  //                 '  SubUserDataId: $userSubDataId, SubUserName: $userSubName');

  //             CollectionReference demandsRef =
  //                 usersRef.doc(userDoc.id).collection('demands');
  //             QuerySnapshot demandsSnapshot = await demandsRef.get();

  //             for (var demandDoc in demandsSnapshot.docs) {
  //               // Ensure the demand document data is not null
  //               var demandData = demandDoc.data() as Map<String, dynamic>?;

  //               if (demandData != null) {
  //                 String sla = demandData.containsKey('sla')
  //                     ? demandData['sla']
  //                     : 'No SLA';
  //                 Timestamp? timeStamp = demandData.containsKey('timeStamp')
  //                     ? demandData['timeStamp']
  //                     : null;

  //                 print(
  //                     '    SLA: $sla, Timestamp: ${timeStamp?.toDate() ?? 'No Timestamp'}');

  //                 // 5. Reference to 'items' sub-collection within each 'demands' document
  //                 CollectionReference itemsRef =
  //                     demandsRef.doc(demandDoc.id).collection('items');
  //                 QuerySnapshot itemsSnapshot = await itemsRef.get();

  //                 for (var itemDoc in itemsSnapshot.docs) {
  //                   // Ensure the item document data is not null
  //                   var itemData = itemDoc.data() as Map<String, dynamic>?;

  //                   if (itemData != null && itemData.containsKey('demand')) {
  //                     String demand = itemData['demand'];
  //                     print('      Demand: $demand');
  //                   } else {
  //                     print('      No Demand field found');
  //                   }
  //                 }
  //               }
  //             }
  //           } else {
  //             print('  Skipping user document without userDataId or userName');
  //           }
  //         }
  //       } else {
  //         print('Skipping userDemand document without userDataId or userName');
  //       }
  //     }
  //   } catch (e) {
  //     print('Error fetching userDemands: $e');
  //   }
  // }
  static Future<List<Map<String, dynamic>>> fetchUserDemands() async {
    List<Map<String, dynamic>> userDemandsList = [];

    try {
      // 1. Reference to 'userDemands' collection
      CollectionReference userDemandsRef =
          FirebaseFirestore.instance.collection('userDemands');

      // 2. Get all documents in 'userDemands'
      QuerySnapshot userDemandsSnapshot = await userDemandsRef.get();

      for (var userDemandDoc in userDemandsSnapshot.docs) {
        // Ensure the document data is not null
        var userDemandData = userDemandDoc.data() as Map<String, dynamic>?;

        if (userDemandData != null &&
            userDemandData.containsKey('userDataId') &&
            userDemandData.containsKey('userName')) {
          // Prepare user demand data
          Map<String, dynamic> userDemand = {
            'userDataId': userDemandData['userDataId'],
            'userName': userDemandData['userName'],
            'users': [] // To store the nested user data
          };

          // 3. Reference to 'users' sub-collection within each 'userDemands' document
          CollectionReference usersRef =
              userDemandsRef.doc(userDemandDoc.id).collection('users');
          QuerySnapshot usersSnapshot = await usersRef.get();

          for (var userDoc in usersSnapshot.docs) {
            // Ensure the user document data is not null
            var userData = userDoc.data() as Map<String, dynamic>?;

            if (userData != null &&
                userData.containsKey('userDataId') &&
                userData.containsKey('userName')) {
              // Prepare user data
              Map<String, dynamic> user = {
                'userDataId': userData['userDataId'],
                'userName': userData['userName'],
                'demands': [] // To store the nested demands data
              };

              // 4. Reference to 'demands' sub-collection within each 'users' document
              CollectionReference demandsRef =
                  usersRef.doc(userDoc.id).collection('demands');
              QuerySnapshot demandsSnapshot =
                  await demandsRef.orderBy('timeStamp', descending: true).get();

              for (var demandDoc in demandsSnapshot.docs) {
                // Ensure the demand document data is not null
                var demandData = demandDoc.data() as Map<String, dynamic>?;

                if (demandData != null) {
                  // Prepare demand data
                  Map<String, dynamic> demand = {
                    'sla': demandData.containsKey('sla')
                        ? demandData['sla']
                        : 'No SLA',
                    'timeStamp': demandData.containsKey('timeStamp')
                        ? demandData['timeStamp']?.toDate()
                        : 'No Timestamp',
                    'items': [] // To store the nested items data
                  };

                  // 5. Reference to 'items' sub-collection within each 'demands' document
                  CollectionReference itemsRef =
                      demandsRef.doc(demandDoc.id).collection('items');
                  QuerySnapshot itemsSnapshot = await itemsRef.get();

                  for (var itemDoc in itemsSnapshot.docs) {
                    // Ensure the item document data is not null
                    var itemData = itemDoc.data() as Map<String, dynamic>?;

                    if (itemData != null && itemData.containsKey('demand')) {
                      // Add item data to the demand's items list
                      demand['items'].add({
                        'demand': itemData['demand'],
                      });
                    }
                  }

                  // Add demand data to the user's demands list
                  user['demands'].add(demand);
                  // user['demands'].sort((a, b) => (b['timeStamp'] as DateTime)
                  //     .compareTo(a['timeStamp'] as DateTime));
                }
              }

              // Add user data to the userDemand's users list
              userDemand['users'].add(user);
            }
          }

          userDemandsList.add(userDemand);
        }
      }
    } catch (e) {
      print('Error fetching userDemands: $e');
    }

    return userDemandsList;
  }

  static Future<List<Map<String, dynamic>>> fetchMyUserDemands(
      List<String> userDataIds) async {
    List<Map<String, dynamic>> userDemandsList = [];

    try {
      if (userDataIds.isEmpty) {
        return []; 
      }

      FirebaseFirestore firestore = FirebaseFirestore.instance;
      CollectionReference userDemandsRef = firestore.collection('userDemands');

      
      List<List<String>> batches = [];
      for (int i = 0; i < userDataIds.length; i += 10) {
        batches.add(userDataIds.sublist(
            i, i + 10 > userDataIds.length ? userDataIds.length : i + 10));
      }

      List<Future<QuerySnapshot>> batchFutures = batches.map((batch) {
        return userDemandsRef.where("userDataId", whereIn: batch).get();
      }).toList();

      List<QuerySnapshot> querySnapshots = await Future.wait(batchFutures);

      for (var userDemandsSnapshot in querySnapshots) {
        for (var userDemandDoc in userDemandsSnapshot.docs) {
          var userDemandData = userDemandDoc.data() as Map<String, dynamic>?;

          if (userDemandData != null &&
              userDemandData.containsKey('userDataId') &&
              userDemandData.containsKey('userName')) {
            Map<String, dynamic> userDemand = {
              'userDataId': userDemandData['userDataId'],
              'userName': userDemandData['userName'],
              'users': []
            };

            // 🔹 Fetch Users Sub-collection
            CollectionReference usersRef =
                userDemandsRef.doc(userDemandDoc.id).collection('users');
            QuerySnapshot usersSnapshot = await usersRef.get();

            for (var userDoc in usersSnapshot.docs) {
              var userData = userDoc.data() as Map<String, dynamic>?;

              if (userData != null &&
                  userData.containsKey('userDataId') &&
                  userData.containsKey('userName')) {
                Map<String, dynamic> user = {
                  'userDataId': userData['userDataId'],
                  'userName': userData['userName'],
                  'demands': []
                };

                // 🔹 Fetch Demands Sub-collection (Ordered by time)
                CollectionReference demandsRef =
                    usersRef.doc(userDoc.id).collection('demands');
                QuerySnapshot demandsSnapshot = await demandsRef
                    .orderBy('timeStamp', descending: true)
                    .get();

                for (var demandDoc in demandsSnapshot.docs) {
                  var demandData = demandDoc.data() as Map<String, dynamic>?;

                  if (demandData != null) {
                    Map<String, dynamic> demand = {
                      'sla': demandData['sla'] ?? 'No SLA',
                      'timeStamp':
                          demandData['timeStamp']?.toDate() ?? 'No Timestamp',
                      'items': []
                    };

                    // 🔹 Fetch Items Sub-collection
                    CollectionReference itemsRef =
                        demandsRef.doc(demandDoc.id).collection('items');
                    QuerySnapshot itemsSnapshot = await itemsRef.get();

                    for (var itemDoc in itemsSnapshot.docs) {
                      var itemData = itemDoc.data() as Map<String, dynamic>?;

                      if (itemData != null && itemData.containsKey('demand')) {
                        demand['items'].add({'demand': itemData['demand']});
                      }
                    }

                    user['demands'].add(demand);
                  }
                }

                userDemand['users'].add(user);
              }
            }

            userDemandsList.add(userDemand);
          }
        }
      }
    } catch (e) {
      print('❌ Error fetching userDemands: $e');
    }

    return userDemandsList;
  }
}
