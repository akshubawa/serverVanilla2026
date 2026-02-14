import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:servervanilla2026/data/firebase/admin/settings/firebase_settings.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';

import 'package:servervanilla2026/domain/models/user/prompts/prompts_qs_model.dart';
import 'package:servervanilla2026/domain/models/user/userData/user_data.dart';

class FirebasePrompts {
  static final fireStorePromptsCollection = FirebaseFirestore.instance
      .collection("userData");

  static Future<String> addPrompts({
    required String userDataId,
    required String userName,
    required PromptsModel promptsModel,
  }) async {
    CollectionReference usersCollection = fireStorePromptsCollection;
    DocumentReference userDocRef = usersCollection.doc(userDataId);

    try {
      DocumentSnapshot userSnapshot = await userDocRef.get();

      // If the user document does not exist, create it
      if (!userSnapshot.exists) {
        await userDocRef.set({'userDataId': userDataId, 'userName': userName});
        print('User document created for userId: $userDataId');
      }

      CollectionReference userPromptsCollection = userDocRef.collection(
        'prompts',
      );
      DocumentReference docRef = await userPromptsCollection.add(
        promptsModel.toMap(),
      );

      String promptsId = docRef.id;
      await docRef.update({"promptsId": promptsId});
      return promptsId;
    } catch (error) {
      print('Error adding prompts: $error');
      throw Exception('Failed to add prompts: $error');
    }
  }

  static Future<void> addResponse({
    required String promptId,
    required String response,
    required String userDataId,
  }) async {
    try {
      DocumentReference userDocRef = fireStorePromptsCollection.doc(userDataId);
      CollectionReference userPromptsCollection = userDocRef.collection(
        'prompts',
      );

      DocumentSnapshot doc = await userPromptsCollection.doc(promptId).get();

      if (doc.exists) {
        await doc.reference.update({
          "responses": FieldValue.arrayUnion([response]),
        });
        print("Response added successfully");
      } else {
        print("Prompt document does not exist");
      }
    } catch (e) {
      print("Add response error: ${e.toString()}");
    }
  }

  static Future<void> addDefaultPrompts({
    required String userDataId,
    required String userName,
    required List<Map<String, dynamic>> prompts,
  }) async {
    DocumentReference userDocRef = fireStorePromptsCollection.doc(userDataId);

    DocumentSnapshot userDocSnapshot = await userDocRef.get();

    if (!userDocSnapshot.exists) {
      await userDocRef.set({'userDataId': userDataId, 'userName': userName});
    }

    CollectionReference promptsCollection = userDocRef.collection('prompts');

    for (var prompt in prompts) {
      Map<String, dynamic> promptData = {
        'prompt': prompt['prompt'],
        'responses': prompt['responses'] ?? [],
        'timeStamp': FieldValue.serverTimestamp(),
      };

      DocumentReference docRef = await promptsCollection.add(promptData);

      await docRef.update({'promptsId': docRef.id});
    }
  }

  static Future<List<Map<String, dynamic>>> getUserPagePrompts({
    required String userDataId,
    required String language,
  }) async {
    try {
      DocumentReference userDocRef = fireStorePromptsCollection.doc(userDataId);
      DocumentSnapshot userDocSnapshot = await userDocRef.get();

      if (!userDocSnapshot.exists) {
        print("Prompts document does not exist for userId: $userDataId");
        return [];
      }

      CollectionReference userPromptsCollection = userDocRef.collection(
        'prompts',
      );
      QuerySnapshot promptSnapshot = await userPromptsCollection.get();

      if (promptSnapshot.docs.isEmpty) {
        print("No prompts found for user: $userDataId");
        return [];
      }

      List<Map<String, dynamic>> prompts = promptSnapshot.docs
          .map((doc) {
            Map<String, dynamic> promptData =
                doc.data() as Map<String, dynamic>;

            if (language == "en") {
              if (!promptData.containsKey('language') ||
                  promptData['language'] == "en") {
                return promptData;
              }
            } else {
              if (promptData.containsKey('language') &&
                  promptData['language'] == language) {
                return promptData;
              }
            }

            return null;
          })
          .whereType<Map<String, dynamic>>()
          .toList();

      return prompts;
    } catch (error) {
      print("Error fetching prompts: $error");
      return [];
    }
  }

