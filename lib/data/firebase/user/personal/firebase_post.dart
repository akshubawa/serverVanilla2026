import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:servervanilla2026/domain/models/user/posts/post_model.dart';

class FirebasePosts {
  static final fireStorePostCollection = FirebaseFirestore.instance.collection(
    "userData",
  );

  static Future<String> addPostCollection({
    required String userName,
    required String userDataId,
    required PostModel postCollection,
  }) async {
    if (userDataId.isEmpty) {
      print('Error: userDataId cannot be empty.');
      throw Exception('userDataId cannot be empty.');
    }

    CollectionReference usersCollection = fireStorePostCollection;
    DocumentReference userDocRef = usersCollection.doc(userDataId);

    try {
      DocumentSnapshot userSnapshot = await userDocRef.get();

      if (!userSnapshot.exists) {
        await userDocRef.set({'userName': userName, 'userDataId': userDataId});
        print('User document created for userDataId: $userDataId');
      } else {
        print('User document already exists for userDataId: $userDataId');
      }

      // Reference to the user's posts subcollection
      CollectionReference userPostsCollection = userDocRef.collection('posts');

      // Add post to the user's posts collection
      DocumentReference docRef = await userPostsCollection.add(
        postCollection.toMap(),
      );

      String postId = docRef.id;
      await docRef.update({"postId": postId});

      return postId;
    } catch (error) {
      print('Error adding post collection: $error');
      throw Exception('Failed to add post collection: $error');
    }
  }

  // static Future<void> editPostCollection({
  //   required String userDataId,
  //   required PostModel postCollection,
  // }) async {
  //   DocumentReference postDocRef = fireStorePostCollection
  //       .doc(userDataId)
  //       .collection('posts')
  //       .doc(postCollection.postId);

  //   return await postDocRef.update(postCollection.toMap());
  // }

  static Future<void> editPostCollection({
    required String userDataId,
    required PostModel postCollection,
    required int newPosition,
  }) async {
    try {
      CollectionReference postsRef = FirebaseFirestore.instance
          .collection('userData')
          .doc(userDataId)
          .collection('posts');

      DocumentSnapshot postDoc = await postsRef
          .doc(postCollection.postId)
          .get();
      if (!postDoc.exists) {
        print('Post with ID ${postCollection.postId} does not exist.');
        return;
      }

      int oldPosition = postDoc['position'];
      String postLanguage = postDoc['language'];

      if (oldPosition != newPosition) {
        QuerySnapshot querySnapshot;
        if (newPosition < oldPosition) {
          querySnapshot = await postsRef
              .where('language', isEqualTo: postLanguage)
              .where('position', isGreaterThanOrEqualTo: newPosition)
              .where('position', isLessThan: oldPosition)
              .orderBy('position')
              .get();

          for (var doc in querySnapshot.docs) {
            int currentPosition = doc['position'];
            DocumentReference postRef = doc.reference;

            await postRef.update({'position': currentPosition + 1});
          }
        } else {
          querySnapshot = await postsRef
              .where('language', isEqualTo: postLanguage)
              .where('position', isGreaterThan: oldPosition)
              .where('position', isLessThanOrEqualTo: newPosition)
              .orderBy('position')
              .get();

          for (var doc in querySnapshot.docs) {
            int currentPosition = doc['position'];
            DocumentReference postRef = doc.reference;

            await postRef.update({'position': currentPosition - 1});
          }
        }

        DocumentReference postDocRef = postsRef.doc(postCollection.postId);
        await postDocRef.update({'position': newPosition});
      }

      DocumentReference postDocRef = postsRef.doc(postCollection.postId);
      await postDocRef.update(postCollection.toMap());

      print('Post updated and positions adjusted successfully.');
    } catch (error) {
      print('Error editing post collection for userDataId $userDataId: $error');
    }
  }

