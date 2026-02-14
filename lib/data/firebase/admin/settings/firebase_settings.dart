// ignore_for_file: avoid_print

import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseSettings {
  static final fireStoreSettingsCollection =
      FirebaseFirestore.instance.collection("settings");

  static Future<bool> checkIsOpenAi() async {
    try {
      DocumentSnapshot llmDoc =
          await fireStoreSettingsCollection.doc('llm_engine').get();

      if (llmDoc.exists) {
        String engine = llmDoc['engine'];
        return engine == "OPENAI";
      } else {
        return false;
      }
    } catch (e) {
      print('Error checking userId: $e');
      return false;
    }
  }

  static Future<void> addItemToHomeBots({
    required String topToggleName,
    required String categoryKey,
    required dynamic newItem,
  }) async {
    try {
      CollectionReference collection = fireStoreSettingsCollection;
      DocumentSnapshot docSnapshot =
          await collection.doc("salescentral_bots").get();

      if (!docSnapshot.exists) {
        print('Document salescentral_bots not found.');
        return;
      }

      Map<String, dynamic>? data = docSnapshot.data() as Map<String, dynamic>?;

      if (data == null) {
        print('Data is null.');
        return;
      }

      print("This is topToggleName $topToggleName");

      List<dynamic> categoryArray =
          List<dynamic>.from(data[topToggleName] ?? []);

      print("This is category array $categoryArray");

      int categoryIndex = categoryArray.indexWhere((category) {
        if (category is Map) {
          return category.keys.first == categoryKey;
        }
        return false;
      });

      if (categoryIndex == -1) {
        print('key $categoryKey not found.');
        return;
      }

      List<dynamic> categoryList = List<dynamic>.from(
          (categoryArray[categoryIndex][categoryKey] as List<dynamic>?) ?? []);
      categoryList.add(newItem);
      categoryArray[categoryIndex][categoryKey] = categoryList;
      await collection
          .doc("salescentral_bots")
          .update({topToggleName: categoryArray});

      print(
          'Added $newItem to the category key "$categoryKey" in the document "salescentral_bots".');
    } catch (error) {
      print('Error: $error');
    }
  }

  static Future<void> updateItemAtIndexInHomeBots({
    required String topToggleName,
    required String categoryKey,
    required int index,
    required Map<String, dynamic> updatedItem,
  }) async {
    try {
      CollectionReference collection =
          FirebaseFirestore.instance.collection('settings');
      DocumentSnapshot docSnapshot =
          await collection.doc("salescentral_bots").get();

      if (!docSnapshot.exists) {
        print('Document not found.');
        return;
      }

      Map<String, dynamic>? data = docSnapshot.data() as Map<String, dynamic>?;

      if (data == null) {
        print('Data is null.');
        return;
      }

      List<dynamic> categoryArray =
          List<dynamic>.from(data[topToggleName] ?? []);

      int categoryIndex = categoryArray
          .indexWhere((element) => element.containsKey(categoryKey));

      if (categoryIndex == -1) {
        print('Category not found.');
        return;
      }

      List<dynamic> categoryList =
          List<dynamic>.from(categoryArray[categoryIndex][categoryKey] ?? []);

      if (index < 0 || index >= categoryList.length) {
        print('Invalid index.');
        return;
      }
      categoryList[index] = updatedItem;

      categoryArray[categoryIndex][categoryKey] = categoryList;

      await collection
          .doc("salescentral_bots")
          .update({topToggleName: categoryArray});

      print('Item updated successfully.');
    } catch (error) {
      print('Error: $error');
    }
  }

  static Future<void> addItemToTrySayingBots({
    required String topToggleName,
    required dynamic newItem,
  }) async {
    try {
      CollectionReference collection = fireStoreSettingsCollection;
      DocumentSnapshot docSnapshot =
          await collection.doc("salescentral_bots").get();

      if (!docSnapshot.exists) {
        print('Document salescentral_bots not found.');
        return;
      }

      Map<String, dynamic>? data = docSnapshot.data() as Map<String, dynamic>?;

      if (data == null) {
        print('Data is null.');
        return;
      }

      print("This is topToggleName $topToggleName");

      List<dynamic> categoryArray =
          List<dynamic>.from(data[topToggleName] ?? []);

      print("This is category array $categoryArray");

      categoryArray.add(newItem);

      await collection
          .doc("salescentral_bots")
          .update({topToggleName: categoryArray});

      print(
          'Added $newItem to the topToggleName "$topToggleName" in the document "salescentral_bots".');
    } catch (error) {
      print('Error: $error');
    }
  }

  static Future<void> updateItemInTrySayingBots({
    required String topToggleName,
    required int index,
    required dynamic updatedItem,
  }) async {
    try {
      CollectionReference collection = fireStoreSettingsCollection;
      DocumentSnapshot docSnapshot =
          await collection.doc("salescentral_bots").get();

      if (!docSnapshot.exists) {
        print('Document salescentral_bots not found.');
        return;
      }

      Map<String, dynamic>? data = docSnapshot.data() as Map<String, dynamic>?;

      if (data == null) {
        print('Data is null.');
        return;
      }

      print("This is topToggleName $topToggleName");

      List<dynamic> categoryArray =
          List<dynamic>.from(data[topToggleName] ?? []);

      print("This is category array $categoryArray");

      if (index >= 0 && index < categoryArray.length) {
        categoryArray[index] = updatedItem;

        await collection
            .doc("salescentral_bots")
            .update({topToggleName: categoryArray});

        print(
            'Updated item at index $index with $updatedItem in the topToggleName "$topToggleName" in the document "salescentral_bots".');
      } else {
        print('Index out of bounds.');
      }
    } catch (error) {
      print('Error: $error');
    }
  }

  static Future<void> deleteItemFromTrySayingBots({
    required String topToggleName,
    required int index,
  }) async {
    try {
      CollectionReference collection = fireStoreSettingsCollection;
      DocumentSnapshot docSnapshot =
          await collection.doc("salescentral_bots").get();

      if (!docSnapshot.exists) {
        print('Document salescentral_bots not found.');
        return;
      }

      Map<String, dynamic>? data = docSnapshot.data() as Map<String, dynamic>?;

      if (data == null) {
        print('Data is null.');
        return;
      }

      print("This is topToggleName $topToggleName");

      List<dynamic> categoryArray =
          List<dynamic>.from(data[topToggleName] ?? []);

      print("This is category array $categoryArray");

      if (index >= 0 && index < categoryArray.length) {
        categoryArray.removeAt(index);

        await collection
            .doc("salescentral_bots")
            .update({topToggleName: categoryArray});

        print(
            'Deleted item at index $index in the topToggleName "$topToggleName" in the document "salescentral_bots".');
      } else {
        print('Index out of bounds.');
      }
    } catch (error) {
      print('Error: $error');
    }
  }

  static Future<void> deleteItemAtIndexInHomeBots({
    required String topToggleName,
    required String categoryKey,
    required int index,
  }) async {
    try {
      CollectionReference collection =
          FirebaseFirestore.instance.collection('settings');
      DocumentSnapshot docSnapshot =
          await collection.doc("salescentral_bots").get();

      if (!docSnapshot.exists) {
        print('Document not found.');
        return;
      }

      Map<String, dynamic>? data = docSnapshot.data() as Map<String, dynamic>?;

      if (data == null) {
        print('Data is null.');
        return;
      }

      List<dynamic> categoryArray =
          List<dynamic>.from(data[topToggleName] ?? []);

      int categoryIndex = categoryArray
          .indexWhere((element) => element.containsKey(categoryKey));

      if (categoryIndex == -1) {
        print('Category not found.');
        return;
      }

      List<dynamic> categoryList =
          List<dynamic>.from(categoryArray[categoryIndex][categoryKey] ?? []);

      if (index < 0 || index >= categoryList.length) {
        print('Invalid index.');
        return;
      }

      categoryList.removeAt(index);

      categoryArray[categoryIndex][categoryKey] = categoryList;

      await collection
          .doc("salescentral_bots")
          .update({topToggleName: categoryArray});

      print('Item deleted successfully.');
    } catch (error) {
      print('Error: $error');
    }
  }

  static Future<void> deleteToggleFromHomeBots({
    required String topToggleName,
    required String categoryKey,
  }) async {
    try {
      CollectionReference collection = fireStoreSettingsCollection;
      DocumentSnapshot docSnapshot =
          await collection.doc("salescentral_bots").get();

      if (!docSnapshot.exists) {
        print('Document salescentral_bots not found.');
        return;
      }

      Map<String, dynamic>? data = docSnapshot.data() as Map<String, dynamic>?;

      if (data == null) {
        print('Data is null.');
        return;
      }

      List<dynamic> categoryArray =
          List<dynamic>.from(data[topToggleName] ?? []);

      int categoryIndex = categoryArray.indexWhere((category) {
        if (category is Map) {
          return category.keys.first == categoryKey;
        }
        return false;
      });

      if (categoryIndex == -1) {
        print('Category key $categoryKey not found.');
        return;
      }

      categoryArray.removeAt(categoryIndex);

      await collection
          .doc("salescentral_bots")
          .update({topToggleName: categoryArray});

      print(
          'Category key "$categoryKey" deleted from the document "salescentral_bots".');
    } catch (error) {
      print('Error: $error');
    }
  }

  static Future<void> addToCategorySettings(
      Map<String, dynamic> newFeatured) async {
    try {
      CollectionReference collection =
          FirebaseFirestore.instance.collection('settings');
      DocumentSnapshot docSnapshot =
          await collection.doc("salescentral_bots").get();

      if (!docSnapshot.exists) {
        print('Document not found.');
        return;
      }

      Map<String, dynamic>? data = docSnapshot.data() as Map<String, dynamic>?;

      List<dynamic> categoryArray = List<dynamic>.from(data?['category'] ?? []);

      categoryArray.add(newFeatured);

      await collection
          .doc("salescentral_bots")
          .update({'category': categoryArray});

      print('Added $newFeatured to the "category" array in the document.');
    } catch (error) {
      print('Error: $error');
    }
  }

  static Future<void> updateCategorySettingsKey(
      {required String oldKey, required String newKey}) async {
    try {
      CollectionReference collection =
          FirebaseFirestore.instance.collection('settings');
      DocumentSnapshot docSnapshot =
          await collection.doc("salescentral_bots").get();

      if (!docSnapshot.exists) {
        print('Document not found.');
        return;
      }

      Map<String, dynamic>? data = docSnapshot.data() as Map<String, dynamic>?;

      List<dynamic> categoryArray = List<dynamic>.from(data?['category'] ?? []);

      int index =
          categoryArray.indexWhere((category) => category.keys.first == oldKey);

      if (index != -1) {
        Map<String, dynamic> updatedCategory = {
          newKey: categoryArray[index][oldKey]
        };
        categoryArray[index] = updatedCategory;

        await collection
            .doc("salescentral_bots")
            .update({'category': categoryArray});

        print('Updated category key from $oldKey to $newKey.');
      } else {
        print('Category with key $oldKey not found.');
      }
    } catch (error) {
      print('Error: $error');
    }
  }

  static Future<void> updateFeaturedSettingsKey(
      {required String oldKey, required String newKey}) async {
    try {
      CollectionReference collection =
          FirebaseFirestore.instance.collection('settings');
      DocumentSnapshot docSnapshot =
          await collection.doc("salescentral_bots").get();

      if (!docSnapshot.exists) {
        print('Document not found.');
        return;
      }

      Map<String, dynamic>? data = docSnapshot.data() as Map<String, dynamic>?;

      List<dynamic> categoryArray = List<dynamic>.from(data?['featured'] ?? []);

      int index =
          categoryArray.indexWhere((category) => category.keys.first == oldKey);

      if (index != -1) {
        Map<String, dynamic> updatedCategory = {
          newKey: categoryArray[index][oldKey]
        };
        categoryArray[index] = updatedCategory;

        await collection
            .doc("salescentral_bots")
            .update({'featured': categoryArray});

        print('Updated category key from $oldKey to $newKey.');
      } else {
        print('Category with key $oldKey not found.');
      }
    } catch (error) {
      print('Error: $error');
    }
  }

  static Future<void> addToFeaturedSettings(
      Map<String, dynamic> newCategory) async {
    try {
      CollectionReference collection =
          FirebaseFirestore.instance.collection('settings');
      DocumentSnapshot docSnapshot =
          await collection.doc("salescentral_bots").get();

      if (!docSnapshot.exists) {
        print('Document not found.');
        return;
      }

      Map<String, dynamic>? data = docSnapshot.data() as Map<String, dynamic>?;

      List<dynamic> categoryArray = List<dynamic>.from(data?['featured'] ?? []);

      categoryArray.add(newCategory);

      await collection
          .doc("salescentral_bots")
          .update({'featured': categoryArray});

      print('Added $newCategory to the "featured" array in the document.');
    } catch (error) {
      print('Error: $error');
    }
  }

  static Stream<dynamic> streamCategoryData() async* {
    try {
      DocumentSnapshot homeBotsDoc =
          await fireStoreSettingsCollection.doc('salescentral_bots').get();

      if (homeBotsDoc.exists) {
        Map<String, dynamic>? data =
            homeBotsDoc.data() as Map<String, dynamic>?;

        if (data != null) {
          dynamic featuredData = data['category'];
          yield featuredData;
        } else {
          print('Document data is null');
          yield null;
        }
      } else {
        print('Document does not exist');
        yield null;
      }
    } catch (e) {
      print('Error fetching data: $e');
      yield null;
    }
  }

  static Stream<dynamic> streamFeaturedData() async* {
    try {
      DocumentSnapshot homeBotsDoc =
          await fireStoreSettingsCollection.doc('salescentral_bots').get();

      if (homeBotsDoc.exists) {
        Map<String, dynamic>? data =
            homeBotsDoc.data() as Map<String, dynamic>?;

        if (data != null) {
          dynamic featuredData = data['featured'];
          yield featuredData;
        } else {
          print('Document data is null');
          yield null;
        }
      } else {
        print('Document does not exist');
        yield null;
      }
    } catch (e) {
      print('Error fetching data: $e');
      yield null;
    }
  }

  static Future<List<String>> getBotsDocuments() async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;
    List<String> botsDocuments = [];

    QuerySnapshot snapshot = await firestore.collection('settings').get();

    for (var doc in snapshot.docs) {
      if (doc.id.endsWith('_bots')) {
        botsDocuments.add(doc.id);
      }
    }

    return botsDocuments;
  }

  static Stream<dynamic> streamTrySayingData() async* {
    try {
      DocumentSnapshot homeBotsDoc =
          await fireStoreSettingsCollection.doc('salescentral_bots').get();

      if (homeBotsDoc.exists) {
        Map<String, dynamic>? data =
            homeBotsDoc.data() as Map<String, dynamic>?;

        if (data != null) {
          dynamic featuredData = data['try_saying'];
          yield featuredData;
        } else {
          print('Document data is null');
          yield null;
        }
      } else {
        print('Document does not exist');
        yield null;
      }
    } catch (e) {
      print('Error fetching data: $e');
      yield null;
    }
  }

  static Future<List<String>> getUserTypesFromSettings() async {
    DocumentSnapshot userTypeDoc =
        await fireStoreSettingsCollection.doc('userType').get();

    if (userTypeDoc.exists) {
      List<dynamic> userTypes = userTypeDoc['userType'];
      return userTypes.cast<String>();
    } else {
      return [];
    }
  }

  static Future<List<String>> getMasterServices() async {
    DocumentSnapshot userTypeDoc =
        await fireStoreSettingsCollection.doc('masterSupply').get();

    if (userTypeDoc.exists) {
      List<dynamic> userTypes = userTypeDoc['master_services'];
      userTypes.add("Not Selected");
      return userTypes.cast<String>();
    } else {
      return [];
    }
  }

  static Future<List<String>> getMasterProducts() async {
    DocumentSnapshot userTypeDoc =
        await fireStoreSettingsCollection.doc('masterSupply').get();

    if (userTypeDoc.exists) {
      List<dynamic> userTypes = userTypeDoc['master_products'];
      userTypes.add("Not Selected");
      return userTypes.cast<String>();
    } else {
      return [];
    }
  }

  static Future<void> addMasterProduct(String newProduct) async {
    DocumentReference docRef = fireStoreSettingsCollection.doc('masterSupply');

    try {
      DocumentSnapshot docSnapshot = await docRef.get();

      if (docSnapshot.exists) {
        List<dynamic> masterProducts = docSnapshot['master_products'] ?? [];

        if (!masterProducts.contains(newProduct)) {
          masterProducts.add(newProduct);
          await docRef.update({'master_products': masterProducts});
        }
      } else {
        await docRef.set({
          'master_products': [newProduct]
        });
      }
    } catch (e) {
      return;
    }
  }

  static Future<void> addMasterServices(String newProduct) async {
    DocumentReference docRef = fireStoreSettingsCollection.doc('masterSupply');

    try {
      DocumentSnapshot docSnapshot = await docRef.get();

      if (docSnapshot.exists) {
        List<dynamic> masterProducts = docSnapshot['master_services'] ?? [];

        if (!masterProducts.contains(newProduct)) {
          masterProducts.add(newProduct);
          await docRef.update({'master_services': masterProducts});
        }
      } else {
        await docRef.set({
          'master_services': [newProduct]
        });
      }
    } catch (e) {
      return;
    }
  }

  static Future<bool> checkAdminUserId(String userId) async {
    try {
      DocumentSnapshot adminUserDoc =
          await fireStoreSettingsCollection.doc('adminUser').get();

      if (adminUserDoc.exists) {
        List<dynamic> userIds = adminUserDoc['users'];
        return userIds.contains(userId);
      } else {
        return false;
      }
    } catch (e) {
      print('Error checking userId: $e');
      return false;
    }
  }

  static Future<bool> checkHomeUserId(String userId) async {
    try {
      DocumentSnapshot adminUserDoc =
          await fireStoreSettingsCollection.doc('homeuser').get();

      if (adminUserDoc.exists) {
        String userIds = adminUserDoc['userDataId'];
        return userIds == userId;
      } else {
        return false;
      }
    } catch (e) {
      print('Error checking userId: $e');
      return false;
    }
  }

  static Future<bool> checkHomeUserDataId(String userDataId) async {
    try {
      DocumentSnapshot adminUserDoc =
          await fireStoreSettingsCollection.doc('homeuser').get();

      if (adminUserDoc.exists) {
        String userIds = adminUserDoc['userDataId'];
        return userIds == userDataId;
      } else {
        return false;
      }
    } catch (e) {
      print('Error checking userId: $e');
      return false;
    }
  }

  static Future<void> addUserIdToAdminUser(String userId) async {
    try {
      DocumentReference adminUserRef =
          fireStoreSettingsCollection.doc('adminUser');

      await adminUserRef.update({
        'users': FieldValue.arrayUnion([userId])
      });

      print('User with ID $userId added to adminUser');
    } catch (e) {
      print('Error adding userId to adminUser: $e');
    }
  }

  static Future<void> removeUserIdFromAdminUser(String userId) async {
    try {
      DocumentReference adminUserRef =
          fireStoreSettingsCollection.doc('adminUser');

      await adminUserRef.update({
        'users': FieldValue.arrayRemove([userId])
      });

      print('User with ID $userId removed from adminUser');
    } catch (e) {}
  }

  static Future<void> updateHomeUser(String userId) async {
    try {
      DocumentReference homeUserRef =
          fireStoreSettingsCollection.doc('homeuser');
      await homeUserRef.set({'userId': userId});

      print('Home user updated to: $userId');
    } catch (e) {
      print('Error updating home user: $e');
    }
  }

  static Future<void> updateHomeUserDataId(
      String userId, String userDataId, String userName) async {
    try {
      DocumentReference homeUserRef =
          fireStoreSettingsCollection.doc('homeuser');
      await homeUserRef.set(
          {'userId': userId, 'userDataId': userDataId, "userName": userName});

      print('Home user updated to: $userId');
    } catch (e) {
      print('Error updating home user: $e');
    }
  }

  static Future<String> getHomeUserDataId() async {
    try {
      DocumentSnapshot snapshot =
          await fireStoreSettingsCollection.doc('homeuser').get();
      if (snapshot.exists) {
        Map<String, dynamic>? data = snapshot.data() as Map<String, dynamic>?;

        if (data != null) {
          String userDataId = data['userDataId'];
          return userDataId;
        } else {
          return "";
        }
      } else {
        print('Document does not exist');
        return "";
      }
    } catch (e) {
      print('Error getting userDataId: $e');
      return "";
    }
  }

  static Future<String> fetchSiteUrl() async {
    try {
      CollectionReference websites = fireStoreSettingsCollection;

      DocumentSnapshot docSnapshot = await websites.doc('site_url').get();

      if (docSnapshot.exists) {
        String siteUrl = docSnapshot.get('site_url');
        return siteUrl;
      } else {
        print('Document does not exist');
        return "";
      }
    } catch (e) {
      print('Error fetching site_url: $e');
      return "";
    }
  }

  static Future<String> getSystemBackStory() async {
    try {
      CollectionReference websites = fireStoreSettingsCollection;

      DocumentSnapshot docSnapshot = await websites.doc('default_system').get();

      if (docSnapshot.exists) {
        String systemUrl = docSnapshot.get('backStory');
        return systemUrl;
      } else {
        print('Document does not exist');
        return "";
      }
    } catch (e) {
      print('Error fetching defaultsystem: $e');
      return "";
    }
  }

  static Future<String> getSystemDefaultPost() async {
    try {
      CollectionReference websites = fireStoreSettingsCollection;

      DocumentSnapshot docSnapshot = await websites.doc('default_system').get();

      if (docSnapshot.exists) {
        String systemUrl = docSnapshot.get('defaultPost');
        return systemUrl;
      } else {
        print('Document does not exist');
        return "";
      }
    } catch (e) {
      print('Error fetching defaultPost: $e');
      return "";
    }
  }

  static Future<String> getUserDefaultPost() async {
    try {
      CollectionReference websites = fireStoreSettingsCollection;

      DocumentSnapshot docSnapshot = await websites.doc('default_user').get();

      if (docSnapshot.exists) {
        String systemUrl = docSnapshot.get('defaultPost');
        return systemUrl;
      } else {
        print('Document does not exist');
        return "";
      }
    } catch (e) {
      print('Error fetching defaultPost: $e');
      return "";
    }
  }

  static Future<String> getSystemPostBackText() async {
    try {
      CollectionReference websites = fireStoreSettingsCollection;

      DocumentSnapshot docSnapshot = await websites.doc('default_system').get();

      if (docSnapshot.exists) {
        String systemUrl = docSnapshot.get('backPostText');
        return systemUrl;
      } else {
        print('Document does not exist');
        return "";
      }
    } catch (e) {
      print('Error fetching defaultsystem: $e');
      return "";
    }
  }

  static Future<String> getUserPostBackText() async {
    try {
      CollectionReference websites = fireStoreSettingsCollection;

      DocumentSnapshot docSnapshot = await websites.doc('default_user').get();

      if (docSnapshot.exists) {
        String systemUrl = docSnapshot.get('backPostText');
        return systemUrl;
      } else {
        print('Document does not exist');
        return "";
      }
    } catch (e) {
      print('Error fetching defaultsystem: $e');
      return "";
    }
  }

  static Future<void> updateUserDetails() async {
    try {
      CollectionReference userDataRef =
          FirebaseFirestore.instance.collection('userData');
      CollectionReference userDetailsRef =
          FirebaseFirestore.instance.collection('userDetails');

      QuerySnapshot userDetailsSnapshot = await userDetailsRef.get();

      userDetailsSnapshot.docs.forEach((userDetailsDoc) async {
        String userDataId = userDetailsDoc['userDataId'];

        DocumentSnapshot userDataDoc = await userDataRef.doc(userDataId).get();
        String userName = userDataDoc['userName'];

        await userDetailsDoc.reference.update({'userName': userName});
      });

      print('UserDetails updated successfully');
    } catch (error) {
      print('Error updating UserDetails: $error');
    }
  }

  static Future<String> getDefaultBackstory() async {
    try {
      DocumentSnapshot docSnapshot =
          await fireStoreSettingsCollection.doc('default_user').get();

      if (docSnapshot.exists) {
        String backstory = docSnapshot['backStory'];
        return backstory;
      } else {
        return "";
      }
    } catch (e) {
      print('Error getting backstory: $e');
      return "";
    }
  }

  static Future<String> getDefaultSystemProfile() async {
    try {
      DocumentSnapshot docSnapshot =
          await fireStoreSettingsCollection.doc('default_system').get();

      if (docSnapshot.exists) {
        String backstory = docSnapshot['userProfilePic'];
        return backstory;
      } else {
        return "";
      }
    } catch (e) {
      print('Error getting system profile pic: $e');
      return "";
    }
  }

  static Future<String> getDefaultPersonProfile() async {
    try {
      DocumentSnapshot docSnapshot =
          await fireStoreSettingsCollection.doc('default_user').get();

      if (docSnapshot.exists) {
        String backstory = docSnapshot['userProfilePic'];
        return backstory;
      } else {
        return "";
      }
    } catch (e) {
      print('Error getting person profile pic: $e');
      return "";
    }
  }

  static Future<bool> checkSectionShow() async {
    try {
      bool isSectionShow = false;
      DocumentSnapshot document =
          await fireStoreSettingsCollection.doc('homeuser').get();
      if (document.exists && document.data() != null) {
        isSectionShow = document['showSections'];
      }
      return isSectionShow;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> checkAppHomeShow() async {
    try {
      bool isSectionShow = false;
      DocumentSnapshot document =
          await fireStoreSettingsCollection.doc('homeuser').get();
      if (document.exists && document.data() != null) {
        isSectionShow = document['showAppHome'];
      }
      return isSectionShow;
    } catch (e) {
      return false;
    }
  }

  static Future<List<Map<String, dynamic>>> fetchDefaultPersonPrompts() async {
    DocumentReference settingsDoc =
        fireStoreSettingsCollection.doc('default_user');
    DocumentSnapshot snapshot = await settingsDoc.get();

    if (!snapshot.exists) {
      throw Exception('Document not found');
    }

    List<Map<String, dynamic>> prompts =
        List<Map<String, dynamic>>.from(snapshot.get('prompts'));

    return prompts;
  }

  static Future<List<Map<String, dynamic>>> fetchDefaultSystemPrompts() async {
    DocumentReference settingsDoc =
        fireStoreSettingsCollection.doc('default_system');
    DocumentSnapshot snapshot = await settingsDoc.get();

    if (!snapshot.exists) {
      throw Exception('Document not found');
    }

    List<Map<String, dynamic>> prompts =
        List<Map<String, dynamic>>.from(snapshot.get('prompts'));

    return prompts;
  }

  Future<void> copyAllDocuments(List<String> documentIds) async {
    List<String> documentIds = [
      'bigbasket_bots',
      'cars24_bots',
      'employee_bots',
      'exam_bots',
      'headsupfortails_bots',
      'itjobs_bots',
      'kenstarsupport_admin',
      'kenstarsupport_bots',
      'kohlersupport_bots',
      'licious_bots',
      'meesho_bots',
      'pets_bots',
      'shopping_bots',
      'site_bots',
      'snapdeal_bots',
      'sourcing_bots',
      'spinny_bots',
      'support_bots',
      'unacademy_bots'
    ];
    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    for (String docId in documentIds) {
      try {
        DocumentSnapshot settingsDoc =
            await firestore.collection('settings').doc(docId).get();

        if (settingsDoc.exists) {
          Map<String, dynamic>? data =
              settingsDoc.data() as Map<String, dynamic>?;

          if (data != null) {
            await firestore.collection('sitePageAgents').doc(docId).set(data);
            print("Document with ID '$docId' copied successfully!");
          } else {
            print("No data found in the document with ID '$docId'!");
          }
        } else {
          print("Document with ID '$docId' does not exist!");
        }
      } catch (e) {
        print("Error copying document with ID '$docId': $e");
      }
    }
  }

  Future<void> copyDocumentWithCategory(
      {required String documentId, required String newDocumentId}) async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    try {
      DocumentSnapshot sitePageDoc =
          await firestore.collection('settings').doc(documentId).get();

      if (!sitePageDoc.exists) {
        print('Document does not exist in settings');
        return;
      }

      Map<String, dynamic> sitePageData =
          sitePageDoc.data() as Map<String, dynamic>;
      List<dynamic> categories = sitePageData['category'] ?? [];

      // Counter for featured categories
      int categoryCounter = 1;

      for (var categoryMap in categories) {
        await Future.forEach(categoryMap.entries,
            (MapEntry<String, dynamic> entry) async {
          String categoryName = entry.key;
          List<dynamic> categoryItems = entry.value;

          // Create a reference for the category document with a sequential ID
          DocumentReference categoryDocRef = firestore
              .collection('pages')
              .doc('agents')
              .collection('instances')
              .doc(newDocumentId)
              .collection('category')
              .doc(
                  categoryCounter.toString()); // Use the counter as document ID

          // Set the category data
          await categoryDocRef.set({
            'categoryType': categoryName,
            'categoryDescription': '',
          });

          // Increment the category counter
          categoryCounter++;

          // Counter for agents
          int agentCounter = 1;

          for (var item in categoryItems) {
            await Future.forEach(item.entries,
                (MapEntry<String, dynamic> agentEntry) async {
              String agentName = agentEntry.key;
              String agentId = agentEntry.value;

              // Use the agent counter as document ID
              await categoryDocRef
                  .collection('agents')
                  .doc(agentCounter.toString())
                  .set({
                'agentName': agentName,
                'agentId': agentId,
              }, SetOptions(merge: true));

              // Increment the agent counter
              agentCounter++;
            });
          }
        });
      }

      print(
          'Document and featured successfully copied with sub-collections and fields!');
    } catch (e) {
      print('Error copying document: $e');
    }
  }

  Future<void> copyDocumentWithFeatured(
      {required String documentId, required String newDocumentId}) async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    try {
      DocumentSnapshot sitePageDoc =
          await firestore.collection('settings').doc(documentId).get();

      if (!sitePageDoc.exists) {
        print('Document does not exist in sitePageAgent');
        return;
      }

      Map<String, dynamic> sitePageData =
          sitePageDoc.data() as Map<String, dynamic>;
      List<dynamic> categories = sitePageData['featured'] ?? [];

      // Counter for featured categories
      int categoryCounter = 1;

      for (var categoryMap in categories) {
        await Future.forEach(categoryMap.entries,
            (MapEntry<String, dynamic> entry) async {
          String categoryName = entry.key;
          List<dynamic> categoryItems = entry.value;

          // Create a reference for the category document with a sequential ID
          DocumentReference categoryDocRef = firestore
              .collection('pages')
              .doc('agents')
              .collection('instances')
              .doc(newDocumentId)
              .collection('featured')
              .doc(
                  categoryCounter.toString()); // Use the counter as document ID

          // Set the category data
          await categoryDocRef.set({
            'featuredType': categoryName,
          });

          // Increment the category counter
          categoryCounter++;

          // Counter for agents
          int agentCounter = 1;

          for (var item in categoryItems) {
            await Future.forEach(item.entries,
                (MapEntry<String, dynamic> agentEntry) async {
              String agentName = agentEntry.key;
              String agentId = agentEntry.value;

              // Use the agent counter as document ID
              await categoryDocRef
                  .collection('agents')
                  .doc(agentCounter.toString())
                  .set({
                'agentName': agentName,
                'agentId': agentId,
              }, SetOptions(merge: true));

              // Increment the agent counter
              agentCounter++;
            });
          }
        });
      }

      print(
          'Document and featured successfully copied with sub-collections and fields!');
    } catch (e) {
      print('Error copying document: $e');
    }
  }

  Future<void> copyDocumentWithTrySaying(
      {required String documentId, required String newDocumentId}) async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    try {
      DocumentSnapshot sitePageDoc =
          await firestore.collection('settings').doc(documentId).get();

      if (!sitePageDoc.exists) {
        print('Document does not exist in sitePageAgent');
        return;
      }

      Map<String, dynamic> sitePageData =
          sitePageDoc.data() as Map<String, dynamic>;
      List<dynamic> trySayingArray = sitePageData['try_saying'] ?? [];
      int agentCounter = 1;
      for (var trySayingMap in trySayingArray) {
        trySayingMap.forEach((agentName, agentId) async {
          await firestore
              .collection('pages')
              .doc('agents')
              .collection('instances')
              .doc(newDocumentId)
              .collection('trySaying')
              .doc(agentCounter.toString())
              .set({
            'agentName': agentName,
            'agentId': agentId,
          }, SetOptions(merge: true));
        });
        agentCounter++;
      }

      print(
          'try_saying items successfully copied with fields: agentName, agentId, and timeStamp!');
    } catch (e) {
      print('Error copying try_saying: $e');
    }
  }
}