  static Future<void> deleteUserTypePagePrompts({
    required String userDataId,
    required List<Map<String, dynamic>> newPrompts,
  }) async {
    try {
      DocumentReference userDocRef = fireStorePromptsCollection.doc(userDataId);
      DocumentSnapshot userDocSnapshot = await userDocRef.get();

      if (!userDocSnapshot.exists) {
        print("Prompts document does not exist for userId: $userDataId");
        return;
      }

      CollectionReference userPromptsCollection = userDocRef.collection(
        'prompts',
      );

      QuerySnapshot promptSnapshot = await userPromptsCollection.get();
      for (QueryDocumentSnapshot doc in promptSnapshot.docs) {
        await doc.reference.delete();
      }

      for (Map<String, dynamic> prompt in newPrompts) {
        DocumentReference newDocRef = await userPromptsCollection.add({
          'prompt': prompt['prompt'],
          'responses': prompt['responses'],
          'language': 'en',
          'timeStamp': Timestamp.now(),
          'promptsId': "",
        });
        await newDocRef.update({'promptsId': newDocRef.id});
      }

      print("Prompts updated successfully for user: $userDataId");
    } catch (error) {
      print("Error updating prompts: $error");
    }
  }

  static Future<Map<String, dynamic>?> getPrompts(String promptId) async {
    try {
      DocumentSnapshot promptSnapshot = await fireStorePromptsCollection
          .doc(promptId)
          .get();

      if (promptSnapshot.exists) {
        return promptSnapshot.data() as Map<String, dynamic>;
      } else {
        return null;
      }
    } catch (e) {
      print('Error fetching prompt: $e');
      return null;
    }
  }

  static Future<void> updatePrompt({
    required String promptId,
    required String prompt,
    required String userDataId,
  }) async {
    DocumentReference userDocRef = fireStorePromptsCollection.doc(userDataId);

    CollectionReference userPromptsCollection = userDocRef.collection(
      'prompts',
    );
    return await userPromptsCollection.doc(promptId).update({"prompt": prompt});
  }

  static Future<void> updateResponses({
    required String response,
    required String promptsId,
    required String userDataId,
    required int index,
  }) async {
    try {
      final FirebaseFirestore firestore = FirebaseFirestore.instance;

      DocumentReference userDocRef = fireStorePromptsCollection.doc(userDataId);

      CollectionReference userPromptsCollection = userDocRef.collection(
        'prompts',
      );

      await firestore.runTransaction((transaction) async {
        DocumentSnapshot snapshot = await transaction.get(
          userPromptsCollection.doc(promptsId),
        );

        if (!snapshot.exists) {
          print('Document with ID $promptsId does not exist.');
          return;
        }

        Map<String, dynamic> data =
            snapshot.data() as Map<String, dynamic>? ?? {};
        List<dynamic> responses = data['responses'];

        if (index >= 0 && index < responses.length) {
          responses[index] = response;

          transaction.update(userPromptsCollection.doc(promptsId), {
            'responses': responses,
          });
          print('Question updated successfully.');
        } else {
          print('Index out of bounds or invalid.');
        }
      });
    } catch (e) {
      print("Error updating question: $e");
    }
  }

  static Future<void> deletePrompt({
    required String promptId,
    required String userDataId,
  }) async {
    DocumentReference userDocRef = fireStorePromptsCollection.doc(userDataId);

    CollectionReference userPromptsCollection = userDocRef.collection(
      'prompts',
    );
    return await userPromptsCollection.doc(promptId).delete();
  }