  static Future<List<PostModel>> fetchPostsUser(
    String userDataId,
    String language,
  ) async {
    try {
      DocumentReference userDocRef = fireStorePostCollection.doc(userDataId);

      DocumentSnapshot userSnapshot = await userDocRef.get();

      if (!userSnapshot.exists) {
        return [];
      }

      CollectionReference postsCollection = userDocRef.collection('posts');

      QuerySnapshot postSnapshot = await postsCollection
          .orderBy('position')
          .get();

      if (postSnapshot.docs.isEmpty) {
        return [];
      }

      print("Posts fetched for userDataId: $userDataId");

      List<PostModel> posts = postSnapshot.docs
          .map((doc) => doc.data() as Map<String, dynamic>)
          .where(
            (postData) =>
                postData.containsKey('language') &&
                postData['language'] == language,
          )
          .map((filteredData) => PostModel.fromMap(filteredData))
          .toList();

      print("Posts fetched for userDataId: $userDataId");

      return posts;
    } catch (error) {
      print('Error fetching posts for userDataId $userDataId: $error');
      return [];
    }
  }

  static Future<PostModel?> fetchPostById({
    required String userDataId,
    required String postId,
    required String language,
  }) async {
    try {
      DocumentReference userDocRef = fireStorePostCollection.doc(userDataId);

      DocumentSnapshot userSnapshot = await userDocRef.get();
      if (!userSnapshot.exists) {
        print('User with userDataId $userDataId does not exist.');
        return null;
      }

      DocumentReference postDocRef = userDocRef.collection('posts').doc(postId);

      DocumentSnapshot postSnapshot = await postDocRef.get();
      if (!postSnapshot.exists) {
        print('Post with postId $postId does not exist for user $userDataId.');
        return null;
      }

      Map<String, dynamic> postData =
          postSnapshot.data() as Map<String, dynamic>;

      if (postData.containsKey('language') &&
          postData['language'] != language) {
        return null;
      }

      postData['userDataId'] = userDataId;

      return PostModel.fromMap(postData);
    } catch (error) {
      print(
        'Error fetching post for userDataId $userDataId and postId $postId: $error',
      );
      return null;
    }
  }

  static Future<int> getHighestPositionForPostLanguage({
    required String userDataId,
    required String language,
  }) async {
    try {
      CollectionReference postsRef = FirebaseFirestore.instance
          .collection('userData')
          .doc(userDataId)
          .collection('posts');

      QuerySnapshot querySnapshot = await postsRef
          .where('language', isEqualTo: language)
          .orderBy('position', descending: true)
          .limit(1)
          .get();

      if (querySnapshot.docs.isEmpty) {
        print('No posts for language $language.');
        return 0;
      }

      int highestPosition = querySnapshot.docs.first['position'];
      print('Highest position for language $language: $highestPosition');

      return highestPosition;
    } catch (e) {
      print('Error getting highest position for language $language: $e');
      return 0;
    }
  }

  static Future<void> deleteUserDataPost({required String userDataId}) async {
    try {
      DocumentReference userDocRef = fireStorePostCollection.doc(userDataId);

      CollectionReference postsCollection = userDocRef.collection('posts');

      QuerySnapshot postSnapshot = await postsCollection.get();

      if (postSnapshot.docs.isNotEmpty) {
        for (var doc in postSnapshot.docs) {
          await doc.reference.delete();
        }
      }
      await userDocRef.delete();

      print('User and all associated posts deleted successfully.');
    } catch (error) {
      print('Error deleting user and posts for userDataId $userDataId: $error');
    }
  }

  static Future<void> deletePost({
    required String userDataId,
    required String postId,
  }) async {
    try {
      DocumentReference userDocRef = FirebaseFirestore.instance
          .collection('userData')
          .doc(userDataId);
      CollectionReference postsRef = userDocRef.collection('posts');

      DocumentSnapshot postDoc = await postsRef.doc(postId).get();
      if (!postDoc.exists) {
        print('Post with ID $postId does not exist.');
        return;
      }

      int deletedPostPosition = postDoc['position'];
      String postLanguage = postDoc['language'];

      await postDoc.reference.delete();
      print('Post with ID $postId deleted successfully.');

      QuerySnapshot querySnapshot = await postsRef
          .where('language', isEqualTo: postLanguage)
          .orderBy('position')
          .get();

      for (var doc in querySnapshot.docs) {
        int currentPosition = doc['position'];

        if (currentPosition > deletedPostPosition) {
          DocumentReference postRef = doc.reference;

          await postRef.set({
            'position': currentPosition - 1,
          }, SetOptions(merge: true));
        }
      }

      print('Positions for remaining posts updated successfully.');
    } catch (error) {
      print(
        'Error deleting post with ID $postId for userDataId $userDataId: $error',
      );
    }
  }

