import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:servervanilla2026/domain/models/main/page/page_model.dart';

class FirebaseElectricianPage {
  static final fireStorePagesCollection = FirebaseFirestore.instance.collection(
    "sitePageElectrician",
  );

  static final fireStoreHindiPagesCollection = FirebaseFirestore.instance
      .collection("sitePageElectricianHI");

  static Future<PageData> fetchElectricianPageData({
    required String pageID,
  }) async {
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

  static Future<PageData> fetchHindiElectricianPageData({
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

  Future<void> copyDocument({
    required String collectionPath,
    required String docId,
    required String newDocId,
  }) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      // await copyDocument(collectionPath: "sitePageSourcing",docId: "Sourcing_Vastu",newDocId: "Sourcing_Shopping_Vastu");
      // await copyDocument(collectionPath: "sitePageSourcingHI",docId: "Sourcing_Vastu",newDocId: "Sourcing_Shopping_Vastu");

      // await copyDocument(collectionPath: "sitePageSupport",docId: "Support_Vastu",newDocId: "Support_Shopping_Vastu");
      // await copyDocument(collectionPath: "sitePageSupportHI",docId: "Support_Vastu",newDocId: "Support_Shopping_Vastu");

      // Get the document data
      DocumentSnapshot docSnapshot = await firestore
          .collection(collectionPath)
          .doc(docId)
          .get();

      if (docSnapshot.exists) {
        Map<String, dynamic> data = docSnapshot.data() as Map<String, dynamic>;

        // Create a new document with the provided newDocId
        await firestore.collection(collectionPath).doc(newDocId).set(data);
        print("Document copied successfully");
      } else {
        print("Document does not exist");
      }
    } catch (e) {
      print("Error copying document: $e");
    }
  }

  Future<void> copyCollectionDocument({
    required String sourceCollection,
    required String targetCollection,
    required String docId,
    String? newDocId,
  }) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      DocumentSnapshot sourceDoc = await firestore
          .collection(sourceCollection)
          .doc(docId)
          .get();

      if (!sourceDoc.exists) {
        print("Document does not exist in the source collection.");
        return;
      }

      Map<String, dynamic> data = sourceDoc.data() as Map<String, dynamic>;

      String targetDocId = newDocId ?? docId;
      await firestore.collection(targetCollection).doc(targetDocId).set(data);

      print("Document copied successfully!");
    } catch (e) {
      print("Error copying document: $e");
    }
  }
}
