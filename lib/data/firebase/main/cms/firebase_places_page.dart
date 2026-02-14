import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:servervanilla2026/domain/models/main/page/page_model.dart';

class FirebasePlacesPage {
  static final firePlacesPagesCollection = FirebaseFirestore.instance
      .collection("sitePagePlaces");

  static final firePlacesHindiPagesCollection = FirebaseFirestore.instance
      .collection("sitePagePlacesHI");

  static Future<PageData> fetchPlacesPageData({required String pageID}) async {
    try {
      final docSnapshot = await firePlacesPagesCollection.doc(pageID).get();

      if (docSnapshot.exists) {
        final data = docSnapshot.data();
        if (data != null) {
          return PageData.fromMap(data);
        }
      }
    } catch (e) {
      print('Error fetching page data: $e');
    }
    return PageData();
  }

  static Future<PageData> fetchHindiPlacesPageData({
    required String pageID,
  }) async {
    try {
      final docSnapshot = await firePlacesHindiPagesCollection
          .doc(pageID)
          .get();

      if (docSnapshot.exists) {
        final data = docSnapshot.data();
        if (data != null) {
          return PageData.fromMap(data);
        }
      }
    } catch (e) {
      print('Error fetching page data: $e');
    }
    return PageData();
  }

  static Future<void> createDefaultPage({required String newPageName}) async {
    try {
      final CollectionReference sitePageHome = firePlacesPagesCollection;

      final DocumentSnapshot defaultPageSnapshot = await sitePageHome
          .doc('default_page')
          .get();

      if (defaultPageSnapshot.exists) {
        Map<String, dynamic> data =
            defaultPageSnapshot.data() as Map<String, dynamic>;

        data['timeStamp'] = Timestamp.now();
        data['title'] = newPageName;

        await sitePageHome.doc(newPageName).set(data, SetOptions(merge: true));

        print('Document copied and created successfully.');
      } else {
        print('Default page does not exist.');
      }
    } catch (e) {
      print('Error copying document: $e');
    }
  }

  static Future<void> createHindiDefaultPage({
    required String newPageName,
  }) async {
    try {
      final CollectionReference sitePageHome = firePlacesHindiPagesCollection;

      final DocumentSnapshot defaultPageSnapshot = await sitePageHome
          .doc('default_page')
          .get();

      if (defaultPageSnapshot.exists) {
        Map<String, dynamic> data =
            defaultPageSnapshot.data() as Map<String, dynamic>;

        data['timestamp'] = Timestamp.now();
        data['title'] = newPageName;

        await sitePageHome.doc(newPageName).set(data, SetOptions(merge: true));

        print('Document copied and created successfully.');
      } else {
        print('Default page does not exist.');
      }
    } catch (e) {
      print('Error copying document: $e');
    }
  }
}