  Future<void> copyAllPromptsSubcollections() async {
    final promptsCollectionRef = FirebaseFirestore.instance.collection(
      'userDataPosts',
    );

    try {
      final usersSnapshot = await promptsCollectionRef.get();

      if (usersSnapshot.docs.isEmpty) {
        print('No documents found in userDataPrompts.');
        return;
      }
      WriteBatch batch = FirebaseFirestore.instance.batch();
      int copiedCount = 0;

      for (var userDoc in usersSnapshot.docs) {
        final userId = userDoc.id;
        final destinationDocRef = FirebaseFirestore.instance
            .collection('userData')
            .doc(userId);
        final promptsSubcollectionRef = userDoc.reference.collection('posts');

        final promptsSnapshot = await promptsSubcollectionRef.get();

        if (promptsSnapshot.docs.isNotEmpty) {
          for (var promptDoc in promptsSnapshot.docs) {
            final newDocRef = destinationDocRef
                .collection('posts')
                .doc(promptDoc.id);
            batch.set(newDocRef, promptDoc.data());
          }
          copiedCount++;
          print(
            "Currently on $copiedCount out of ${promptsSnapshot.docs.length}",
          );
        }
      }
      await batch.commit();
      print(
        'Successfully copied prompts for $copiedCount users from userDataPrompts to userData.',
      );
    } catch (e) {
      print('Error copying prompts: $e');
    }
  }

  static Future<List<Map<String, dynamic>>> getPostsByLanguage({
    required List<Map<String, dynamic>> allPosts,
    required String language,
  }) async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    List<Map<String, dynamic>> filteredPosts = [];

    for (var post in allPosts) {
      String postId = post['postId'];
      String userDataId = post['userDataId'];

      DocumentSnapshot postDoc = await firestore
          .collection('userData')
          .doc(userDataId)
          .collection('posts')
          .doc(postId)
          .get();

      if (postDoc.exists && postDoc.data() != null) {
        String postLanguage = postDoc['language'];

        if (postLanguage == language) {
          filteredPosts.add(post);
        }
      }
    }