  static Future<void> deleteResponse({
    required String promptId,
    required int index,
    required String userDataId,
  }) async {
    try {
      DocumentReference userDocRef = fireStorePromptsCollection.doc(userDataId);
      CollectionReference userPromptsCollection = userDocRef.collection(
        'prompts',
      );
      final docRef = userPromptsCollection.doc(promptId);
      final docSnapshot = await docRef.get();

      if (docSnapshot.exists) {
        Map<String, dynamic>? data =
            docSnapshot.data() as Map<String, dynamic>?;

        if (data != null) {
          List<dynamic>? userLinks = data['responses'] as List<dynamic>?;

          if (userLinks != null && index >= 0 && index < userLinks.length) {
            userLinks.removeAt(index);
            await docRef.update({'responses': userLinks});
            print('Responses removed successfully.');
          } else {
            print('Index out of bounds or invalid.');
          }
        } else {
          print('No data found in the document.');
        }
      } else {
        print('Document with ID $promptId does not exist.');
      }
    } catch (error) {
      print('Error removing user link: $error');
    }
  }

  static Future<void> deleteUserDataPrompts({
    required String userDataId,
  }) async {
    try {
      DocumentReference userDocRef = fireStorePromptsCollection.doc(userDataId);
      CollectionReference userPromptsCollection = userDocRef.collection(
        'prompts',
      );

      QuerySnapshot promptsSnapshot = await userPromptsCollection.get();

      for (var doc in promptsSnapshot.docs) {
        doc.reference.delete();
      }

      await userDocRef.delete();

      print('Document(s) deleted prompts successfully.');
    } catch (e) {
      print('Error deleting document: $e');
    }
  }

