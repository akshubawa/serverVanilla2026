import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/domain/models/chats/chat_models/message_type_model.dart';
import 'package:servervanilla2026/domain/models/chats/systemprompts/system_prompt_model.dart';

class DefaultChat {
  static Future<void> addDefaultPersonChat({
    required String myUserDataId,
    required String myUserName,
    required String userType,
  }) async {
    String otherUserName = "";
    String otherUserDataId = "";
    String message = "";

    if (userType == "system") {
      final data = await fetchDefaultChatPerson();
      if (data != null) {
        otherUserName = data["userName"];
        otherUserDataId = data["userDataId"];
        message = data["message"];
      }
    } else {
      final data = await fetchDefaultChatPerson();
      if (data != null) {
        otherUserName = data["userName"];
        otherUserDataId = data["userDataId"];
        message = data["message"];
      }
    }

    await NewFirebaseChats.addChatPage(
      myUserDataId: myUserDataId,
      myUserName: myUserName,
      otherUserName: otherUserName,
      otherUserDataId: otherUserDataId,
    );

    await NewFirebaseChats.addChatPage(
      myUserDataId: otherUserDataId,
      myUserName: otherUserName,
      otherUserName: myUserName,
      otherUserDataId: myUserDataId,
    );

    String createdSession = await NewFirebaseChats.addSession(
      userDataId: myUserDataId,
      otherUserDataId: otherUserDataId,
      sessionId: "",
      promptOrPost: "Welcome conversation",
      time: Timestamp.now(),
    );

    await NewFirebaseChats.addSession(
      userDataId: otherUserDataId,
      otherUserDataId: myUserDataId,
      sessionId: createdSession,
      promptOrPost: "Welcome conversation",
      time: Timestamp.now(),
    );

    String chatId = await NewFirebaseChats.addChat(
      userDataId: myUserDataId,
      otherUserDataId: otherUserDataId,
      sessionId: createdSession,
      appResponse: message,
      userInput: "",
      messageType: MessageType.text,
      isSent: false,
    );

    await NewFirebaseChats.addOtherChat(
      isSent: false,
      exsistingChatId: chatId,
      otherUserDataId: myUserDataId,
      sessionId: createdSession,
      userDataId: otherUserDataId,
      userInput: "",
      appResponse: message,
      messageType: MessageType.text,
    );
    SystemPrompt fetchedMySystemPrompt =
        await FirebaseUserData.fetchPromptsForUser(userDataId: myUserDataId);
    SystemPrompt fetchedOtherSystemPrompt =
        await FirebaseUserData.fetchPromptsForUser(userDataId: otherUserDataId);

    await NewFirebaseChats.addSessionPrompt(
      userDataId: myUserDataId,
      otherUserDataId: otherUserDataId,
      sessionId: createdSession,
      systemPrompt: fetchedOtherSystemPrompt.backStory,
      isBackStory: true,
    );

    await NewFirebaseChats.addSessionPrompt(
      userDataId: otherUserDataId,
      otherUserDataId: myUserDataId,
      sessionId: createdSession,
      systemPrompt: fetchedMySystemPrompt.backStory,
      isBackStory: true,
    );
  }

  static Future<Map<String, dynamic>?> fetchDefaultChatPerson() async {
    try {
      DocumentSnapshot snapshot = await FirebaseFirestore.instance
          .collection('settings')
          .doc('default_chat_person')
          .get();

      if (snapshot.exists) {
        return snapshot.data() as Map<String, dynamic>?;
      } else {
        print("Document does not exist.");
        return null;
      }
    } catch (e) {
      print("Error fetching default_chat_person: $e");
      return null;
    }
  }

  Future<void> addAllDefaultPersonChats() async {
    List<Map<String, String>> users = await getPersonUserIdsAndNames();

    int remainingUsers = users.length;

    for (var user in users) {
      String myUserDataId = user['userDataId']!;
      String myUserName = user['userName']!;

      bool exists = await doesUserChatExist(myUserDataId);

      if (!exists) {
        await DefaultChat.addDefaultPersonChat(
          myUserDataId: myUserDataId,
          myUserName: myUserName,
          userType: 'person',
        );
      }

      remainingUsers--;
      print('Remaining users to add: $remainingUsers out of ${users.length}');
    }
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

  Future<bool> doesUserChatExist(String userDataId) async {
    try {
      CollectionReference chatCollection = FirebaseFirestore.instance
          .collection('userChats');

      DocumentSnapshot docSnapshot = await chatCollection.doc(userDataId).get();

      return docSnapshot.exists;
    } catch (e) {
      print('Error checking if user chat exists: $e');
      return false; // Return false in case of an error
    }
  }
}
