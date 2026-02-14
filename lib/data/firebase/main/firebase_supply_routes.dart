import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseSupplyRoutes {
  static final fireStoreSitePageAgentsCollection =
      FirebaseFirestore.instance.collection("routesSupply");

  static Future<List<String>> fetchRoutesUsersIds(String routeId) async {
    try {
      CollectionReference usersCollection = FirebaseFirestore.instance
          .collection('routesSupply')
          .doc(routeId)
          .collection('users');

      QuerySnapshot querySnapshot =
          await usersCollection.orderBy('position').get();

      List<String> documentIds =
          querySnapshot.docs.map((doc) => doc.id).toList();

      return documentIds;
    } catch (e) {
      print('Error fetching user document IDs: $e');
      return [];
    }
  }

  static Future<List<Map<String, dynamic>>> getMenuSubPages(
      {required String page}) async {
    List<Map<String, dynamic>> subPagesList = [];

    try {
      CollectionReference subPagesRef = FirebaseFirestore.instance
          .collection('routesSupply')
          .doc(page)
          .collection('subPages');

      QuerySnapshot querySnapshot = await subPagesRef.get();

      for (var doc in querySnapshot.docs) {
        String pageName = doc.id;
        String pageID = doc['pageID'];
        int position = doc['position'];

        if (position != -1) {
          subPagesList.add(
              {'pageName': pageName, 'pageID': pageID, 'position': position});
        }
        subPagesList.sort((a, b) => a['position'].compareTo(b['position']));
      }
    } catch (e) {
      print('Error getting sub-pages: $e');
    }

    return subPagesList;
  }

  static Future<Map<String, String>> fetchSpecificSubPage(
      String mainDocId, String subPageId) async {
    try {
      DocumentReference subPageRef = FirebaseFirestore.instance
          .collection('routesSupply')
          .doc(mainDocId)
          .collection('subPages')
          .doc(subPageId);

      DocumentSnapshot docSnapshot = await subPageRef.get();

      if (docSnapshot.exists) {
        return {
          'pageName': docSnapshot.id,
          'pageId': docSnapshot['pageID'],
        };
      } else {
        print('Document does not exist');
        return {};
      }
    } catch (e) {
      print("Error fetching subPage: $e");
      return {};
    }
  }

  static Future<List<Map<String, dynamic>>> getRouteMenuSubRoutes(
      {required String page, required String subRoute}) async {
    List<Map<String, dynamic>> subPagesList = [];

    try {
      CollectionReference subPagesRef = FirebaseFirestore.instance
          .collection('routesSupply')
          .doc(page)
          .collection('subRoutes')
          .doc(subRoute)
          .collection('subPages');

      QuerySnapshot querySnapshot = await subPagesRef.get();

      for (var doc in querySnapshot.docs) {
        String pageName = doc.id;
        String pageID = doc['pageID'];
        int position = doc['position'];
        if (position != -1) {
          subPagesList.add(
              {'pageName': pageName, 'pageID': pageID, 'position': position});
        }
      }
    } catch (e) {
      print('Error getting sub-pages: $e');
    }

    return subPagesList;
  }

  static Future<List<Map<String, dynamic>>> getSubSubRouteMenuSubRoutes(
      {required String page,
      required String subRoute,
      required String subSubRoute}) async {
    List<Map<String, dynamic>> subPagesList = [];

    try {
      CollectionReference subPagesRef = FirebaseFirestore.instance
          .collection('routesSupply')
          .doc(page)
          .collection('subRoutes')
          .doc(subRoute)
          .collection('subRoutes')
          .doc(subSubRoute)
          .collection('subPages');

      QuerySnapshot querySnapshot = await subPagesRef.get();

      for (var doc in querySnapshot.docs) {
        String pageName = doc.id;
        String pageID = doc['pageID'];
        int position = doc['position'];
        if (position != -1) {
          subPagesList.add(
              {'pageName': pageName, 'pageID': pageID, 'position': position});
        }
      }
    } catch (e) {
      print('Error getting sub-pages: $e');
    }

    return subPagesList;
  }

  static Future<List<Map<String, dynamic>>> getSubRoute3MenuSubRoutes(
      {required String page,
      required String subRoute,
      required String subSubRoute,
      required String subRoute3}) async {
    List<Map<String, dynamic>> subPagesList = [];

    try {
      CollectionReference subPagesRef = FirebaseFirestore.instance
          .collection('routesSupply')
          .doc(page)
          .collection('subRoutes')
          .doc(subRoute)
          .collection('subRoutes')
          .doc(subSubRoute)
          .collection('subRoutes')
          .doc(subRoute3)
          .collection('subPages');

      QuerySnapshot querySnapshot = await subPagesRef.get();

      for (var doc in querySnapshot.docs) {
        String pageName = doc.id;
        String pageID = doc['pageID'];
        int position = doc['position'];
        if (position != -1) {
          subPagesList.add(
              {'pageName': pageName, 'pageID': pageID, 'position': position});
        }
      }
    } catch (e) {
      print('Error getting sub-pages: $e');
    }

    return subPagesList;
  }

  static Future<List<Map<String, dynamic>>> getSubRoute4MenuSubRoutes({
    required String page,
    required String subRoute,
    required String subSubRoute,
    required String subRoute3,
    required String subRoute4,
  }) async {
    List<Map<String, dynamic>> subPagesList = [];

    try {
      CollectionReference subPagesRef = FirebaseFirestore.instance
          .collection('routesSupply')
          .doc(page)
          .collection('subRoutes')
          .doc(subRoute)
          .collection('subRoutes')
          .doc(subSubRoute)
          .collection('subRoutes')
          .doc(subRoute3)
          .collection('subRoutes')
          .doc(subRoute4)
          .collection('subPages');

      QuerySnapshot querySnapshot = await subPagesRef.get();

      for (var doc in querySnapshot.docs) {
        String pageName = doc.id;
        String pageID = doc['pageID'];
        int position = doc['position'];
        if (position != -1) {
          subPagesList.add(
              {'pageName': pageName, 'pageID': pageID, 'position': position});
        }
      }
    } catch (e) {
      print('Error getting sub-pages: $e');
    }

    return subPagesList;
  }

  static Future<List<Map<String, dynamic>>> getRouteForDrawer({
    required String routeName,
  }) async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    List<Map<String, dynamic>> routesList = [];
    try {
      DocumentSnapshot<Map<String, dynamic>> documentSnapshot =
          await firestore.collection('routesSupply').doc(routeName).get();

      if (documentSnapshot.exists) {
        CollectionReference<Map<String, dynamic>> subRoutes = firestore
            .collection('routesSupply')
            .doc(routeName)
            .collection('subRoutes');

        QuerySnapshot<Map<String, dynamic>> subRouteSnapshot =
            await subRoutes.get();

        if (subRouteSnapshot.docs.isNotEmpty) {
          for (var subDoc in subRouteSnapshot.docs) {
            var data = subDoc.data();

            routesList.add({
              'buttonText': data['buttonText'] ?? 'Null',
              'url': data['url'] ?? '/issue',
              'position': data['position'] ?? 0
            });
          }

          return routesList;
        }
      }

      return routesList;
    } catch (e) {
      print("Error fetching data 1: $e");
      return routesList;
    }
  }

  static Future<List<Map<String, dynamic>>> getSubSubRouteForDrawer({
    required String routeName,
    required String subRoute,
  }) async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    print("Fetched level 2 routesSupply");
    List<Map<String, dynamic>> routesList = [];
    try {
      DocumentSnapshot<Map<String, dynamic>> documentSnapshot =
          await firestore.collection('routesSupply').doc(routeName).get();
      DocumentSnapshot<Map<String, dynamic>> subsubRouteDoc =
          await firestore.collection('routesSupply').doc(routeName).get();

      print("This is sub subRute Drawe");

      if (subsubRouteDoc.exists) {
        var data = subsubRouteDoc.data();

        if (data != null && data['url'] != "/") {
          routesList.add({
            'buttonText': data['buttonText'] ?? 'Null',
            'url': data['url'] ?? '/issue',
            'position': 0
          });
          print("This is sub route $routesList");
        }
      }

      if (documentSnapshot.exists) {
        CollectionReference<Map<String, dynamic>> subRoutes = firestore
            .collection('routesSupply')
            .doc(routeName)
            .collection('subRoutes')
            .doc(subRoute)
            .collection('subRoutes');

        QuerySnapshot<Map<String, dynamic>> subRouteSnapshot =
            await subRoutes.get();

        if (subRouteSnapshot.docs.isNotEmpty) {
          for (var subDoc in subRouteSnapshot.docs) {
            var data = subDoc.data();

            routesList.add({
              'buttonText': data['buttonText'] ?? 'Null',
              'url': data['url'] ?? '/issue',
              'position': data['position'] ?? 0
            });
          }


          return routesList;
        }
      }

      return routesList;
    } catch (e) {
      print("Error fetching data 2: $e");
      return routesList;
    }
  }

  static Future<List<Map<String, dynamic>>> getSubRoute3ForDrawer(
      {required String routeName,
      required String subRoute,
      required String subsubRoute}) async {
    print("Fetched level 3 routesSupply");
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    List<Map<String, dynamic>> routesList = [];
    try {
      DocumentSnapshot<Map<String, dynamic>> documentSnapshot =
          await firestore.collection('routesSupply').doc(routeName).get();

      if (documentSnapshot.exists) {
        var data = documentSnapshot.data();
        if (data != null) {
          routesList.add({
            'buttonText': data['buttonText'] ?? 'Null',
            'url': data['url'] ?? '/issue',
            'position': 0
          });
        }
      }

      DocumentSnapshot<Map<String, dynamic>> subsubRouteDoc = await firestore
          .collection('routesSupply')
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRoute)
          .get();

      if (subsubRouteDoc.exists) {
        var data = subsubRouteDoc.data();

        if (data != null) {
          routesList.add({
            'buttonText': data['buttonText'] ?? 'Null',
            'url': data['url'] ?? '/issue',
            'position': 0
          });
        }
      }

      if (documentSnapshot.exists) {
        CollectionReference<Map<String, dynamic>> subRoutes = firestore
            .collection('routesSupply')
            .doc(routeName)
            .collection('subRoutes')
            .doc(subRoute)
            .collection('subRoutes')
            .doc(subsubRoute)
            .collection('subRoutes');

        QuerySnapshot<Map<String, dynamic>> subRouteSnapshot =
            await subRoutes.get();

        if (subRouteSnapshot.docs.isNotEmpty) {
          for (var subDoc in subRouteSnapshot.docs) {
            var data = subDoc.data();

            routesList.add({
              'buttonText': data['buttonText'] ?? 'Null',
              'url': data['url'] ?? '/issue',
              'position': data['position'] ?? 0
            });
          }

          return routesList;
        }
      }

      return routesList;
    } catch (e) {
      print("Error fetching data 3: $e");
      return routesList;
    }
  }

  static Future<List<Map<String, dynamic>>> getSubRoute4ForDrawer({
    required String routeName,
    required String subRoute,
    required String subsubRoute,
    required String subRoute3,
  }) async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    print("Fetched level 4 routesSupply");
    List<Map<String, dynamic>> routesList = [];
    try {
      DocumentSnapshot<Map<String, dynamic>> documentSnapshot =
          await firestore.collection('routesSupply').doc(routeName).get();

      DocumentSnapshot<Map<String, dynamic>> routeDoc =
          await firestore.collection('routesSupply').doc(routeName).get();

      if (routeDoc.exists) {
        var data = routeDoc.data();

        if (data != null) {
          routesList.add({
            'buttonText': data['buttonText'] ?? 'Null',
            'url': data['url'] ?? '/issue',
            'position': 0
          });
        }
      }
      DocumentSnapshot<Map<String, dynamic>> subsubRouteDoc = await firestore
          .collection('routesSupply')
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRoute)
          .get();

      if (subsubRouteDoc.exists) {
        var data = subsubRouteDoc.data();

        if (data != null) {
          routesList.add({
            'buttonText': data['buttonText'] ?? 'Null',
            'url': data['url'] ?? '/issue',
            'position': 0
          });
        }
      }

      DocumentSnapshot<Map<String, dynamic>> subsubRoute2Doc = await firestore
          .collection('routesSupply')
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRoute)
          .collection('subRoutes')
          .doc(subsubRoute)
          .get();

      if (subsubRoute2Doc.exists) {
        var data = subsubRoute2Doc.data();

        if (data != null) {
          routesList.add({
            'buttonText': data['buttonText'] ?? 'Null',
            'url': data['url'] ?? '/issue',
            'position': 0
          });
        }
      }

      if (documentSnapshot.exists) {
        CollectionReference<Map<String, dynamic>> subRoutes = firestore
            .collection('routesSupply')
            .doc(routeName)
            .collection('subRoutes')
            .doc(subRoute)
            .collection('subRoutes')
            .doc(subsubRoute)
            .collection('subRoutes')
            .doc(subRoute3)
            .collection('subRoutes');

        QuerySnapshot<Map<String, dynamic>> subRouteSnapshot =
            await subRoutes.get();

        if (subRouteSnapshot.docs.isNotEmpty) {
          for (var subDoc in subRouteSnapshot.docs) {
            var data = subDoc.data();

            routesList.add({
              'buttonText': data['buttonText'] ?? 'Null',
              'url': data['url'] ?? '/issue',
              'position': data['position'] ?? 0
            });
          }

          return routesList;
        }
      }

      return routesList;
    } catch (e) {
      print("Error fetching data 4: $e");
      return routesList;
    }
  }

  static Future<List<Map<String, dynamic>>> getSubRoute5ForDrawer({
    required String routeName,
    required String subRoute,
    required String subsubRoute,
    required String subRoute3,
    required String subRoute4,
  }) async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    List<Map<String, dynamic>> routesList = [];
    try {
      DocumentSnapshot<Map<String, dynamic>> documentSnapshot =
          await firestore.collection('routesSupply').doc(routeName).get();
      DocumentSnapshot<Map<String, dynamic>> subsubRouteDoc = await firestore
          .collection('routesSupply')
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRoute)
          .get();

      if (subsubRouteDoc.exists) {
        var data = subsubRouteDoc.data();

        if (data != null) {
          routesList.add({
            'buttonText': data['buttonText'] ?? 'Null',
            'url': data['url'] ?? '/issue',
            'position': 0
          });
        }
      }

      DocumentSnapshot<Map<String, dynamic>> subsubRoute2Doc = await firestore
          .collection('routesSupply')
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRoute)
          .collection('subRoutes')
          .doc(subsubRoute)
          .get();

      if (subsubRoute2Doc.exists) {
        var data = subsubRoute2Doc.data();

        if (data != null) {
          routesList.add({
            'buttonText': data['buttonText'] ?? 'Null',
            'url': data['url'] ?? '/issue',
            'position': 0
          });
        }
      }

      DocumentSnapshot<Map<String, dynamic>> subsubRoute3Doc = await firestore
          .collection('routesSupply')
          .doc(routeName)
          .collection('subRoutes')
          .doc(subRoute)
          .collection('subRoutes')
          .doc(subsubRoute)
          .collection('subRoutes')
          .doc(subRoute3)
          .get();

      if (subsubRoute3Doc.exists) {
        var data = subsubRoute3Doc.data();

        if (data != null) {
          routesList.add({
            'buttonText': data['buttonText'] ?? 'Null',
            'url': data['url'] ?? '/issue',
            'position': 0
          });
        }
      }

      // DocumentSnapshot<Map<String, dynamic>> subsubRoute4Doc = await firestore
      //     .collection('routesSupply')
      //     .doc(routeName)
      //     .collection('subRoutes')
      //     .doc(subRoute)
      //     .collection('subRoutes')
      //     .doc(subsubRoute)
      //     .collection('subRoutes')
      //     .doc(subRoute3)
      //     .collection('subRoutes')
      //     .doc(subRoute4)
      //     .get();

      // if (subsubRoute4Doc.exists) {
      //   var data = subsubRoute4Doc.data();

      //   if (data != null) {
      //     routesList.add({
      //       'buttonText': data['buttonText'] ?? 'Null',
      //       'url': data['url'] ?? '/issue',
      //       'position': 0
      //     });
      //   }
      // }

      if (documentSnapshot.exists) {
        CollectionReference<Map<String, dynamic>> subRoutes = firestore
            .collection('routesSupply')
            .doc(routeName)
            .collection('subRoutes')
            .doc(subRoute)
            .collection('subRoutes')
            .doc(subsubRoute)
            .collection('subRoutes')
            .doc(subRoute3)
            .collection('subRoutes')
            .doc(subRoute4)
            .collection('subRoutes');

        QuerySnapshot<Map<String, dynamic>> subRouteSnapshot =
            await subRoutes.get();

        if (subRouteSnapshot.docs.isNotEmpty) {
          for (var subDoc in subRouteSnapshot.docs) {
            var data = subDoc.data();

            routesList.add({
              'buttonText': data['buttonText'] ?? 'Null',
              'url': data['url'] ?? '/issue',
              'position': data['position'] ?? 0
            });
          }

          return routesList;
        }
      }

      return routesList;
    } catch (e) {
      print("Error fetching data 5: $e");
      return routesList;
    }
  }

  static Future<List<Map<String, dynamic>>> getAllRoutesForDrawer() async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    try {
      QuerySnapshot<Map<String, dynamic>> querySnapshot =
          await firestore.collection('routesSupply').get();

      List<Map<String, String>> routesList = [];

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic>? data = doc.data();

        final url = data['url'];
        final buttonText = data['buttonText'] ?? 'Null';
        final position = data['position'].toString();

        if (url != '/supply' &&
            !data.containsKey('supplyHome') &&
            !data.containsKey('supplyHomeInternet') &&
            !data.containsKey('supplyHomeSutras') &&
            !data.containsKey('supplyHomeVanilla')) {
          routesList.add({
            'position': position,
            'buttonText': buttonText,
            'url': url ?? '/issue',
          });
        } else {}
            }

      return routesList.isNotEmpty
          ? routesList
          : [
              {'buttonText': 'Null', 'url': '/issue'},
            ];
    } catch (e) {
      print("Error fetching data : $e");
      return [
        {'buttonText': 'Null', 'url': '/issue'},
      ];
    }
  }

  static Future<List<Map<String, dynamic>>> fetchAllRoutesAndSubRoutes() async {
    final firestore = FirebaseFirestore.instance;
    List<Map<String, dynamic>> allRoutes = [];

    try {
      final routeSnapshot = await firestore.collection('routesSupply').get();

      for (var routeDoc in routeSnapshot.docs) {
        String pageId = routeDoc.id;

        if (pageId == 'supplyHome') continue;

        // Safely fetch 'position' with a default value
        int? pagePosition = routeDoc.data().containsKey('position')
            ? routeDoc['position']
            : null;

        if (pagePosition == null || pagePosition == -1) continue;

        // Safely fetch 'url' with a default value
        String pageUrl =
            routeDoc.data().containsKey('url') ? routeDoc['url'] : '';

        allRoutes.add({
          'pageId': pageId,
          'subRouteId': '',
          'url': pageUrl,
          'subSubRouteId': '',
        });

        final subRouteSnapshot = await firestore
            .collection('routesSupply')
            .doc(pageId)
            .collection('subRoutes')
            .get();

        if (subRouteSnapshot.docs.isNotEmpty) {
          for (var subRouteDoc in subRouteSnapshot.docs) {
            String subRouteId = subRouteDoc.id;

            // Safely fetch 'position' with a default value
            int? pagePosition2 = subRouteDoc.data().containsKey('position')
                ? subRouteDoc['position']
                : null;

            if (pagePosition2 == null || pagePosition2 == -1) continue;

            // Safely fetch 'url' with a default value
            String subRouteUrl =
                subRouteDoc.data().containsKey('url') ? subRouteDoc['url'] : '';

            allRoutes.add({
              'pageId': pageId,
              'subRouteId': subRouteId,
              'url': subRouteUrl,
              'subSubRouteId': '',
            });

            final subSubRouteSnapshot = await firestore
                .collection('routesSupply')
                .doc(pageId)
                .collection('subRoutes')
                .doc(subRouteId)
                .collection('subRoutes')
                .get();

            if (subSubRouteSnapshot.docs.isNotEmpty) {
              for (var subSubRouteDoc in subSubRouteSnapshot.docs) {
                // Safely fetch 'position' with a default value
                int? pagePosition3 =
                    subSubRouteDoc.data().containsKey('position')
                        ? subSubRouteDoc['position']
                        : null;

                if (pagePosition3 == null || pagePosition3 == -1) continue;

                // Safely fetch 'url' with a default value
                String subSubRouteUrl = subSubRouteDoc.data().containsKey('url')
                    ? subSubRouteDoc['url']
                    : '';

                allRoutes.add({
                  'pageId': pageId,
                  'subRouteId': subRouteId,
                  'url': subSubRouteUrl,
                  'subSubRouteId': subSubRouteDoc.id,
                });
              }
            }
          }
        }
      }

      return allRoutes;
    } catch (e) {
      print('Error fetching routesSupply and subroutes: $e');
      return [];
    }
  }

  static Future<List<Map<String, dynamic>>> getSubRoutesForDelhi() async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    try {
      CollectionReference<Map<String, dynamic>> subSubRoutesCollection =
          firestore
              .collection('routesSupply')
              .doc('supplyHome')
              .collection('subRoutes')
              .doc('delhi')
              .collection('subRoutes');

      QuerySnapshot<Map<String, dynamic>> querySnapshot =
          await subSubRoutesCollection.get();

      if (querySnapshot.docs.isNotEmpty) {
        return querySnapshot.docs.map((doc) {
          var data = doc.data();
          return {
            'buttonText': data['buttonText'] ?? 'Null',
            'url': data['url'] ?? '/issue',
          };
        }).toList();
      }

      // Return a fallback in case no documents are found
      return [
        {
          'buttonText': 'Null',
          'url': '/issue',
        }
      ];
    } catch (e) {
      print("Error fetching subRoutes for Delhi: $e");
      // Return fallback in case of an error
      return [
        {
          'buttonText': 'Null',
          'url': '/issue',
        }
      ];
    }
  }

  static Future<List<Map<String, dynamic>>?> getAllSubRoutesForLevel1({
    required String route,
    required String subRoute,
  }) async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    try {
      CollectionReference<Map<String, dynamic>> delhiSubRoutesCollection =
          firestore
              .collection('routesSupply')
              .doc(route)
              .collection('subRoutes')
              .doc(subRoute)
              .collection('subRoutes');

      QuerySnapshot<Map<String, dynamic>> delhiSubRoutesSnapshot =
          await delhiSubRoutesCollection.get();

      if (delhiSubRoutesSnapshot.docs.isNotEmpty) {
        List<Map<String, dynamic>> allSubRoutes = [];

        for (var subRouteDoc in delhiSubRoutesSnapshot.docs) {
          CollectionReference<Map<String, dynamic>> subRoutesCollection =
              delhiSubRoutesCollection
                  .doc(subRouteDoc.id)
                  .collection('subRoutes');

          QuerySnapshot<Map<String, dynamic>> subRoutesSnapshot =
              await subRoutesCollection.get();

          for (var subRoute in subRoutesSnapshot.docs) {
            var data = subRoute.data();
            allSubRoutes.add({
              'buttonText': data['buttonText'] ?? 'Null',
              'url': data['url'] ?? '/issue',
              'position': data['position'] ?? 0
            });
          }
        }

        return allSubRoutes;
      }

      return null;
    } catch (e) {
      print("Error fetching all subRoutes for Delhi: $e");
      return null;
    }
  }
}
