import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:servervanilla2026/domain/models/main/page/page_model.dart';

class FirebaseSupportPage {
  static final fireStorePagesCollection = FirebaseFirestore.instance.collection(
    "sitePageSupport",
  );

  static final fireStoreHindiPagesCollection = FirebaseFirestore.instance
      .collection("sitePageSupportHI");

  static Future<PageData> fetchSupportPageData({required String pageID}) async {
    try {
      final docSnapshot = await fireStorePagesCollection.doc(pageID).get();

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

  static Future<PageData> fetchHindiSupportPageData({
    required String pageID,
  }) async {
    try {
      final docSnapshot = await fireStoreHindiPagesCollection.doc(pageID).get();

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
      final CollectionReference sitePageHome = fireStorePagesCollection;

      final DocumentSnapshot defaultPageSnapshot = await sitePageHome
          .doc('default_page')
          .get();

      if (defaultPageSnapshot.exists) {
        final DocumentSnapshot newPageSnapshot = await sitePageHome
            .doc(newPageName)
            .get();

        if (newPageSnapshot.exists) {
          print('Document "$newPageName" already exists. No changes made.');
          return;
        }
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
      final CollectionReference sitePageHome = fireStoreHindiPagesCollection;

      final DocumentSnapshot defaultPageSnapshot = await sitePageHome
          .doc('default_page')
          .get();

      if (defaultPageSnapshot.exists) {
        final DocumentSnapshot newPageSnapshot = await sitePageHome
            .doc(newPageName)
            .get();

        if (newPageSnapshot.exists) {
          print('Document "$newPageName" already exists. No changes made.');
          return;
        }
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
