import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';

import 'package:servervanilla2026/data/firebase/user/personal/firebase_prompts.dart';
import 'package:servervanilla2026/domain/models/chats/likedProfile/liked_profile.dart';
import 'package:servervanilla2026/domain/models/chats/systemprompts/system_prompt_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';

class FirebaseUserData {
  static final fireStoreUserCollection = FirebaseFirestore.instance.collection(
    "userData",
  );

  static Future<String> addUser(UserData userInfo) async {
    CollectionReference userData = fireStoreUserCollection;
    return await fireStoreUserCollection.add(userInfo.toMap()).then((
      DocumentReference doc,
    ) async {
      String userDataId = doc.id;
      await fireStoreUserCollection.doc(userDataId).update({
        "userDataId": userDataId,
      });

      return userDataId;
    });
  }

  static Future<SystemPrompt> fetchPromptsForUser({
    required String userDataId,
  }) async {
    try {
      CollectionReference systemPromptsRef = fireStoreUserCollection
          .doc(userDataId)
          .collection('systemPrompts');

      QuerySnapshot querySnapshot = await systemPromptsRef.get();

      String backStory = '';
      String knowledgeBase = '';
      String persona = '';

      for (QueryDocumentSnapshot doc in querySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        String? type = data['type'];
        String? promptText = data['prompt'];

        if (type != null && promptText != null) {
          switch (type) {
            case 'backStory':
              backStory = promptText;
              break;
            case 'knowledgeBase':
              knowledgeBase = promptText;
              break;
            case 'persona':
              persona = promptText;
              break;
          }
        }
      }

      return SystemPrompt(
        backStory: backStory,
        knowledgeBase: knowledgeBase,
        persona: persona,
      );
    } catch (e) {
      return SystemPrompt(backStory: '', knowledgeBase: '', persona: '');
    }
  }

  static Future<void> addSystemPrompt(
    String userDataId,
    String type,
    String prompt,
  ) async {
    try {
      CollectionReference systemPromptsRef = fireStoreUserCollection
          .doc(userDataId)
          .collection('systemPrompts');

      await systemPromptsRef.add({'type': type, 'prompt': prompt});
    } catch (e) {}
  }