    return filteredPosts;
  }

  Future<void> checkAndUpdateLanguage(String userId) async {
    CollectionReference postsCollection = FirebaseFirestore.instance
        .collection('userData')
        .doc(userId)
        .collection('posts');

    try {
      QuerySnapshot querySnapshot = await postsCollection.get();

      for (QueryDocumentSnapshot doc in querySnapshot.docs) {
        var data = doc.data() as Map<String, dynamic>?;

        if (data == null || !data.containsKey('language')) {
          await doc.reference.update({'language': 'en'});
          print('Updated document ${doc.id} with language = en');
        }
      }
      print('Completed checking and updating language fields');
    } catch (e) {
      print('Error checking or updating documents: $e');
    }
  }

  Future<void> checkAndUpdateLanguageForAllUsers() async {
    CollectionReference userCollection = FirebaseFirestore.instance.collection(
      'userData',
    );
    int updateCounter = 0;
    int totalDocumentsCounter = 0;

    try {
      QuerySnapshot userSnapshot = await userCollection.get();

      for (QueryDocumentSnapshot userDoc in userSnapshot.docs) {
        String userId = userDoc.id;
        CollectionReference postsCollection = userCollection
            .doc(userId)
            .collection('posts');

        QuerySnapshot postsSnapshot = await postsCollection.get();

        if (postsSnapshot.size == 0) {
          print('The posts collection does not exist $userId');
          continue;
        }
        for (QueryDocumentSnapshot postDoc in postsSnapshot.docs) {
          totalDocumentsCounter++;

          var data = postDoc.data() as Map<String, dynamic>;

          if (!data.containsKey('language')) {
            await postDoc.reference.update({'language': 'en'});
            print(
              'Updated document ${postDoc.id} for user $userId with language = en',
            );
            updateCounter++;
          }
        }
      }

      print('Completed checking and updating language fields.');
      print('Total documents checked: $totalDocumentsCounter');
      print('Total documents updated: $updateCounter');
    } catch (e) {
      print('Error checking or updating documents: $e');
    }
  }

  Future<void> updatePositionsForAllUsers() async {
    try {
      CollectionReference userDataRef = FirebaseFirestore.instance.collection(
        'userData',
      );

      QuerySnapshot querySnapshot = await userDataRef.get();

      if (querySnapshot.docs.isEmpty) {
        print('No users found.');
        return;
      }

      for (var userDoc in querySnapshot.docs) {
        String userId = userDoc.id;
        print('Checking posts for user: $userId');

        CollectionReference postsRef = FirebaseFirestore.instance
            .collection('userData')
            .doc(userId)
            .collection('posts');

        QuerySnapshot postsSnapshot = await postsRef.get();

        if (postsSnapshot.docs.isNotEmpty) {
          print('Updating positions for user: $userId');
          await addPositionFieldByLanguage(userId);
        } else {
          print('No posts found for user: $userId');
        }
      }

      print('Position fields updated for all users with posts successfully!');
    } on FirebaseException catch (e) {
      print('Firebase error: ${e.message}');
    } catch (e) {
      print('Error updating positions for all users: $e');
    }
  }

  Future<void> addPositionFieldByLanguage(String userId) async {
    try {
      CollectionReference postsRef = FirebaseFirestore.instance
          .collection('userData')
          .doc(userId)
          .collection('posts');

      QuerySnapshot querySnapshot = await postsRef.get();

      if (querySnapshot.docs.isEmpty) {
        print('No posts found.');
        return;
      }

      List<QueryDocumentSnapshot> enPosts = [];
      List<QueryDocumentSnapshot> hiPosts = [];

      for (var doc in querySnapshot.docs) {
        if (doc['language'] == 'en') {
          enPosts.add(doc);
        } else if (doc['language'] == 'hi') {
          hiPosts.add(doc);
        }
      }

      for (int i = 0; i < enPosts.length; i++) {
        DocumentReference postRef = enPosts[i].reference;

        await postRef.set({'position': i + 1}, SetOptions(merge: true));
      }

      for (int i = 0; i < hiPosts.length; i++) {
        DocumentReference postRef = hiPosts[i].reference;

        await postRef.set({'position': i + 1}, SetOptions(merge: true));
      }

      print('Position field added to all posts successfully!');
    } on FirebaseException catch (e) {
      print('Firebase error: ${e.message}');
    } catch (e) {
      print('Error adding position field: $e');
    }
  }

  Future<void> checkAndCreatePostsSubcollection() async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    QuerySnapshot userDataSnapshot = await firestore
        .collection('userData')
        .get();

    for (QueryDocumentSnapshot doc in userDataSnapshot.docs) {
      Map<String, dynamic>? docData = doc.data() as Map<String, dynamic>?;
      if (docData == null || !docData.containsKey('userType')) {
        print("Skipping document ${doc.id} as it has no userType field.");
        continue;
      }

      String userType = docData['userType'].toString().trim();

      if (userType != "person") {
        print("Skipping document ${doc.id} as userType is not 'person'.");
        continue;
      }
      String userDataId = doc.id;

      CollectionReference postsRef = firestore
          .collection('userData')
          .doc(userDataId)
          .collection('posts');

      QuerySnapshot postsSnapshot = await postsRef.limit(1).get();

      if (postsSnapshot.docs.isEmpty) {
        PostModel newPost = PostModel(
          imageUrl:
              "https://firebasestorage.googleapis.com/v0/b/sutrasworld.firebasestorage.app/o/assets%2Fwelcome_post.jpg?alt=media&token=ab246b24-f573-491f-9310-5fb293cd91d2",
          videoUrl: '',
          isVideo: false,
          language: 'en',
          isVisible: true,
          position: 1,
          postId: '',
          text: "Welcome! Start chatting to know more.",
          timeStamp: Timestamp.now(),
        );
        await FirebasePosts.addPostCollection(
          userName: "",
          userDataId: userDataId,
          postCollection: newPost,
        );

        print("Added default post for userDataId: $userDataId");
      }
    }
  }
}