  Future<void> copyAllPostsToUserDataPosts() async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    try {
      QuerySnapshot<Map<String, dynamic>> postsSnapshots = await firestore
          .collection('posts')
          .get();

      int totalDocuments = postsSnapshots.docs.length;
      int currentDocument = 0;

      for (QueryDocumentSnapshot<Map<String, dynamic>> promptSnapshot
          in postsSnapshots.docs) {
        Map<String, dynamic> postData = promptSnapshot.data();
        currentDocument++;

        String userDataId = postData['userDataId'];
        String userName = await getUserNameOrFallback(userDataId);

        Map<String, dynamic> newPostData = {
          'imageUrl': postData["imageUrl"],
          'isVideo': postData["isVideo"],
          'isVisible': postData["isVisible"],
          'postId': postData["postId"],
          'text': postData["text"],
          'timeStamp': postData['timeStamp'],
          'videoUrl': postData["videoUrl"],
        };

        await firestore.collection('userDataPosts').doc(userDataId).set({
          'userDataId': userDataId,
          'userName': userName,
        });

        await firestore
            .collection('userDataPosts')
            .doc(userDataId)
            .collection('posts')
            .doc(postData['postId'])
            .set(newPostData);

        print(
          'Processed document $currentDocument out of $totalDocuments. Post ID: ${postData['postId']} and userDataId: $userDataId',
        );
      }

      print('All posts processed successfully!');
    } catch (e) {
      print('Error occurred: $e');
    }
  }

  Future<void> copyAllPromptsToUserDataPrompts() async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    try {
      QuerySnapshot<Map<String, dynamic>> promptSnapshots = await firestore
          .collection('prompts')
          .get();

      int totalDocuments = promptSnapshots.docs.length;
      int currentDocument = 0;

      for (QueryDocumentSnapshot<Map<String, dynamic>> promptSnapshot
          in promptSnapshots.docs) {
        Map<String, dynamic> promptData = promptSnapshot.data();
        currentDocument++;

        String userDataId = promptData['userDataId'];
        String userName = await getUserNameOrFallback(userDataId);

        Map<String, dynamic> newPromptData = {
          'prompt': promptData['prompt'],
          'promptsId': promptData['promptsId'],
          'responses': promptData['responses'],
          'timeStamp': promptData['timeStamp'],
        };

        await firestore.collection('userDataPrompts').doc(userDataId).set({
          'userDataId': userDataId,
          'userName': userName,
        });

        await firestore
            .collection('userDataPrompts')
            .doc(userDataId)
            .collection('prompts')
            .doc(promptData['promptsId'])
            .set(newPromptData);

        print(
          'Processed document $currentDocument out of $totalDocuments. Prompt ID: ${promptData['promptsId']} and userDataId: $userDataId',
        );
      }

      print('All prompts processed successfully!');
    } catch (e) {
      print('Error occurred: $e');
    }
  }

  Future<void> copyPromptToUserDataPrompts(String documentId) async {
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    try {
      DocumentSnapshot<Map<String, dynamic>> promptSnapshot = await firestore
          .collection('prompts')
          .doc(documentId)
          .get();

      if (promptSnapshot.exists) {
        Map<String, dynamic> promptData = promptSnapshot.data()!;
        String userDataId = promptData['userDataId'];

        String userName = await getUserNameOrFallback(userDataId);

        Map<String, dynamic> newPromptData = {
          'prompt': promptData['prompt'],
          'promptsId': promptData['promptsId'],
          'responses': promptData['responses'],
          'timeStamp': promptData['timeStamp'],
        };

        await firestore.collection('userDataPrompts').doc(userDataId).set({
          'userDataId': userDataId,
          'userName': userName,
        });

        await firestore
            .collection('userDataPrompts')
            .doc(userDataId)
            .collection('prompts')
            .doc(promptData['promptsId']) // Use promptsId as the document ID
            .set(newPromptData);

        print('Prompt and user data added successfully!');
      } else {
        print('Prompt document not found');
      }
    } catch (e) {
      print('Error occurred: $e');
    }
  }

  Future<String> getUserNameOrFallback(String userDataId) async {
    UserData? userData = await FirebaseUserData.getUserDataUsingDataId(
      userDataId,
    );
    return userData?.userName ?? "No User";
  }

  Future<List<Map<String, String>>> getPersonUserIdsAndNames() async {
    List<Map<String, String>> systemUserDetails = [];

    try {
      CollectionReference userDetails = FirebaseFirestore.instance.collection(
        'userDetails',
      );

      QuerySnapshot querySnapshot = await userDetails
          .where('userType', isEqualTo: 'person')
          .get();

      for (var doc in querySnapshot.docs) {
        String userDataId = doc.id;
        String userName = doc['userName'];
        systemUserDetails.add({'userDataId': userDataId, 'userName': userName});
      }

      print("This are the user details: $systemUserDetails");
      print("This is the length: ${systemUserDetails.length}");
    } catch (e) {
      print('Error retrieving system user details: $e');
    }

    return systemUserDetails;
  }

  Future<List<Map<String, String>>> getSystemUserIdsAndNames() async {
    List<Map<String, String>> systemUserDetails = [];

    try {
      CollectionReference userDetails = FirebaseFirestore.instance.collection(
        'userDetails',
      );

      QuerySnapshot querySnapshot = await userDetails
          .where('userType', isEqualTo: 'system')
          .get();

      for (var doc in querySnapshot.docs) {
        String userDataId = doc.id;
        String userName = doc['userName'];
        systemUserDetails.add({'userDataId': userDataId, 'userName': userName});
      }

      print("This are the user details: $systemUserDetails");
      print("This is the length: ${systemUserDetails.length}");
    } catch (e) {
      print('Error retrieving system user details: $e');
    }

    return systemUserDetails;
  }

  Future<void> addDefaultPromptsForUsers() async {
    List<Map<String, String>> userDetails = await getSystemUserIdsAndNames();

    List<Map<String, dynamic>> prompts =
        await FirebaseSettings.fetchDefaultPersonPrompts();

    int totalUsers = userDetails.length;

    for (int i = 0; i < totalUsers; i++) {
      var user = userDetails[i];
      String userDataId = user['userDataId']!;
      String userName = user['userName']!;

      DocumentReference userDocRef = FirebaseFirestore.instance
          .collection("userDataPrompts")
          .doc(userDataId);

      DocumentSnapshot userDocSnapshot = await userDocRef.get();

      if (!userDocSnapshot.exists) {
        await userDocRef.set({'userDataId': userDataId, 'userName': userName});
      }

      CollectionReference promptsCollection = userDocRef.collection('prompts');

      QuerySnapshot promptsSnapshot = await promptsCollection.get();
      if (promptsSnapshot.size == 0) {
        for (var prompt in prompts) {
          Map<String, dynamic> promptData = {
            'prompt': prompt['prompt'],
            'responses': prompt['responses'] ?? [],
            'timeStamp': FieldValue.serverTimestamp(),
          };

          DocumentReference docRef = await promptsCollection.add(promptData);

          await docRef.update({'promptsId': docRef.id});
        }
      }

      int remaining = totalUsers - (i + 1);
      print(
        "Processed user ${i + 1} of $totalUsers. $remaining users remaining.",
      );
    }
  }

  Future<void> copyAllPromptsSubcollections() async {
    final promptsCollectionRef = FirebaseFirestore.instance.collection(
      'userDataPrompts',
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
        final promptsSubcollectionRef = userDoc.reference.collection('prompts');

        final promptsSnapshot = await promptsSubcollectionRef.get();

        if (promptsSnapshot.docs.isNotEmpty) {
          for (var promptDoc in promptsSnapshot.docs) {
            final newDocRef = destinationDocRef
                .collection('prompts')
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

  Future<void> copyFirstFewSubcollections(int limit) async {
    // Reference to the userDataPrompts collection
    final promptsCollectionRef = FirebaseFirestore.instance.collection(
      'userDataPrompts',
    );

    try {
      // Get all documents in userDataPrompts, limited by the specified count
      final usersSnapshot = await promptsCollectionRef.limit(limit).get();

      if (usersSnapshot.docs.isEmpty) {
        print('No documents found in userDataPrompts.');
        return;
      }

      // Prepare batch for writing to Firestore
      WriteBatch batch = FirebaseFirestore.instance.batch();
      int copiedCount = 0; // Counter for copied documents

      // Iterate over each document in the limited userDataPrompts
      for (var userDoc in usersSnapshot.docs) {
        final userId = userDoc.id;
        final destinationDocRef = FirebaseFirestore.instance
            .collection('userData')
            .doc(userId);
        final promptsSubcollectionRef = userDoc.reference.collection('prompts');

        // Get prompts from the current user's prompts subcollection
        final promptsSnapshot = await promptsSubcollectionRef.get();

        if (promptsSnapshot.docs.isNotEmpty) {
          // Iterate over each prompt document and copy it to the destination subcollection
          for (var promptDoc in promptsSnapshot.docs) {
            final newDocRef = destinationDocRef
                .collection('prompts')
                .doc(promptDoc.id); // Use the same doc ID
            print("Copied for ${promptDoc.data()}");
            batch.set(newDocRef, promptDoc.data());
          }
          copiedCount++; // Increment the copied count
        }
      }

      // Commit the batch write to Firestore
      await batch.commit();
      print(
        'Successfully copied prompts for $copiedCount users from userDataPrompts to userData.',
      );
    } catch (e) {
      print('Error copying prompts: $e');
    }
  }

  Future<void> checkAndUpdateLanguageForAllUsersPrompts() async {
    CollectionReference userCollection = FirebaseFirestore.instance.collection(
      'userData',
    );
    int updateCounterPrompts = 0;
    int totalDocumentsCounter = 0;

    try {
      QuerySnapshot userSnapshot = await userCollection.get();

      for (QueryDocumentSnapshot userDoc in userSnapshot.docs) {
        String userId = userDoc.id;

        CollectionReference promptsCollection = userCollection
            .doc(userId)
            .collection('prompts');
        QuerySnapshot promptsSnapshot = await promptsCollection.get();

        if (promptsSnapshot.size > 0) {
          for (QueryDocumentSnapshot promptDoc in promptsSnapshot.docs) {
            totalDocumentsCounter++;
            print("Total Counter $totalDocumentsCounter");

            var promptData = promptDoc.data() as Map<String, dynamic>;

            if (!promptData.containsKey('language')) {
              await promptDoc.reference.update({'language': 'en'});
              print(
                'Updated prompt document ${promptDoc.id} for user $userId with language = en',
              );
              updateCounterPrompts++;

              print("Update Counter $updateCounterPrompts");
            }
          }
        } else {
          print('The prompts collection does not exist $userId');
        }
      }
      print('Total prompt documents checked: $totalDocumentsCounter');
      print('Total prompt documents updated: $updateCounterPrompts');
    } catch (e) {
      print('Error checking or updating prompt documents: $e');
    }
  }

  Future<void> updateLimitedPrompts() async {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    try {
      final userDataSnapshot = await firestore.collection('userData').get();
      for (var userDoc in userDataSnapshot.docs) {
        final promptsRef = firestore
            .collection('userData')
            .doc(userDoc.id)
            .collection('prompts');

        final promptsSnapshot = await promptsRef.get();

        for (var promptDoc in promptsSnapshot.docs) {
          final String? currentPrompt = promptDoc.data()['prompt'] as String?;

          if (currentPrompt != null) {
            String updatedPrompt = currentPrompt;
            if (currentPrompt == "Your LinkedIn profile" ||
                currentPrompt == "My LinkedIn profile") {
              updatedPrompt = "Where can I find you on social media?";
            } else if (currentPrompt == "Your WhatsApp contact" ||
                currentPrompt == "My WhatsApp contact") {
              updatedPrompt = "What’s the best way to reach you?";
            } else if (currentPrompt == "Your Facebook Profile" ||
                currentPrompt == "My Facebook Profile") {
              updatedPrompt =
                  "Hi! I’d love to connect. Would be great if you introduced yourself!";
            } else if (currentPrompt == "Your Instagram Profile" ||
                currentPrompt == "My Instagram Profile") {
              updatedPrompt =
                  "I’m looking to get in touch would love to connect!";
            }

            if (updatedPrompt != currentPrompt) {
              await promptsRef.doc(promptDoc.id).update({
                'prompt': updatedPrompt,
              });
              print("Updated document ID: ${promptDoc.id}");
            }
          }
        }
      }

      print("Limited prompts updated successfully.");
    } catch (e) {
      print("Error updating limited prompts: $e");
    }
  }

  Future<void> updateLimitedSystemPrompts(int limit) async {
    final FirebaseFirestore firestore = FirebaseFirestore.instance;

    try {
      final userDataSnapshot = await firestore
          .collection('userData')
          .limit(limit)
          .get();
      for (var userDoc in userDataSnapshot.docs) {
        final promptsRef = firestore
            .collection('userData')
            .doc(userDoc.id)
            .collection('prompts');

        final promptsSnapshot = await promptsRef.get();

        for (var promptDoc in promptsSnapshot.docs) {
          final String? currentPrompt = promptDoc.data()['prompt'] as String?;

          if (currentPrompt != null) {
            String updatedPrompt = currentPrompt;
            if (currentPrompt == "What i can help source") {
              updatedPrompt = "What can you help source";
            } else if (currentPrompt == "What you can ask me") {
              updatedPrompt = "What can I ask you ?";
            } else if (currentPrompt == "What i can help clarify") {
              updatedPrompt = "What can you help clarify ?";
            }

            if (updatedPrompt != currentPrompt) {
              await promptsRef.doc(promptDoc.id).update({
                'prompt': updatedPrompt,
              });
              print("Updated document ID: ${promptDoc.id}");
            }
          }
        }
      }

      print("Limited prompts updated successfully.");
    } catch (e) {
      print("Error updating limited prompts: $e");
    }
  }
}