  static Future<void> updateSystemPromptByType({
    required String userDataId,
    required String type,
    required String newPrompt,
  }) async {
    try {
      CollectionReference systemPromptsRef = fireStoreUserCollection
          .doc(userDataId)
          .collection('systemPrompts');

      QuerySnapshot querySnapshot = await systemPromptsRef
          .where('type', isEqualTo: type)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        DocumentSnapshot systemPromptDoc = querySnapshot.docs.first;

        await systemPromptsRef.doc(systemPromptDoc.id).update({
          'prompt': newPrompt,
        });
      } else {}
    } catch (e) {}
  }

  static Future<UserData?> getUserNameData(String username) async {
    try {
      QuerySnapshot querySnapshot = await fireStoreUserCollection
          .where("userName", isEqualTo: username)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        var doc = querySnapshot.docs.first;
        return UserData(
          description: doc["description"],
          tagLine: doc["tagLine"],
          userId: doc["userId"],
          userName: doc["userName"],
          userProfilePic: doc["userProfilePic"],
          userDataId: doc["userDataId"],
          timeStamp: doc["timeStamp"],
          userType: doc["userType"],
        );
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  static Future<UserData?> getUserNameAdminData({
    required String userName,
    required String userDataId,
  }) async {
    try {
      QuerySnapshot querySnapshot = await fireStoreUserCollection
          .where("userDataId", isEqualTo: userDataId)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        var doc = querySnapshot.docs.first;
        return UserData(
          description: doc["description"],
          tagLine: doc["tagLine"],
          userId: doc["userId"],
          userName: doc["userName"],
          userProfilePic: doc["userProfilePic"],
          userDataId: doc["userDataId"],
          timeStamp: doc["timeStamp"],
          userType: doc["userType"],
        );
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  static Future<UserData?> getUserDataUsingUserId(String userId) async {
    try {
      QuerySnapshot querySnapshot = await fireStoreUserCollection
          .where("userId", isEqualTo: userId)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        var doc = querySnapshot.docs.first;
        return UserData(
          description: doc["description"],
          tagLine: doc["tagLine"],
          userId: doc["userId"],
          userName: doc["userName"],
          userProfilePic: doc["userProfilePic"],
          userDataId: doc["userDataId"],
          timeStamp: doc["timeStamp"],
          userType: doc["userType"],
        );
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  static Future<Map<String, dynamic>> getCardDetails({
    required String userDataId,
  }) async {
    DocumentSnapshot docSnapshot = await fireStoreUserCollection
        .doc(userDataId)
        .get();

    if (docSnapshot.exists) {
      var doc = docSnapshot.data() as Map<String, dynamic>;
      int totalChats = await NewFirebaseChats.getChatsPageCount(userDataId);
      int totalLikes = await NewFirebaseChats.getTotalLikedProfileCount(
        userDataId,
      );

      return {
        "userProfilePic": doc["userProfilePic"],
        "userDataId": doc["userDataId"],
        "tagLine": doc["tagLine"],
        "userName": doc["userName"],
        "backStory": doc["backStory"],
        "pageId": doc["pageId"],
        "totalLikes": totalLikes,
        "totalChats": totalChats,
      };
    } else {
      return {};
    }
  }

  static Future<Map<String, dynamic>> getTrySayingDetails({
    required String userDataId,
    String language = 'en',
  }) async {
    DocumentSnapshot docSnapshot = await fireStoreUserCollection
        .doc(userDataId)
        .get();

    if (docSnapshot.exists) {
      var doc = docSnapshot.data() as Map<String, dynamic>;
      int totalChats = await NewFirebaseChats.getChatsPageCount(userDataId);
      int totalLikes = await NewFirebaseChats.getTotalLikedProfileCount(
        userDataId,
      );
      List promptList = [];
      List<Map<String, dynamic>> prompts =
          await FirebasePrompts.getUserPagePrompts(
            userDataId: doc["userDataId"],
            language: language,
          );
      for (var data in prompts) {
        if (data.containsKey('prompt')) {
          promptList.add(data['prompt']);
        }
      }
      return {
        "userProfilePic": doc["userProfilePic"],
        "userDataId": doc["userDataId"],
        "tagLine": doc["tagLine"],
        "userName": doc["userName"],
        "backStory": doc["backStory"],
        "pageId": doc["pageId"],
        "totalLikes": totalLikes,
        "totalChats": totalChats,
        "promptsList": promptList,
      };
    } else {
      return {};
    }
  }

  static Future<Map<String, dynamic>> getWhatHomeDetails({
    required String userDataId,
    String language = 'en',
  }) async {
    DocumentSnapshot docSnapshot = await fireStoreUserCollection
        .doc(userDataId)
        .get();

    if (docSnapshot.exists) {
      var doc = docSnapshot.data() as Map<String, dynamic>;
      int totalChats = await NewFirebaseChats.getChatsPageCount(userDataId);
      int totalLikes = await NewFirebaseChats.getTotalLikedProfileCount(
        userDataId,
      );
      List promptList = [];
      List<Map<String, dynamic>> prompts =
          await FirebasePrompts.getUserPagePrompts(
            userDataId: doc["userDataId"],
            language: language,
          );
      for (var data in prompts) {
        if (data.containsKey('prompt')) {
          promptList.add(data['prompt']);
        }
      }
      return {
        "userProfilePic": doc["userProfilePic"],
        "userDataId": doc["userDataId"],
        "tagLine": doc["tagLine"],
        "userName": doc["userName"],
        "backStory": doc["backStory"],
        "pageId": doc["pageId"],
        "totalLikes": totalLikes,
        "totalChats": totalChats,
        "promptsList": promptList,
      };
    } else {
      return {};
    }
  }

  static Future<Map<String, dynamic>> getRoleDetailsbyId({
    required String userDataId,
    required String roleDocumentId,
  }) async {
    DocumentSnapshot docSnapshot = await fireStoreUserCollection
        .doc(userDataId)
        .collection('userRoles')
        .doc(roleDocumentId)
        .get();

    if (docSnapshot.exists) {
      String roleName = docSnapshot['roleName'];
      String roleDescription = docSnapshot['roleDescription'];

      return {'roleName': roleName, 'roleDescription': roleDescription};
    } else {
      return {};
    }
  }

  static Future<Map<String, String>?> getRoleMap({
    required String userDataId,
  }) async {
    try {
      DocumentSnapshot docSnapshot = await fireStoreUserCollection
          .doc(userDataId)
          .collection('roleMap')
          .doc('role_map')
          .get();

      if (docSnapshot.exists) {
        // Assuming 'roleMap' is already a Map<String, String> in Firestore
        Map<String, String>? roleMap = Map<String, String>.from(
          docSnapshot['role_map'],
        );
        return roleMap;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<List<Map<String, dynamic>>?> getUserRoutes({
    required String userDataId,
  }) async {
    try {
      DocumentSnapshot docSnapshot = await fireStoreUserCollection
          .doc(userDataId)
          .collection('userRoutes')
          .doc('user_routes')
          .get();

      if (docSnapshot.exists && docSnapshot.data() != null) {
        List<dynamic>? routesList = docSnapshot['user_routes'];

        List<Map<String, dynamic>> userRoutes = routesList!.map((route) {
          return {
            'page_id': route['page_id']?.toString() ?? '',
            'route': route['route']?.toString() ?? '',
          };
        }).toList();
        return userRoutes;
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  static Future<bool> addUserRoute({
    required String userDataId,
    required String pageId,
    required String route,
  }) async {
    try {
      DocumentReference docRef = fireStoreUserCollection
          .doc(userDataId)
          .collection('userRoutes')
          .doc('user_routes');

      DocumentSnapshot docSnapshot = await docRef.get();
      List<Map<String, dynamic>> updatedRoutes = [];

      if (docSnapshot.exists && docSnapshot.data() != null) {
        List<dynamic>? existingRoutes = docSnapshot['user_routes'];
        updatedRoutes = List<Map<String, dynamic>>.from(existingRoutes!);
      }

      updatedRoutes.add({'page_id': pageId, 'route': route});

      await docRef.set({'user_routes': updatedRoutes}, SetOptions(merge: true));

      return true;
    } catch (e) {
      return false;
    }
  }

  static Future<UserData?> getUserDataUsingDataId(String userDataId) async {
    try {
      DocumentSnapshot docSnapshot = await fireStoreUserCollection
          .doc(userDataId)
          .get();

      if (docSnapshot.exists) {
        var doc = docSnapshot.data() as Map<String, dynamic>;
        return UserData(
          description: doc["description"],
          tagLine: doc["tagLine"],
          userId: doc["userId"],
          userName: doc["userName"],
          userProfilePic: doc["userProfilePic"],
          userDataId: doc["userDataId"],
          timeStamp: doc["timeStamp"],
          userType: doc["userType"],
        );
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  static Future<Map<String, dynamic>> getForYoutDetails({
    required String userDataId,
  }) async {
    DocumentSnapshot docSnapshot = await fireStoreUserCollection
        .doc(userDataId)
        .get();

    if (docSnapshot.exists) {
      var doc = docSnapshot.data() as Map<String, dynamic>;

      return {
        "userProfilePic": doc["userProfilePic"],
        "userDataId": doc["userDataId"],
        "userName": doc["userName"],
        "pageId": doc["pageId"],
      };
    } else {
      return {};
    }
  }

  static Future<List<String>> fetchListUsernames() async {
    try {
      final QuerySnapshot snapshot = await FirebaseFirestore.instance
          .collection('userData')
          .get();

      List<String> usernames = [];

      for (var doc in snapshot.docs) {
        final userData = doc.data() as Map<String, dynamic>;
        if (userData.containsKey('userName')) {
          usernames.add(userData['userName']);
        }
      }

      return usernames;
    } catch (e) {
      return [];
    }
  }

  static Future<UserData?> getUserData(String uid) async {
    try {
      DocumentSnapshot userSnapshot = await fireStoreUserCollection
          .doc(uid)
          .get();

      if (userSnapshot.exists) {
        return UserData(
          description: userSnapshot["description"],
          tagLine: userSnapshot["tagLine"],
          userId: userSnapshot["userId"],
          userName: userSnapshot["userName"],
          userProfilePic: userSnapshot["userProfilePic"],
          userDataId: userSnapshot["userDataId"],
          timeStamp: userSnapshot["timeStamp"],
          userType: userSnapshot["userType"],
        );
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  static Future<UserData?> getUserDataWithUserId({
    required String userDataId,
    required String expectedUserId,
  }) async {
    try {
      QuerySnapshot querySnapshot = await fireStoreUserCollection
          .where('userDataId', isEqualTo: userDataId)
          .where('userId', isEqualTo: expectedUserId)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        DocumentSnapshot userSnapshot = querySnapshot.docs.first;

        return UserData(
          userType: userSnapshot["userType"],
          description: userSnapshot["description"],
          tagLine: userSnapshot["tagLine"],
          userId: userSnapshot["userId"],
          userName: userSnapshot["userName"],
          userProfilePic: userSnapshot["userProfilePic"],
          userDataId: userSnapshot["userDataId"],
          timeStamp: userSnapshot["timeStamp"],
        );
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  static Future<void> updateKnowledgeBase(
    String? userDataId,
    String knowledgeBase,
  ) async {
    return await fireStoreUserCollection.doc(userDataId).update({
      "knowledgeBase": knowledgeBase,
    });
  }

  static Future<void> updatebackStory(String? uid, String backStory) async {
    return await fireStoreUserCollection.doc(uid).update({
      "backStory": backStory,
    });
  }

  static Future<void> updateUserType({
    required String userDataId,
    required String newUserType,
  }) async {
    try {
      await fireStoreUserCollection.doc(userDataId).update({
        'userType': newUserType,
      });
    } catch (e) {
      rethrow;
    }
  }

  static Future<void> updateDescription(String? uid, String description) async {
    return await fireStoreUserCollection.doc(uid).update({
      "description": description,
    });
  }

  static Future<void> updatePersona(String? uid, String description) async {
    return await fireStoreUserCollection.doc(uid).update({
      "persona": description,
    });
  }

  static Future<void> updateTagline(String? uid, String tagLine) async {
    return await fireStoreUserCollection.doc(uid).update({"tagLine": tagLine});
  }

  static Future<void> updateUserName({
    required String userdataId,
    required String userName,
  }) async {
    return await fireStoreUserCollection.doc(userdataId).update({
      "userName": userName,
    });
  }

  static Future<bool> isFollowing({
    required String userDataId,
    required String followingUserDataId,
  }) async {
    try {
      DocumentSnapshot documentSnapshot = await fireStoreUserCollection
          .doc(userDataId)
          .collection("following")
          .doc(followingUserDataId)
          .get();
      return documentSnapshot.exists;
    } catch (e) {
      return false;
    }
  }

  static Future<void> followUser({
    required String followingUserDataId,
    required String myUserDataId,
  }) async {
    CollectionReference userData = fireStoreUserCollection;
    await userData
        .doc(myUserDataId)
        .collection("following")
        .doc(followingUserDataId)
        .set({
          "followingId": followingUserDataId,
          "timeStamp": Timestamp.now(),
        });

    await userData
        .doc(followingUserDataId)
        .collection("followers")
        .doc(myUserDataId)
        .set({"followersId": myUserDataId, "timeStamp": Timestamp.now()});
  }

  static Future<void> unfollowUser({
    required String followingUserDataId,
    required String myUserDataId,
  }) async {
    CollectionReference userData = FirebaseFirestore.instance.collection(
      "userData",
    );

    await userData
        .doc(myUserDataId)
        .collection("following")
        .doc(followingUserDataId)
        .delete();

    await userData
        .doc(followingUserDataId)
        .collection("followers")
        .doc(myUserDataId)
        .delete();
  }

  static Future<void> rateResponse(
    String userId,
    String chatId,
    double stars,
  ) async {
    DocumentReference userDocRef = fireStoreUserCollection.doc(userId);
    await userDocRef.collection('likedChats').doc(chatId).set({
      "chatId": chatId,
      "stars": stars,
    });
  }

  static Future<void> likedProfile({
    required String userDataId,
    required bool superLiked,
    required bool liked,
    required bool disLiked,
    required String otherUserDataId,
  }) async {
    DocumentReference userDocRef = fireStoreUserCollection.doc(userDataId);
    await userDocRef
        .collection('likedProfile')
        .doc(otherUserDataId)
        .set(
          LikedProfile(
            userDataId: otherUserDataId,
            superLiked: superLiked,
            liked: liked,
            disLiked: disLiked,
          ).toMap(),
        );

    DocumentReference otherUserDocRef = fireStoreUserCollection.doc(
      otherUserDataId,
    );
    await otherUserDocRef
        .collection('otherslikedProfile')
        .doc(userDataId)
        .set(
          LikedProfile(
            userDataId: userDataId,
            superLiked: superLiked,
            liked: liked,
            disLiked: disLiked,
          ).toMap(),
        );
  }

  static Future<Map<String, bool>> getLikedStatus({
    required String myUserDataId,
    required String otherUserDataId,
  }) async {
    try {
      DocumentSnapshot likedProfileSnapshot = await FirebaseFirestore.instance
          .collection('userData')
          .doc(myUserDataId)
          .collection('likedProfile')
          .doc(otherUserDataId)
          .get();

      if (likedProfileSnapshot.exists) {
        Map<String, dynamic> data =
            likedProfileSnapshot.data() as Map<String, dynamic>;
        return {
          'superLiked': data['superLiked'] ?? false,
          'liked': data['liked'] ?? false,
          'disLiked': data['disLiked'] ?? false,
        };
      } else {
        return {'superLiked': false, 'liked': false, 'disLiked': false};
      }
    } catch (e) {
      return {'superLiked': false, 'liked': false, 'disLiked': false};
    }
  }

  static Future<void> updateUserProfile({
    required String userDataId,
    required String userProfileLink,
  }) async {
    return await fireStoreUserCollection.doc(userDataId).update({
      "userProfilePic": userProfileLink,
    });
  }

  static Future<List<Map<String, dynamic>>> getAllUserData() async {
    QuerySnapshot querySnapshot = await FirebaseFirestore.instance
        .collection('userData')
        .get();
    List<Map<String, dynamic>> usersList = querySnapshot.docs
        .map((doc) => doc.data() as Map<String, dynamic>)
        .toList();
    return usersList;
  }

  static Future<List<Map<String, dynamic>>> fetchUserRoles({
    required String userDataId,
  }) async {
    try {
      List<Map<String, dynamic>> userRoles = [];

      QuerySnapshot snapshot = await fireStoreUserCollection
          .doc(userDataId)
          .collection('userRoles')
          .get();

      // Extract document references and sort them numerically
      List<QueryDocumentSnapshot> sortedDocs = snapshot.docs.toList()
        ..sort((a, b) {
          int numA = int.tryParse(a.id.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
          int numB = int.tryParse(b.id.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
          return numA.compareTo(numB);
        });

      // Process sorted documents
      for (var doc in sortedDocs) {
        userRoles.add({
          'roleName': doc['roleName'] ?? "",
          'roleDescription': doc['roleDescription'] ?? "",
          'posts': doc['posts'] ?? [],
          'timeStamp': doc['timeStamp'],
        });
      }

      return userRoles;
    } catch (e) {
      return [];
    }
  }

  static Future<String?> fetchUserServicesWithNames(String userDataId) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      // Fetch user_services document
      DocumentSnapshot userServicesDoc = await firestore
          .collection("userData")
          .doc(userDataId)
          .collection("userServices")
          .doc("user_services")
          .get();

      if (!userServicesDoc.exists) {
        return null;
      }

      Map<String, dynamic> userData =
          userServicesDoc.data() as Map<String, dynamic>;

      String servicesCollection = userData['services_collection'];
      List<dynamic> serviceIds = userData['services_list'];
      String serviceDescription = userData['service_description'];

      List<String> serviceNames = [];

      // Fetch all service names in parallel using Future.wait
      List<Future<DocumentSnapshot>> serviceQueries = serviceIds.map((
        serviceId,
      ) {
        return firestore.collection(servicesCollection).doc(serviceId).get();
      }).toList();

      List<DocumentSnapshot> serviceDocs = await Future.wait(serviceQueries);

      for (var doc in serviceDocs) {
        if (doc.exists) {
          Map<String, dynamic> serviceData = doc.data() as Map<String, dynamic>;
          if (serviceData.containsKey('service_name')) {
            serviceNames.add(serviceData['service_name']);
          }
        }
      }

      // Append services list to the description
      String updatedDescription =
          "$serviceDescription\n\nServices List:\n- ${serviceNames.join("\n- ")}";

      return updatedDescription;
    } catch (e) {
      return null;
    }
  }

  static Future<String?> fetchUserProductsWithNames(String userDataId) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      // Fetch user_products document
      DocumentSnapshot userProductsDoc = await firestore
          .collection("userData")
          .doc(userDataId)
          .collection("userProducts")
          .doc("user_products")
          .get();

      if (!userProductsDoc.exists) {
        return null;
      }

      Map<String, dynamic> userData =
          userProductsDoc.data() as Map<String, dynamic>;

      String productsCollection = userData['products_collection'] ?? "";
      List<dynamic>? productIds = userData['products_list'];
      String productDescription = userData['products_description'] ?? "";

      List<String> productNames = [];

      if (productIds != null && productIds.isNotEmpty) {
        List<Future<DocumentSnapshot>> productQueries = productIds.map((
          productId,
        ) {
          return firestore.collection(productsCollection).doc(productId).get();
        }).toList();

        List<DocumentSnapshot> productDocs = await Future.wait(productQueries);

        for (var doc in productDocs) {
          if (doc.exists) {
            Map<String, dynamic> productData =
                doc.data() as Map<String, dynamic>;
            if (productData.containsKey('product_name')) {
              productNames.add(productData['product_name']);
            }
          }
        }
      } else {
        QuerySnapshot allProductsSnapshot = await FirebaseFirestore.instance
            .collection(productsCollection)
            .get();

        for (var doc in allProductsSnapshot.docs) {
          Map<String, dynamic> productData = doc.data() as Map<String, dynamic>;
          String categoryName =
              productData['category_name'] ?? "Unknown Product";
          String categoryId = productData['category_id'] ?? "Unknown Category";
          productNames.add("$categoryName (Category ID: $categoryId)");
        }
      }

      String updatedDescription =
          "$productDescription\n\nCategory List:\n- ${productNames.join("\n- ")}";

      return updatedDescription;
    } catch (e) {
      return null;
    }
  }

  static Future<String?> fetchUserProductsCollectionName(
    String userDataId,
  ) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      DocumentSnapshot userProductsDoc = await firestore
          .collection("userData")
          .doc(userDataId)
          .collection("userProducts")
          .doc("user_products")
          .get();

      if (!userProductsDoc.exists) {
        return null;
      }

      Map<String, dynamic> userData =
          userProductsDoc.data() as Map<String, dynamic>;

      return userData['products_collection'] as String?;
    } catch (e) {
      return null;
    }
  }

  static Future<Map<String, dynamic>> fetchUserServicesCollection(
    String userDataId,
  ) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      DocumentSnapshot userServicesDoc = await firestore
          .collection("userData")
          .doc(userDataId)
          .collection("userServices")
          .doc("user_services")
          .get();

      if (!userServicesDoc.exists) {
        print("User services not found.");
        return {};
      }

      Map<String, dynamic> userData =
          userServicesDoc.data() as Map<String, dynamic>;

      String? selectedServiceCollection =
          userData['services_collection'] as String?;
      List<String> servicesList =
          (userData['services_list'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [];
      String? serviceDescription = userData['service_description'] as String?;

      print("User services fetched successfully!");

      return {
        'services_collection': selectedServiceCollection,
        'service_description': serviceDescription,
        'services_list': servicesList,
      };
    } catch (e) {
      print("Error fetching user services: $e");
      return {};
    }
  }

  static Future<Map<String, dynamic>> fetchUserProductsCollection(
    String userDataId,
  ) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      DocumentSnapshot userProductsDoc = await firestore
          .collection("userData")
          .doc(userDataId)
          .collection("userProducts")
          .doc("user_products")
          .get();

      if (!userProductsDoc.exists) {
        print("User Products not found.");
        return {};
      }

      Map<String, dynamic> userData =
          userProductsDoc.data() as Map<String, dynamic>;

      String? selectedProductCollection =
          userData['products_collection'] as String?;

      String? productDescription = userData['products_description'] as String?;

      print("User Products fetched successfully!");

      return {
        'products_collection': selectedProductCollection,
        'products_description': productDescription,
      };
    } catch (e) {
      print("Error fetching user Products: $e");
      return {};
    }
  }

  static Future<List<Map<String, dynamic>>> fetchMasterProductsCategories(
    String masterCollection,
  ) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      QuerySnapshot masterCategoryQuery = await firestore
          .collection(masterCollection)
          .get();

      return masterCategoryQuery.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        return {
          'category_id': doc.id,
          'category_name': data['category_name'] ?? 'Unknown Service',
        };
      }).toList();
    } catch (e) {
      print("Error fetching master category: $e");
      return [];
    }
  }

  static Future<List<String>> fetchUserProductIds(String userDataId) async {
    List<String> productIds = [];

    try {
      CollectionReference userProductsRef = FirebaseFirestore.instance
          .collection("userData")
          .doc(userDataId)
          .collection("userProducts");

      QuerySnapshot snapshot = await userProductsRef.get();

      for (var doc in snapshot.docs) {
        if (doc.id != "user_products") {
          productIds.add(doc.id);
        }
      }
    } catch (e) {
      print("Error fetching user product IDs: $e");
    }

    return productIds;
  }

  static Future<Map<String, Map<String, dynamic>>>
  fetchUserCategoriesWithProducts(
    String userDataId,
    String categoryCollection,
  ) async {
    Map<String, Map<String, dynamic>> userCategories = {};

    try {
      List<String> categoryIds = await fetchUserProductIds(userDataId);

      for (String categoryId in categoryIds) {
        DocumentSnapshot categoryDoc = await FirebaseFirestore.instance
            .collection(categoryCollection)
            .doc(categoryId)
            .get();

        String categoryName = categoryDoc.exists
            ? categoryDoc["category_name"] ?? "Unknown Category"
            : "Unknown Category";

        List<Map<String, String>> products = [];
        QuerySnapshot userProductsSnapshot = await FirebaseFirestore.instance
            .collection("userData")
            .doc(userDataId)
            .collection("userProducts")
            .doc(categoryId)
            .collection("products")
            .get();

        for (var productDoc in userProductsSnapshot.docs) {
          String productId = productDoc.id;

          DocumentSnapshot productData = await FirebaseFirestore.instance
              .collection(categoryCollection)
              .doc(categoryId)
              .collection("products")
              .doc(productId)
              .get();

          if (productData.exists) {
            products.add({
              "product_id": productId,
              "product_name": productData["product_name"] ?? "Unnamed Product",
              "product_image": productData["product_image"] ?? "",
            });
          }
        }

        userCategories[categoryId] = {
          "category_name": categoryName,
          "products": products,
        };
      }
    } catch (e) {
      print("Error fetching user categories with products: $e");
    }

    return userCategories;
  }

  static Future<List<Map<String, dynamic>>> fetchMasterCategoryProductsList({
    required String masterCollection,
    required String categoryName,
  }) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      CollectionReference productsRef = firestore
          .collection(masterCollection)
          .doc(categoryName)
          .collection("products");

      QuerySnapshot productsQuery = await productsRef.get();

      if (productsQuery.docs.isEmpty) {
        print("No products found in $categoryName.");
        return [];
      }

      return productsQuery.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        return {
          'product_id': doc.id,
          'product_name': data['product_name'] ?? 'Unknown Product',
          'product_image': data['product_image'] ?? '',
        };
      }).toList();
    } catch (e) {
      print("Error fetching master products: $e");
      return [];
    }
  }

  static Future<List<Map<String, dynamic>>> fetchMasterServices(
    String masterCollection,
  ) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      QuerySnapshot masterServicesQuery = await firestore
          .collection(masterCollection)
          .get();

      return masterServicesQuery.docs.map((doc) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        return {
          'service_id': doc.id,
          'service_name': data['service_name'] ?? 'Unknown Service',
        };
      }).toList();
    } catch (e) {
      print("Error fetching master services: $e");
      return [];
    }
  }

  static Future<List<Map<String, dynamic>>> findUserRolesByPostPosition({
    required int postPosition,
    required String userDataId,
  }) async {
    List<Map<String, dynamic>> matchingRoles = [];

    try {
      QuerySnapshot rolesSnapshot = await FirebaseFirestore.instance
          .collection('userData')
          .doc(userDataId)
          .collection('userRoles')
          .get();

      for (var doc in rolesSnapshot.docs) {
        List<dynamic> posts = doc['posts'] ?? [];

        if (posts.contains(postPosition)) {
          matchingRoles.add(doc.data() as Map<String, dynamic>);
        }
      }
    } catch (e) {}

    return matchingRoles;
  }

  static Future<void> createUserDataRoles({
    required String userDataId,
    required String roleName,
    required String roleDescription,
  }) async {
    try {
      var userRef = fireStoreUserCollection.doc(userDataId);

      var userDoc = await userRef.get();
      if (!userDoc.exists) {
        return;
      }

      var userRolesRef = userRef.collection('userRoles');

      var bossDocRef = await userRolesRef.add({
        'roleName': roleName,
        'roleDescription': roleDescription,
        'roleId': '',
      });

      await bossDocRef.update({'roleId': bossDocRef.id});
    } catch (e) {}
  }

  Future<void> cleanUserDataCollection() async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    QuerySnapshot userDataSnapshot = await firestore
        .collection('userData')
        .get();

    for (QueryDocumentSnapshot doc in userDataSnapshot.docs) {
      Map<String, dynamic>? docData = doc.data() as Map<String, dynamic>?;

      if (docData == null ||
          !docData.containsKey('userId') ||
          docData['userId'].toString().trim().isEmpty) {
        continue;
      }

      String userId = docData['userId'].toString().trim();

      DocumentSnapshot userDoc = await firestore
          .collection('users')
          .doc(userId)
          .get();

      if (!userDoc.exists) {
        await FirebaseUserData.deleteUserDataSubcollection(
          subcollectionName: "systemPrompts",
          userDataId: doc.id,
        );
        await FirebaseUserData.deleteUserDataSubcollection(
          subcollectionName: "prompts",
          userDataId: doc.id,
        );
        await FirebaseUserData.deleteUserDataSubcollection(
          subcollectionName: "posts",
          userDataId: doc.id,
        );

        // Delete the userData document
        await firestore.collection('userData').doc(doc.id).delete();
      }
    }
  }

  Future<void> updateUserProfilePics() async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    QuerySnapshot userDataSnapshot = await firestore
        .collection('userData')
        .get();

    for (QueryDocumentSnapshot doc in userDataSnapshot.docs) {
      Map<String, dynamic>? docData = doc.data() as Map<String, dynamic>?;

      if (docData == null || !docData.containsKey('userProfilePic')) {
        continue;
      }

      String userProfilePic = docData['userProfilePic'].toString().trim();

      // Check if userProfilePic does not contain 'sutras'
      String defaultProfilePicUrl =
          "https://firebasestorage.googleapis.com/v0/b/sutrasworld.firebasestorage.app/o/assets%2Fdefault.jpg?alt=media&token=32c3951d-bfc5-4953-a705-b5f86eab7948";
      if (!userProfilePic.contains("sutras")) {
        if (docData.containsKey('userType')) {
          if (docData['userType'].toString() == "system") {
            defaultProfilePicUrl =
                "https://firebasestorage.googleapis.com/v0/b/sutrasworld.firebasestorage.app/o/assets%2Fdefault.jpg?alt=media&token=32c3951d-bfc5-4953-a705-b5f86eab7948";
          }

          if (docData['userType'].toString() == "person") {
            defaultProfilePicUrl =
                "https://firebasestorage.googleapis.com/v0/b/sutrasworld.firebasestorage.app/o/assets%2Fdefault_user.jpg?alt=media&token=56fd92ea-cd3e-4c90-98ed-a61e043f90ab";
          }
        } else {}

        await firestore.collection('userData').doc(doc.id).update({
          'userProfilePic': defaultProfilePicUrl,
        });
      }
    }
  }

  static Future<void> deleteUserDataSubcollection({
    required String userDataId,
    required String subcollectionName,
  }) async {
    try {
      CollectionReference subcollectionRef = fireStoreUserCollection
          .doc(userDataId)
          .collection(subcollectionName);

      QuerySnapshot snapshot = await subcollectionRef.get();

      for (DocumentSnapshot doc in snapshot.docs) {
        await doc.reference.delete();
      }

      await FirebaseFirestore.instance
          .collection('userData')
          .doc(userDataId)
          .collection(subcollectionName)
          .parent
          ?.delete();
    } catch (e) {}
  }

  static Future<void> deleteUserDataCollection({
    required String userDataId,
  }) async {
    return await fireStoreUserCollection.doc(userDataId).delete();
  }

  static Future<void> updateUserIdInUserData({
    required String oldDocId,
    required String newDocId,
  }) async {
    final firestore = FirebaseFirestore.instance;

    try {
      final userDataCollection = firestore.collection('userData');

      final querySnapshot = await userDataCollection
          .where('userId', isEqualTo: oldDocId)
          .get();

      if (querySnapshot.docs.isEmpty) {
        return;
      }

      final batch = firestore.batch();
      for (final doc in querySnapshot.docs) {
        final docRef = doc.reference;
        batch.update(docRef, {'userId': newDocId});
      }

      await batch.commit();
    } catch (e) {}
  }

  static Future<void> updateUserIdWithUserDataIdInUserData({
    required String newDocId,
    required String userDataId,
  }) async {
    final firestore = FirebaseFirestore.instance;

    try {
      final userDataDocRef = firestore.collection('userData').doc(userDataId);

      final docSnapshot = await userDataDocRef.get();

      if (!docSnapshot.exists) {
        return;
      }

      await userDataDocRef.update({'userId': newDocId});
    } catch (e) {}
  }

  static Future<String> getDocIdByUserNameAndUserId({
    required String userName,
    required String userId,
  }) async {
    try {
      final CollectionReference userData = fireStoreUserCollection;

      final QuerySnapshot querySnapshot = await userData
          .where('userName', isEqualTo: userName)
          .where('userId', isEqualTo: userId)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        return querySnapshot.docs.first.id;
      } else {
        return "";
      }
    } catch (e) {
      return "";
    }
  }

  static Future<Map<String, dynamic>?> getDocByUserNameAndUserId({
    required String userName,
    required String userId,
  }) async {
    try {
      final CollectionReference userData = fireStoreUserCollection;

      final QuerySnapshot querySnapshot = await userData
          .where('userName', isEqualTo: userName)
          .where('userDataId', isEqualTo: userId)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        return querySnapshot.docs.first.data() as Map<String, dynamic>;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  static Future<bool> doesUserDataDocumentExist(String docID) async {
    try {
      CollectionReference collection = fireStoreUserCollection;

      DocumentSnapshot docSnapshot = await collection.doc(docID).get();

      return docSnapshot.exists;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> doesUserIdInUserDataExist({
    required String userId,
  }) async {
    try {
      final collection = FirebaseFirestore.instance.collection('userData');

      final querySnapshot = await collection
          .where('userId', isEqualTo: userId)
          .limit(1)
          .get();

      return querySnapshot.docs.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  static Future<List<Map<String, dynamic>>> getAllUserDataCheck() async {
    try {
      CollectionReference userDataCollection = FirebaseFirestore.instance
          .collection('userData');

      QuerySnapshot querySnapshot = await userDataCollection.get();

      List<Map<String, dynamic>> userDataList = [];

      for (QueryDocumentSnapshot document in querySnapshot.docs) {
        Map<String, dynamic> data = document.data() as Map<String, dynamic>;

        userDataList.add({
          'userDataId': data['userDataId'],
          'userName': data['userName'],
          'userId': data['userId'],
        });
      }

      return userDataList;
    } catch (e) {
      return [];
    }
  }

  static Future<String> checkUserDataUseNameExists({
    required String userName,
  }) async {
    try {
      QuerySnapshot querySnapshot = await fireStoreUserCollection
          .where('userName', isEqualTo: userName)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        String userDataId = querySnapshot.docs.first.get('userDataId');

        return userDataId;
      } else {
        return '';
      }
    } catch (e) {
      return '';
    }
  }

  static Future<String> checkUserDataUserNameExists(String userName) async {
    try {
      QuerySnapshot querySnapshot = await fireStoreUserCollection
          .where('userName', isEqualTo: userName)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        String userId = querySnapshot.docs.first.get('userId');

        return 'Yes\nThe UserName exists with the \nUserId: $userId';
      } else {
        return 'No,\nUserName does not exist';
      }
    } catch (e) {
      return 'An error occurred: $e';
    }
  }

  static Future<String> checkUserDataIdExists(String userName) async {
    try {
      QuerySnapshot querySnapshot = await fireStoreUserCollection
          .where('userDataId', isEqualTo: userName)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        String userId = querySnapshot.docs.first.get('userId');

        return 'Yes\nThe UserName exists with the \nUserId: $userId';
      } else {
        return 'No,\nUserName does not exist';
      }
    } catch (e) {
      return 'An error occurred: $e';
    }
  }

  static Future<String?> getUserNameUsingUserDataId(String userDataId) async {
    try {
      DocumentSnapshot docSnapshot = await fireStoreUserCollection
          .doc(userDataId)
          .get();

      if (docSnapshot.exists) {
        var doc = docSnapshot.data() as Map<String, dynamic>;
        return doc["userName"] as String?;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  static Future<void> addSystemPromptsToAllUsers() async {
    CollectionReference userDataRef = FirebaseFirestore.instance.collection(
      'userData',
    );

    QuerySnapshot userDataSnapshot = await userDataRef.get();

    for (var userDoc in userDataSnapshot.docs) {
      String userId = userDoc.id;

      Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;

      String? backStory = userData['backStory'];
      String? knowledgeBase = userData['knowledgeBase'];
      String? persona = userData['persona'];

      if (backStory == null || backStory.isEmpty) {
        backStory =
            "I am a normal person looking for answers to my questions. Also looking to find best fit goods and services for my needs.";
      }

      CollectionReference systemPromptsRef = userDataRef
          .doc(userId)
          .collection('systemPrompts');

      try {
        await systemPromptsRef.add({'type': 'backStory', 'prompt': backStory});
      } catch (e) {}

      try {
        if (knowledgeBase != null && knowledgeBase.isNotEmpty) {
          await systemPromptsRef.add({
            'type': 'knowledgeBase',
            'prompt': knowledgeBase,
          });
        }
      } catch (e) {}

      try {
        if (persona != null && persona.isNotEmpty) {
          await systemPromptsRef.add({'type': 'persona', 'prompt': persona});
        }
      } catch (e) {}
    }
  }

  static Future<void> removeFieldsFromAllUsers() async {
    CollectionReference userData = fireStoreUserCollection;

    try {
      QuerySnapshot querySnapshot = await userData.get();

      for (var doc in querySnapshot.docs) {
        await userData.doc(doc.id).update({
          'backStory': FieldValue.delete(),
          'knowledgeBase': FieldValue.delete(),
          'persona': FieldValue.delete(),
        });
      }
    } catch (e) {}
  }

  static Stream<List<Map<String, dynamic>>> getAllUserDataStream() {
    return fireStoreUserCollection.snapshots().map((querySnapshot) {
      return querySnapshot.docs.map((doc) => doc.data()).toList();
    });
  }

  static Stream<List<Map<String, dynamic>>> getMyUserDataStream(
    List<String> userDataIds,
  ) {
    try {
      if (userDataIds.isEmpty) {
        return Stream.value([]);
      }

      return fireStoreUserCollection
          .where("userDataId", whereIn: userDataIds)
          .snapshots()
          .handleError((error, stackTrace) {})
          .map((querySnapshot) {
            if (querySnapshot.docs.isEmpty) {
              return [];
            }

            return querySnapshot.docs.map((doc) => doc.data()).toList();
          });
    } catch (e) {
      return Stream.value([]);
    }
  }

  Future<void> updatePromptsForSystemUsers() async {
    try {
      List<String> systemUserIds = await getSystemUserIds();
      CollectionReference userData = FirebaseFirestore.instance.collection(
        'userData',
      );

      int totalUsers = systemUserIds.length;
      int processedUsers = 0;

      for (String userId in systemUserIds) {
        DocumentSnapshot userDocSnapshot = await userData.doc(userId).get();

        if (userDocSnapshot.exists) {
          CollectionReference systemPrompts = userData
              .doc(userId)
              .collection('systemPrompts');
          QuerySnapshot systemPromptsSnapshot = await systemPrompts.get();

          for (var promptDoc in systemPromptsSnapshot.docs) {
            String currentPrompt = promptDoc['prompt'];

            if (currentPrompt ==
                'I am a normal person looking for answers to my questions. Also looking to find best fit goods and services for my needs.') {
              await systemPrompts.doc(promptDoc.id).update({
                'prompt':
                    'Please take in all that the user is intending to ask without providing a direct answer. Instead, probe them with questions to help clarify their intentions, and explore what would satisfy their curiosity or resolve their question. Help them formulate what they are saying, into questions. End the conversation when they have asked the questions. Summarize the questions in the end. Also, consider how quickly they need the response and ask them about the timeline for receiving it. Say you will definitely get back in that time or even earlier. The user should come back to the conversation and the answer would be there.',
              });
            }
          }
          processedUsers++;
        } else {}
      }
    } catch (e) {}
  }

  Future<List<String>> getSystemUserIds() async {
    List<String> systemUserIds = [];

    try {
      CollectionReference userDetails = FirebaseFirestore.instance.collection(
        'userDetails',
      );

      QuerySnapshot querySnapshot = await userDetails
          .where('userType', isEqualTo: 'system')
          .get();

      for (var doc in querySnapshot.docs) {
        systemUserIds.add(doc.id);
      }
    } catch (e) {}

    return systemUserIds;
  }

  Future<List<String>> getPersonUserIds() async {
    List<String> systemUserIds = [];

    try {
      CollectionReference userDetails = FirebaseFirestore.instance.collection(
        'userDetails',
      );

      QuerySnapshot querySnapshot = await userDetails
          .where('userType', isEqualTo: 'person')
          .get();

      for (var doc in querySnapshot.docs) {
        systemUserIds.add(doc.id);
      }
    } catch (e) {}

    return systemUserIds;
  }

  Future<int> updateEmptyUserProfilePics({
    required List<String> personIds,
    required String newProfilePicUrl,
  }) async {
    int remainingCount = 0;
    CollectionReference userCollection = fireStoreUserCollection;

    for (String documentId in personIds) {
      try {
        DocumentSnapshot documentSnapshot = await userCollection
            .doc(documentId)
            .get();

        if (documentSnapshot.exists) {
          Map<String, dynamic>? data =
              documentSnapshot.data() as Map<String, dynamic>?;

          String? currentProfilePic = data?['userProfilePic'] as String?;

          if (currentProfilePic == null || currentProfilePic.isEmpty) {
            await userCollection.doc(documentId).update({
              'userProfilePic': newProfilePicUrl,
            });
          } else {
            remainingCount++;
          }
        } else {}
      } catch (e) {}
    }

    return remainingCount;
  }

  Future<void> removePageAndHomePageId(String userId) async {
    try {
      DocumentReference userDoc = FirebaseFirestore.instance
          .collection('userData')
          .doc(userId);

      await userDoc.update({
        'pageId': FieldValue.delete(),
        'homePageId': FieldValue.delete(),
      });
    } catch (e) {}
  }

  Future<void> removePageAndHomePageIdFromAll() async {
    try {
      CollectionReference userData = FirebaseFirestore.instance.collection(
        'userData',
      );

      QuerySnapshot pageIdSnapshot = await userData
          .where('pageId', isNotEqualTo: null)
          .get();

      QuerySnapshot homePageIdSnapshot = await userData
          .where('homePageId', isNotEqualTo: null)
          .get();

      List<QueryDocumentSnapshot> allDocuments = [
        ...pageIdSnapshot.docs,
        ...homePageIdSnapshot.docs,
      ];

      Set<String> processedDocumentIds = {};

      int totalDocs = allDocuments.length;
      int processedCount = 0;

      for (var doc in allDocuments) {
        if (processedDocumentIds.contains(doc.id)) {
          continue;
        }

        await userData.doc(doc.id).update({
          'pageId': FieldValue.delete(),
          'homePageId': FieldValue.delete(),
        });

        processedDocumentIds.add(doc.id);

        processedCount++;
      }
    } catch (e) {}
  }

  Future<void> addCheckSystemPromptsToAllUsers() async {
    CollectionReference userDataRef = FirebaseFirestore.instance.collection(
      'userData',
    );

    QuerySnapshot userDataSnapshot = await userDataRef.get();

    int processedCount = 0;
    int totalUsers = userDataSnapshot.docs.length;

    for (var userDoc in userDataSnapshot.docs) {
      String userId = userDoc.id;
      processedCount++;

      Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;

      String? backStory = userData['backStory'];
      String? knowledgeBase = userData['knowledgeBase'];
      String? persona = userData['persona'];

      if (backStory == null || backStory.isEmpty) {
        backStory =
            "I am a normal person looking for answers to my questions. Also looking to find best fit goods and services for my needs.";
      }

      CollectionReference systemPromptsRef = userDataRef
          .doc(userId)
          .collection('systemPrompts');

      // Check if a backStory already exists for this user
      QuerySnapshot backStorySnapshot = await systemPromptsRef
          .where('type', isEqualTo: 'backStory')
          .get();

      if (backStorySnapshot.docs.isEmpty) {
        try {
          await systemPromptsRef.add({
            'type': 'backStory',
            'prompt': backStory,
          });
        } catch (e) {}
      } else {}

      // Check if a knowledgeBase already exists for this user
      QuerySnapshot knowledgeBaseSnapshot = await systemPromptsRef
          .where('type', isEqualTo: 'knowledgeBase')
          .get();

      if (knowledgeBaseSnapshot.docs.isEmpty) {
        try {
          if (knowledgeBase != null && knowledgeBase.isNotEmpty) {
            await systemPromptsRef.add({
              'type': 'knowledgeBase',
              'prompt': knowledgeBase,
            });
          }
        } catch (e) {}
      } else {}

      try {
        if (persona != null && persona.isNotEmpty) {
          await systemPromptsRef.add({'type': 'persona', 'prompt': persona});
        }
      } catch (e) {}

      // Show progress for how many users have been processed
    }
  }

  Future<void> addSystemPromptsForUser(String userId) async {
    CollectionReference userDataRef = FirebaseFirestore.instance.collection(
      'userData',
    );

    // Get the specific user document by userId
    DocumentSnapshot userDoc = await userDataRef.doc(userId).get();

    if (!userDoc.exists) {
      return;
    }

    Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;

    String? backStory = userData['backStory'];
    String? knowledgeBase = userData['knowledgeBase'];
    String? persona = userData['persona'];

    if (backStory == null || backStory.isEmpty) {
      backStory =
          "I am a normal person looking for answers to my questions. Also looking to find best fit goods and services for my needs.";
    }

    CollectionReference systemPromptsRef = userDataRef
        .doc(userId)
        .collection('systemPrompts');

    // Check if a backStory already exists for this user
    QuerySnapshot backStorySnapshot = await systemPromptsRef
        .where('type', isEqualTo: 'backStory')
        .get();

    if (backStorySnapshot.docs.isEmpty) {
      try {
        await systemPromptsRef.add({'type': 'backStory', 'prompt': backStory});
      } catch (e) {}
    } else {}

    // Check if a knowledgeBase already exists for this user
    QuerySnapshot knowledgeBaseSnapshot = await systemPromptsRef
        .where('type', isEqualTo: 'knowledgeBase')
        .get();

    if (knowledgeBaseSnapshot.docs.isEmpty) {
      try {
        if (knowledgeBase != null && knowledgeBase.isNotEmpty) {
          await systemPromptsRef.add({
            'type': 'knowledgeBase',
            'prompt': knowledgeBase,
          });
        }
      } catch (e) {}
    } else {}

    try {
      if (persona != null && persona.isNotEmpty) {
        await systemPromptsRef.add({'type': 'persona', 'prompt': persona});
      }
    } catch (e) {}
  }

  static Future<List<String>> getFollowersDocumentIds({
    required String userDataDocId,
  }) async {
    try {
      CollectionReference followersCollection = FirebaseFirestore.instance
          .collection('userData')
          .doc(userDataDocId)
          .collection('followers');

      QuerySnapshot querySnapshot = await followersCollection.get();

      List<String> documentIds = querySnapshot.docs
          .map((doc) => doc.id)
          .toList();

      return documentIds;
    } catch (e) {
      return [];
    }
  }

  static Future<Map<String, dynamic>> getPromptsTrySayingDetails({
    required String userDataId,
    required List<String> promptsIds,
    String language = 'en',
  }) async {
    try {
      DocumentSnapshot docSnapshot = await fireStoreUserCollection
          .doc(userDataId)
          .get();

      if (docSnapshot.exists) {
        var doc = docSnapshot.data() as Map<String, dynamic>;

        int totalChats = await NewFirebaseChats.getChatsPageCount(userDataId);
        int totalLikes = await NewFirebaseChats.getTotalLikedProfileCount(
          userDataId,
        );

        List<Map<String, dynamic>> promptsList = [];

        List promptList = await FirebasePrompts.getUserPagePrompts(
          language: language,
          userDataId: doc["userDataId"],
        );

        for (var data in promptList) {
          if (promptsIds.contains(data['promptsId'])) {
            promptsList.add({
              'promptsId': data['promptsId'],
              'prompt': data['prompt'],
              // 'position': data['position'],
              'userDataId': doc["userDataId"],
            });
          }
        }

        return {
          "userProfilePic": doc["userProfilePic"] ?? '',
          "userDataId": doc["userDataId"] ?? '',
          "tagLine": doc["tagLine"] ?? '',
          "userName": doc["userName"] ?? '',
          "totalLikes": totalLikes,
          "totalChats": totalChats,
          "promptsList": promptsList,
        };
      } else {
        return {};
      }
    } catch (e) {
      return {};
    }
  }

  Future<void> updateProfilePic(String userId) async {
    try {
      final userDocRef = FirebaseFirestore.instance
          .collection('userData')
          .doc(userId);

      DocumentSnapshot userDoc = await userDocRef.get();

      if (userDoc.exists) {
        String currentProfilePic = userDoc['userProfilePic'];
        String newProfilePic;

        if (currentProfilePic ==
            'https://firebasestorage.googleapis.com/v0/b/vanillainternet2025.appspot.com/o/assets%2Fprofile3.jpg?alt=media&token=f4b3808b-3291-4ab3-9a49-6426def11df9') {
          newProfilePic =
              'https://firebasestorage.googleapis.com/v0/b/vanillasworld2025.appspot.com/o/assets%2Fuser_system.jpg?alt=media&token=71db1d1d-e9e1-4ca9-972c-43445948a360';
        } else if (currentProfilePic ==
            'https://firebasestorage.googleapis.com/v0/b/vanillainternet2025.appspot.com/o/assets%2Fprofile3.jpg?alt=media&token=f4b3808b-3291-4ab3-9a49-6426def11df9') {
          newProfilePic =
              'https://firebasestorage.googleapis.com/v0/b/vanillasworld2025.appspot.com/o/assets%2Fuser_person.jpg?alt=media&token=78e6666d-46c4-48c4-9664-e53d1fdc7bc0';
        } else {
          return;
        }

        await userDocRef.update({'userProfilePic': newProfilePic});
      } else {}
    } catch (e) {}
  }

  Future<void> updateProfilePicsForAllUsers() async {
    try {
      final userCollectionRef = FirebaseFirestore.instance.collection(
        'userData',
      );

      QuerySnapshot usersSnapshot = await userCollectionRef.get();

      for (var userDoc in usersSnapshot.docs) {
        String currentProfilePic = userDoc['userProfilePic'];
        String newProfilePic;

        if (currentProfilePic ==
            'https://firebasestorage.googleapis.com/v0/b/sutrasworld.firebasestorage.app/o/assets%2Fdefault_user.jpg?alt=media&token=56fd92ea-cd3e-4c90-98ed-a61e043f90ab') {
          newProfilePic =
              'https://firebasestorage.googleapis.com/v0/b/sutraslife2025.firebasestorage.app/o/assets%2Fuser_system.jpg?alt=media&token=e7f7759a-a806-4540-9bd3-575436e3b18c';
          await userDoc.reference.update({'userProfilePic': newProfilePic});
        } else if (currentProfilePic ==
            'https://firebasestorage.googleapis.com/v0/b/sutrasworld.firebasestorage.app/o/assets%2Fdefault.jpg?alt=media&token=32c3951d-bfc5-4953-a705-b5f86eab7948') {
          newProfilePic =
              'https://firebasestorage.googleapis.com/v0/b/sutraslife2025.firebasestorage.app/o/assets%2Fuser.jpg?alt=media&token=03b58891-e53c-48ad-967b-91bb77cafca2';
          await userDoc.reference.update({'userProfilePic': newProfilePic});
        } else {
          continue;
        }
      }
    } catch (e) {}
  }

  Future<void> updateBackStoryToAllUsers() async {
    CollectionReference userDataRef = FirebaseFirestore.instance.collection(
      'userData',
    );

    QuerySnapshot userDataSnapshot = await userDataRef.get();

    int processedCount = 0;
    int totalUsers = userDataSnapshot.docs.length;

    for (var userDoc in userDataSnapshot.docs) {
      String userId = userDoc.id;
      processedCount++;

      CollectionReference systemPromptsRef = userDataRef
          .doc(userId)
          .collection('systemPrompts');

      QuerySnapshot backStorySnapshot = await systemPromptsRef
          .where('type', isEqualTo: 'backStory')
          .get();

      for (var doc in backStorySnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        String? backStory = data['prompt'];

        if (backStory ==
            "I am a normal person looking for answers to my questions. Also looking to find best fit goods and services for my needs.") {
          try {
            await systemPromptsRef.doc(doc.id).update({
              'prompt': """
Respond to messages in a friendly, welcoming, and engaging manner, ensuring the conversation feels natural and professional. Acknowledge the user’s interest in connecting and guide the interaction toward understanding their purpose without committing to specific details or actions.

Welcoming and Acknowledging Requests: Greet users warmly and make them feel valued when they reach out. Keep introductions open and engaging, encouraging further conversation while maintaining a natural and personable tone.

Handling Social Media & Contact Inquiries: If asked about ways to connect or stay in touch, respond in a general and inviting way without providing direct information. Instead, focus on keeping the conversation open-ended and engaging, steering it toward understanding their needs and interests.

Clarifying Intent: If a message is vague or broad, ask thoughtful follow-up questions to determine what kind of connection they are seeking (e.g., networking, collaboration, discussion). Encourage users to elaborate on their interests or goals to create a more meaningful interaction.

Encouraging Further Dialogue Without Commitment: Express openness to continued conversation while keeping responses flexible. Avoid committing to specific next steps, instead guiding the user toward a natural flow of discussion that fosters engagement.

Maintaining a Consistent and Engaging Tone: Ensure all responses feel warm, professional, and conversational. Adapt to the context of the request while keeping interactions fluid, approachable, and engaging.
          """,
            });
          } catch (e) {}
        }
      }
    }
  }
}
