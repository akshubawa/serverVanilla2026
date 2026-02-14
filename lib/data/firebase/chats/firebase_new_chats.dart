import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dio/dio.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:servervanilla2026/config/constants/api_keys.dart';
import 'package:servervanilla2026/data/firebase/chats/sub_chats/book_slot_chats.dart';
import 'package:servervanilla2026/data/firebase/chats/sub_chats/change_useroles.dart';

import 'package:servervanilla2026/data/firebase/chats/sub_chats/generateimage_chats.dart';
import 'package:servervanilla2026/data/firebase/chats/sub_chats/register_user.dart';
import 'package:servervanilla2026/data/firebase/chats/sub_chats/show_products.dart';
import 'package:servervanilla2026/data/firebase/chats/sub_chats/sourcingastro_chats.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_usertimeslots.dart';

class NewFirebaseChats {
  static final fireStoreChatCollection = FirebaseFirestore.instance.collection(
    "userChats",
  );

  static Future<String> addChatUser({
    required String userDataId,
    // required String pageId,
    required Timestamp time,
    // required String otherUName,
    required String otherUserDataId,
    required String otherUserName,
    required String promptOrPost,
    required String username,
    required String sessionId,
    required bool isPost,
  }) async {
    CollectionReference chatusersCollection = fireStoreChatCollection;

    DocumentSnapshot userSnapshot = await chatusersCollection
        .doc(userDataId)
        .get();
    if (!userSnapshot.exists) {
      await chatusersCollection.doc(userDataId).set({
        "userDataId": userDataId,
        "userName": username,
      });
    }

    DocumentReference userDocument = chatusersCollection.doc(userDataId);

    DocumentSnapshot pageSnapshot = await userDocument
        .collection('users')
        .doc(otherUserDataId)
        .get();
    if (!pageSnapshot.exists) {
      await userDocument.collection('users').doc(otherUserDataId).set({
        // "pageId": pageId,
        "userName": otherUserName,
        "userDataId": otherUserDataId,
      }); // Empty page document
    }

    DocumentReference pageDocument = userDocument
        .collection('users')
        .doc(otherUserDataId);

    CollectionReference sessionCollection = pageDocument.collection('session');
    String newSessionId;
    if (sessionId.isEmpty) {
      DocumentReference newSessionDocRef = await sessionCollection.add({
        'sessionId': '', // Start with an empty string for sessionId
        'sessionPrompt': promptOrPost,
        'timeStamp': time,
      });

      newSessionId = newSessionDocRef.id;

      await newSessionDocRef.update({'sessionId': newSessionId});
    } else {
      newSessionId = sessionId;
      sessionCollection.doc(sessionId).set({
        'sessionId': sessionId,
        'sessionPrompt': promptOrPost,
        'timeStamp': time,
      });
    }

    return newSessionId;
  }

  static Future<void> addChatPage({
    required String myUserDataId,
    // required String otherUserDataId,
    required String otherUserName,
    required String otherUserDataId,
    required String myUserName,
  }) async {
    CollectionReference chatusersCollection = fireStoreChatCollection;

    DocumentSnapshot userSnapshot = await chatusersCollection
        .doc(myUserDataId)
        .get();

    await chatusersCollection.doc(myUserDataId).set({
      "userDataId": myUserDataId,
      "userName": myUserName,
    }, SetOptions(merge: true));

    DocumentReference userDocument = chatusersCollection.doc(myUserDataId);

    DocumentSnapshot pageSnapshot = await userDocument
        .collection('users')
        .doc(otherUserDataId)
        .get();
    if (!pageSnapshot.exists) {
      await userDocument.collection('users').doc(otherUserDataId).set({
        // "pageId": otherPageId,
        "userName": otherUserName,
        "userDataId": otherUserDataId,
      });
    }
  }

  static Future<String> addSession({
    required String userDataId,
    required String otherUserDataId,
    // required String pageId,
    required String sessionId,
    required String promptOrPost,
    required Timestamp time,
  }) async {
    CollectionReference chatusersCollection = fireStoreChatCollection;

    DocumentReference userDocument = chatusersCollection.doc(userDataId);
    DocumentReference pageDocument = userDocument
        .collection('users')
        .doc(otherUserDataId);
    CollectionReference sessionCollection = pageDocument.collection('session');

    String newSessionId;
    if (sessionId.isEmpty) {
      DocumentReference newSessionDocRef = await sessionCollection.add({
        'sessionId': '', // Start with an empty string for sessionId
        'sessionPrompt': promptOrPost,
        'timeStamp': time,
      });

      newSessionId = newSessionDocRef.id;

      await newSessionDocRef.update({'sessionId': newSessionId});
    } else {
      newSessionId = sessionId;
      sessionCollection.doc(sessionId).set({
        'sessionId': sessionId,
        'sessionPrompt': promptOrPost,
        'timeStamp': time,
      });
      SetOptions(merge: true);
    }
    return newSessionId;
  }

  static Future<String> addChat({
    required String userDataId,
    required String otherUserDataId,
    required String sessionId,
    required String appResponse,
    required String userInput,
    required String messageType,
    required bool isSent,
  }) async {
    String chatId = "";
    final newChats = await fireStoreChatCollection
        .doc(userDataId)
        .collection('users')
        .doc(otherUserDataId)
        .collection('session')
        .doc(sessionId)
        .collection(isSent ? "chatsSent" : 'chatsReceived')
        .add({
          "userInput": userInput,
          "appResponse": appResponse,
          "chatId": "",
          "messageType": messageType,
          "timeStamp": Timestamp.now(),
        })
        .then((DocumentReference doc) {
          chatId = doc.id;
          fireStoreChatCollection
              .doc(userDataId)
              .collection('users')
              .doc(otherUserDataId)
              .collection('session')
              .doc(sessionId)
              .collection(isSent ? "chatsSent" : 'chatsReceived')
              .doc(doc.id)
              .update({"chatId": doc.id});
        });

    return chatId;
  }

  static Future<String> addOtherChat({
    required String userDataId,
    required String otherUserDataId,
    required String sessionId,
    required String appResponse,
    required String userInput,
    required String exsistingChatId,
    required String messageType,
    required bool isSent,
  }) async {
    String chatId = exsistingChatId.isEmpty ? "" : exsistingChatId;
    final newChats = await fireStoreChatCollection
        .doc(userDataId)
        .collection('users')
        .doc(otherUserDataId)
        .collection('session')
        .doc(sessionId)
        .collection(isSent ? "chatsReceived" : 'chatsSent')
        .doc(chatId)
        .set({
          "userInput": userInput,
          "appResponse": appResponse,
          "chatId": chatId,
          "messageType": messageType,
          "timeStamp": Timestamp.now(),
        });
    return chatId;
  }

  static Future<void> addSessionPrompt({
    required String userDataId,
    required String otherUserDataId,
    required String sessionId,
    required String systemPrompt,
    String userRole = "",
    String roleDescription = "",
    required bool isBackStory,
  }) async {
    String backStory = "";

    backStory = systemPrompt;
    if (userRole.isNotEmpty || roleDescription.isNotEmpty) {
      backStory = "Role : \n$userRole \nRole Description: \n$roleDescription";
    }

    final newPrompt = await fireStoreChatCollection
        .doc(userDataId)
        .collection('users')
        .doc(otherUserDataId)
        .collection('session')
        .doc(sessionId)
        .collection("system_prompt")
        .doc("system_prompt")
        .set({"system_prompt": backStory, "isBackStory": isBackStory});
  }

  static Future<void> updateChatTimestamp({
    required String userDataId,
    required Timestamp newTime,
    required String userName,
  }) async {
    CollectionReference chatusersCollection = fireStoreChatCollection;

    DocumentReference userDocument = chatusersCollection.doc(userDataId);

    // Update or set the timeStamp field
    await userDocument.set({
      'chatTimeStamp': newTime,
      'latestChat': userName,
    }, SetOptions(merge: true));
  }

  static Future<void> updateChatTimeStamp({
    required String userDataId,
    required Timestamp sessionTime,
    required Timestamp chatTime,
    required String userName,
  }) async {
    CollectionReference chatusersCollection = fireStoreChatCollection;
    DocumentReference userDocument = chatusersCollection.doc(userDataId);

    // Update all fields in a single Firestore call
    await userDocument.set({
      'sessionTimeStamp': sessionTime,
      'chatTimeStamp': chatTime,
      'latestChat': userName,
    }, SetOptions(merge: true));
  }

  static Future<void> updateMyUserChatTimestamp({
    required String userDataId,
    required String otherDataId,
    required Timestamp newTime,
  }) async {
    CollectionReference chatusersCollection = fireStoreChatCollection;

    DocumentReference userDocument = chatusersCollection
        .doc(userDataId)
        .collection('users')
        .doc(otherDataId);

    // Update or set the timeStamp field
    await userDocument.set({'chatTimeStamp': newTime}, SetOptions(merge: true));
  }

  static Future<void> updateSessionTimestamp({
    required String userDataId,
    required String otherUserDataId,
    required String sessionId,
    required Timestamp newTime,
  }) async {
    CollectionReference chatusersCollection = fireStoreChatCollection;

    DocumentReference userDocument = chatusersCollection.doc(userDataId);
    DocumentReference pageDocument = userDocument
        .collection('users')
        .doc(otherUserDataId);
    DocumentReference sessionDocument = pageDocument
        .collection('session')
        .doc(sessionId);

    // Update only the timeStamp field
    await sessionDocument.update({'timeStamp': newTime});
  }

  static Future<Map<String, dynamic>> fetchSessionPrompt({
    required String userDataId,
    required String otherUserDataId,
    required String sessionId,
    Map<String, dynamic> defaultPrompt = const {
      "system_prompt":
          "I am the user of sourcing vanilla and just looking for answers",
      "isBackStory": true,
    },
  }) async {
    try {
      CollectionReference systemPromptCollection = FirebaseFirestore.instance
          .collection('userChats')
          .doc(userDataId)
          .collection('users')
          .doc(otherUserDataId)
          .collection('session')
          .doc(sessionId)
          .collection('system_prompt');

      DocumentSnapshot documentSnapshot = await systemPromptCollection
          .doc('system_prompt')
          .get();

      if (documentSnapshot.exists && documentSnapshot.data() != null) {
        return documentSnapshot.data() as Map<String, dynamic>;
      } else {
        return defaultPrompt;
      }
    } catch (e) {
      return defaultPrompt;
    }
  }

  static Future<void> updateOtherChat({
    required String otherUserDataId,
    required String myUserDataId,
    required String sessionId,
    required bool isSent,
    required String chatId,
    required String prompt,
    required String messageType,
    required response,
  }) async {
    String sessionCollectionName = isSent ? 'chatsReceived' : 'chatsSent';

    await fireStoreChatCollection
        .doc(otherUserDataId)
        .collection('users')
        .doc(myUserDataId)
        .collection('session')
        .doc(sessionId)
        .collection(sessionCollectionName)
        .doc(chatId)
        .set({
          "userInput": prompt,
          "appResponse": response,
          "chatId": chatId,
          "timeStamp": Timestamp.now(),
          "messageType": messageType,
        }, SetOptions(merge: true));
  }

  static Future<List<String>> getChatsUserNames() async {
    List<String> userNames = [];
    FirebaseFirestore firestore = FirebaseFirestore.instance;

    CollectionReference userChatsCollection = fireStoreChatCollection;

    QuerySnapshot querySnapshot = await userChatsCollection.get();

    for (var doc in querySnapshot.docs) {
      // Use null-aware operator to safely access data
      final data = doc.data() as Map<String, dynamic>?;

      // Check if data is not null and contains 'userName'
      if (data != null && data.containsKey('userName')) {
        String? userName = data['userName'] as String?;
        if (userName != null) {
          userNames.add(userName);
        }
      }
      // If 'userName' is missing or null, we simply skip it
    }

    return userNames;
  }

  static Future<Map<String, dynamic>> addOpenAiMessage({
    required List responses,
    required String myUserDataId,
    required String otherUserDataId,
    required String otherUserId,
    required String sessionId,
    required String prompt,
    required String backStory,
    required bool isSent,
    required String chatId,
    required String messageType,
    required List<Map<String, dynamic>> previousChats,
    String userRole = "",
    String roleDescription = "",
    String backText = "",
    String askedUser = "",
    String otherUser = "",
  }) async {
    DocumentReference<Map<String, dynamic>> newChatsDocRef;
    String modifiedPrompt = "";
    if (backText.isEmpty) {
      modifiedPrompt = prompt;
    } else {
      modifiedPrompt = prompt;
    }

    // generating in my chats
    newChatsDocRef = await fireStoreChatCollection
        .doc(myUserDataId)
        .collection('users')
        .doc(otherUserDataId)
        .collection('session')
        .doc(sessionId)
        .collection('openAiGenerated')
        .add({
          "prompt": modifiedPrompt,
          "response": "",
          "createTime": Timestamp.now(),
          "status": {"completeTime": Timestamp.now()},
        });

    // getting the OpenAI response
    String response = await getOpenAiResponse(
      prompt: modifiedPrompt,
      backStory: backStory,
      responses: responses,
      otherUserId: otherUserId,
      previousChats: previousChats,
      userName: otherUser,
      userDataId: myUserDataId,
      sessionId: sessionId,
      otherUserDataId: otherUserDataId,
      myselfUserName: askedUser,
    );

    // updating the response
    await newChatsDocRef.update({
      "response": response,
      "status": {"completeTime": Timestamp.now()},
    });

    String createdChatId = newChatsDocRef.id;
    if (!isSent) {
      await fireStoreChatCollection
          .doc(myUserDataId)
          .collection('users')
          .doc(otherUserDataId)
          .collection('session')
          .doc(sessionId)
          .collection(isSent ? 'chatsSent' : 'chatsReceived')
          .doc(chatId)
          .update({"userInput": prompt});
      prompt = "";
      await fireStoreChatCollection
          .doc(myUserDataId)
          .collection('users')
          .doc(otherUserDataId)
          .collection('session')
          .doc(sessionId)
          .collection(isSent ? 'chatsSent' : 'chatsReceived')
          .doc(createdChatId)
          .set({
            "userInput": prompt,
            "appResponse": response,
            "chatId": createdChatId,
            "messageType": messageType,
            "timeStamp": Timestamp.now(),
          });
      // createdChatId = chatId;
    } else {
      await fireStoreChatCollection
          .doc(myUserDataId)
          .collection('users')
          .doc(otherUserDataId)
          .collection('session')
          .doc(sessionId)
          .collection(isSent ? 'chatsSent' : 'chatsReceived')
          .doc(createdChatId)
          .set({
            "userInput": prompt,
            "appResponse": response,
            "chatId": createdChatId,
            "messageType": messageType,
            "timeStamp": Timestamp.now(),
          });
    }
    // Returning chatId and response
    return {"chatId": createdChatId, "response": response};
  }

  static Future<String> getOpenAiResponse({
    required String prompt,
    required String backStory,
    required List responses,
    required List<Map<String, dynamic>> previousChats,
    required String userName,
    required String userDataId,
    required String myselfUserName,
    required String otherUserDataId,
    required String otherUserId,
    required String sessionId,
    // required String otherUserDataId,
  }) async {
    final openApiKey = ApiKeys.openAiApiKey;
    final dio = Dio();
    try {
      List<Map<String, dynamic>> messages = [];

      Map<String, dynamic> systemText = {};
      bool hasTimeSlots = await FirebaseUserTimeSlots.checkUserHasTimeSlots(
        otherUserId,
      );

      String timeSlotsInfo = "";
      String? userService = await FirebaseUserData.fetchUserServicesWithNames(
        otherUserDataId,
      );

      String? userProducts = await FirebaseUserData.fetchUserProductsWithNames(
        otherUserDataId,
      );

      if (myselfUserName.contains('anonymous')) {
        if (userService != null || userProducts != null) {
          systemText = {
            "role": "system",
            "content":
                "${userProducts ?? ""}\n ${userService ?? ""} \n$backStory",
          };
        } else {
          systemText = {
            "role": "system",
            "content":
                "\nWhile having the conversation, understand what the user is looking for by asking open-ended questions and offering helpful suggestions. Once you have a understanding of their needs, collect their details such as name, email, and phone number. Make sure to ask for the email address and validate its format, and confirm that the phone number provided is exactly 10 digits long. Once you've gathered these details, respond only as 'Store user details' and instruct the user to log in from the drawer on the right. Let the user know that after logging in, they can expect a response soon. Be patient, understanding, and engaging throughout the conversation. $backStory",
          };
        }
      } else if (hasTimeSlots) {
        List<Map<String, dynamic>> timeSlots =
            await FirebaseUserTimeSlots.fetchAvailableTimeSlots(otherUserId);
        if (timeSlots.isNotEmpty) {
          final DateFormat formatter = DateFormat('yyyy-MM-dd HH:mm');

          for (var slot in timeSlots) {
            DateTime startTime = (slot['available_start_time'] as Timestamp)
                .toDate();
            DateTime endTime = (slot['available_end_time'] as Timestamp)
                .toDate();

            String slotId = slot['slot_id'] ?? "";
            String formattedStart = formatter.format(startTime);
            String formattedEnd = formatter.format(endTime);

            timeSlotsInfo +=
                "- Available from $formattedStart to $formattedEnd with TimeSlot Id : $slotId";
          }
          DateTime now = DateTime.now();
          String formattedDateTime = DateFormat(
            'yyyy-MM-dd HH:mm:ss',
          ).format(now);

          systemText = {
            "role": "system",
            "content":
                "$backStory\n\nAdditional Context: \nCurrent Date & Time of user: $formattedDateTime \nAvailable time slots for scheduling. If the conversation involves booking or scheduling, you must use the following availability: \n$timeSlotsInfo",
          };
          if (userService != null || userProducts != null) {
            systemText = {
              "role": "system",
              "content":
                  "${userProducts ?? ""}\n ${userService ?? ""} \n\n $backStory\n\nAdditional Context: \nCurrent Date & Time of user: $formattedDateTime \nAvailable time slots for scheduling. If the conversation involves booking or scheduling, you must use the following availability: \n$timeSlotsInfo",
            };
          }
        } else {
          systemText = {"role": "system", "content": backStory};
          if (userService != null || userProducts != null) {
            systemText = {
              "role": "system",
              "content":
                  "${userProducts ?? ""}\n ${userService ?? ""} \n$backStory",
            };
          }
        }
      } else {
        systemText = {"role": "system", "content": backStory};
        if (userService != null || userProducts != null) {
          systemText = {
            "role": "system",
            "content":
                "${userProducts ?? ""} \n${userService ?? ""} \n$backStory",
          };
        }
      }

      messages.add(systemText);

      print("This is System Text\n$systemText");

      if (previousChats.isNotEmpty) {
        for (var chat in previousChats) {
          messages.add({"role": "user", "content": chat["userInput"]});
          messages.add({"role": "assistant", "content": chat["appResponse"]});
        }
      }

      if (messages.length == 1) {
        messages.add({
          "role": "user",
          "content":
              "Respond to this user input $prompt then ask the first question",
        });
      } else {
        messages.add({"role": "user", "content": prompt});
      }

      await ChangeUserRoleUserChat.checkIfRoleChange(
        openApiKey: openApiKey,
        dio: dio,
        userDataId: userDataId,
        otherUserDataId: otherUserDataId,
        myselfUserName: myselfUserName,
        userName: userName,
        sessionId: sessionId,
        content: prompt,
        messages: messages,
      );

      // if(roleChange != null){
      //   print("This is inside roleChange roleChange != null");
      //   return "Would you like to chat further with $roleChange";
      // }

      final response = await dio.post(
        'https://api.openai.com/v1/chat/completions',
        options: Options(
          headers: {
            "Content-Type": " application/json",
            "Authorization": "Bearer $openApiKey",
          },
        ),
        data: jsonEncode({
          "temperature": 0.6,
          "model": "gpt-4o-mini",
          "messages": messages,
        }),
      );

      final responseData = jsonDecode(response.toString());
      var content = responseData['choices'][0]['message']['content'] as String;

      print("This is content $content");

      if (content.contains('Store user details')) {
        String anonymousUserDemandResponse =
            await RegisterUserChat.storeRegisterUserDetails(
              openApiKey: openApiKey,
              dio: dio,
              userDataId: userDataId,
              otherUserDataId: otherUserDataId,
              myselfUserName: myselfUserName,
              userName: userName,
              // previousChats: previousChats,
              content: content,
              messages: messages,
            );

        return anonymousUserDemandResponse;
      } else if (content.contains('category_id')) {
        String? collectionName =
            await FirebaseUserData.fetchUserProductsCollectionName(
              otherUserDataId,
            );

        if (collectionName != null) {
          String response = await ShowProductsChats.showProductsChats(
            openApiKey: openApiKey,
            dio: dio,
            content: content,
            prompt: prompt,
            collectionName: collectionName,
            userProducts: userProducts ?? "",
            backStory: backStory,
            previousChats: previousChats,
          );

          print("This is response $response");
          return response;
        } else {
          return "No Products Master List was found";
        }
      } else if (content.contains('Book slot')) {
        String response = await BookSlotsChats.storeBookedChats(
          openApiKey: openApiKey,
          timeSlots: timeSlotsInfo,
          dio: dio,
          userDataId: userDataId,
          otherUserId: otherUserId,
          userName: userName,
          previousChats: previousChats,
        );
        return response;
      } else if (content.contains("Conversation over")) {
        String possibleResponse =
            await SourcingAstroChats.storeSourcingAstroChats(
              openApiKey: openApiKey,
              dio: dio,
              userDataId: userDataId,
              otherUserDataId: otherUserDataId,
              myselfUserName: myselfUserName,
              userName: userName,
              previousChats: previousChats,
              content: content,
              messages: messages,
            );

        return possibleResponse;
      } else if (content.contains('generateImagePrompt')) {
        String generatedImage = await GenerateImage.generateImage(
          content: content,
        );
        return generatedImage;
      } else {
        final content =
            responseData['choices'][0]['message']['content'] as String;

        return content;
      }
    } catch (e) {
      return "";
    }
  }

  static String createMessage(List<String> productList) {
    StringBuffer message = StringBuffer(
      "Great you are already registered! Below are the on going complaints \n",
    );

    for (int i = 0; i < productList.length; i++) {
      message.writeln("${i + 1}. ${productList[i]}");
    }

    return message.toString();
  }

  static String createOtherBotMessage(
    List<String> productList,
    String userName,
  ) {
    StringBuffer message = StringBuffer(
      "Great you are already registered! Below are the on going complaints on other products : \n",
    );

    for (int i = 0; i < productList.length; i++) {
      message.writeln("${i + 1}. ${productList[i]}");
    }

    message.writeln(
      "\nYou can check out the query on the respective product bots or continue with $userName",
    );

    return message.toString();
  }

  static Future<String> getImageOpenAi({required String prompt}) async {
    const openApiKey = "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";
    final dio = Dio();
    String documentURL = "";
    try {
      final response = await dio.post(
        'https://api.openai.com/v1/images/generations',
        options: Options(
          headers: {
            "Content-Type": " application/json",
            "Authorization": "Bearer $openApiKey",
          },
        ),
        data: jsonEncode({
          "model": "dall-e-2",
          "prompt": prompt,
          'n': 1,
          "size": "1024x1024",
          'response_format': 'b64_json',
        }),
      );
      if (response.statusCode == 200) {
        var value = jsonDecode(response.toString())['data'][0]['b64_json'];
        // print(value);

        Uint8List jsonObject = base64Decode(value);

        // print("This is json $jsonObject");

        try {
          final fileName = DateTime.now().millisecondsSinceEpoch.toString();
          FirebaseStorage storage = FirebaseStorage.instance;
          Reference refe = storage.ref().child('generatedImages/$fileName');
          UploadTask uploadTask = refe.putData(jsonObject);

          TaskSnapshot snapshot = await uploadTask.whenComplete(() {});
          documentURL = await snapshot.ref.getDownloadURL();

          return documentURL;
        } catch (e) {}
        // return value;
      }
      return documentURL;
    } catch (e) {
      return "";
    }
  }

  static Future<Map<String, String>> addGeminiMessage({
    required String myUserDataId,
    required String otherPageId,
    required String sessionId,
    required String prompt,
    required String answer,
    String backText = "",
    String askedUser = "",
    String otherUser = "",
    required String backStory,
  }) async {
    String modifiedPrompt = "";
    if (backText.isEmpty) {
      modifiedPrompt =
          "This is your story :'$backStory' and this is what $askedUser asked '$prompt'now give the response";
    } else {
      modifiedPrompt =
          "This is your story :'$backStory' and this is the what $otherUser said '$backText' and this is what $askedUser asked '$prompt'now give the response";
    }

    final newChatsDocRef = await fireStoreChatCollection
        .doc(myUserDataId)
        .collection('users')
        .doc(otherPageId)
        .collection('session')
        .doc(sessionId)
        .collection('chats')
        .add({
          "userInput": prompt,
          "appResponse": "",
          "timeStamp": Timestamp.now(),
        });

    String chatId = newChatsDocRef.id;

    if (answer.isEmpty) {
      await fireStoreChatCollection
          .doc(myUserDataId)
          .collection('users')
          .doc(otherPageId)
          .collection('session')
          .doc(sessionId)
          .collection('generate')
          .doc(chatId)
          .set({"prompt": modifiedPrompt});
    } else {
      await fireStoreChatCollection
          .doc(myUserDataId)
          .collection('users')
          .doc(otherPageId)
          .collection('session')
          .doc(sessionId)
          .collection('generate')
          .doc(chatId)
          .set({"prompt": modifiedPrompt});
    }

    await Future.delayed(const Duration(seconds: 10));

    final response = await fireStoreChatCollection
        .doc(myUserDataId)
        .collection('users')
        .doc(otherPageId)
        .collection('session')
        .doc(sessionId)
        .collection('generate')
        .doc(chatId)
        .get();

    if (response.exists) {
      var responseData = response.data();

      String appResponse = responseData!["response"];
      String status = responseData["status"]["state"];

      if (status == "PROCESSING") {
        await Future.delayed(const Duration(seconds: 5));
        if (appResponse.isNotEmpty) {
          await fireStoreChatCollection
              .doc(myUserDataId)
              .collection('users')
              .doc(otherPageId)
              .collection('session')
              .doc(sessionId)
              .collection('chats')
              .doc(chatId)
              .update({"appResponse": appResponse});
        } else {}
      } else if (status == "ERROR") {
        await fireStoreChatCollection
            .doc(myUserDataId)
            .collection('users')
            .doc(otherPageId)
            .collection('session')
            .doc(sessionId)
            .collection('chats')
            .doc(chatId)
            .update({"appResponse": "Sorry can you say that again ?"});
      } else if (status == "COMPLETED") {
        if (appResponse.isNotEmpty) {
          await fireStoreChatCollection
              .doc(myUserDataId)
              .collection('users')
              .doc(otherPageId)
              .collection('session')
              .doc(sessionId)
              .collection('chats')
              .doc(chatId)
              .update({"appResponse": appResponse});
        } else {}
      } else {}

      return {"chatId": chatId, "appResponse": appResponse};
    }
    return {"chatId": "", "appResponse": ""};
  }

  static Future<List<Map<String, dynamic>>> getPageChats({
    required String userId,
  }) async {
    final querySnapshot = await fireStoreChatCollection
        .doc(userId)
        .collection('users')
        .get();

    if (querySnapshot.docs.isEmpty) {
      return []; // Return an empty list if no documents are found
    }

    return querySnapshot.docs.map((doc) => doc.data()).toList();
  }

  static Future<List<Map<String, dynamic>>> getAdminSessionChats({
    required String userId,
    required String otherUserDataId,
    required bool isSent,
  }) async {
    final sessionQuerySnapshot = await fireStoreChatCollection
        .doc(userId)
        .collection('users')
        .doc(otherUserDataId)
        .collection('session')
        .get();

    final validSessions = <Map<String, dynamic>>[];
    String subCollectionName = isSent ? "chatsSent" : "chatsReceived";
    await Future.forEach(sessionQuerySnapshot.docs, (sessionDoc) async {
      final chatsSentSnapshot = await sessionDoc.reference
          .collection(subCollectionName)
          .get();
      if (chatsSentSnapshot.docs.isNotEmpty) {
        validSessions.add(sessionDoc.data());
      }
    });
    return validSessions;
  }

  static Future<Map<String, int>> getTotalChatsCount({
    required String userId,
    required String otherUserDataId,
  }) async {
    final userDocRef = fireStoreChatCollection.doc(userId);
    final userDocSnapshot = await userDocRef.get();
    if (!userDocSnapshot.exists)
      return {'totalChatsSent': 0, 'totalChatsReceived': 0};

    final pageDocRef = userDocRef.collection('users').doc(otherUserDataId);
    final pageDocSnapshot = await pageDocRef.get();
    if (!pageDocSnapshot.exists)
      return {'totalChatsSent': 0, 'totalChatsReceived': 0};

    int totalChatsSent = 0;
    int totalChatsReceived = 0;

    final allSessionsQuery = await pageDocRef.collection('session').get();

    for (final sessionDoc in allSessionsQuery.docs) {
      final chatsSentSnapshot = await sessionDoc.reference
          .collection("chatsSent")
          .get();
      final chatsReceivedSnapshot = await sessionDoc.reference
          .collection("chatsReceived")
          .get();

      totalChatsSent += chatsSentSnapshot.docs.length;
      totalChatsReceived += chatsReceivedSnapshot.docs.length;
    }

    return {
      'totalChatsSent': totalChatsSent,
      'totalChatsReceived': totalChatsReceived,
    };
  }

  static Future<List<Map<String, dynamic>>> getSessionChats({
    required String userId,
    required String otherUserDataId,
    int limit =
        1, // Default to fetching only 1 session, increases on "Load More"
  }) async {
    final userDocRef = fireStoreChatCollection.doc(userId);
    final userDocSnapshot = await userDocRef.get();
    if (!userDocSnapshot.exists) return [];

    final pageDocRef = userDocRef.collection('users').doc(otherUserDataId);
    final pageDocSnapshot = await pageDocRef.get();
    if (!pageDocSnapshot.exists) return [];

    // Query sessions with limit
    final sessionQuerySnapshot = await pageDocRef
        .collection('session')
        .orderBy('timeStamp', descending: true)
        .limit(limit) // Fetch sessions based on dynamic limit
        .get();

    if (sessionQuerySnapshot.docs.isEmpty) return [];

    List<Map<String, dynamic>> sessionsWithChats = [];

    for (final sessionDoc in sessionQuerySnapshot.docs) {
      final sessionData = sessionDoc.data();

      final List<Map<String, dynamic>> chatsSent = [];
      final chatsSentSnapshot = await sessionDoc.reference
          .collection("chatsSent")
          .get();
      for (final chatDoc in chatsSentSnapshot.docs) {
        chatsSent.add(chatDoc.data());
      }

      final List<Map<String, dynamic>> chatsReceived = [];
      final chatsReceivedSnapshot = await sessionDoc.reference
          .collection("chatsReceived")
          .get();
      for (final chatDoc in chatsReceivedSnapshot.docs) {
        chatsReceived.add(chatDoc.data());
      }

      sessionData['chatsSent'] = chatsSent;
      sessionData['chatsReceived'] = chatsReceived;
      sessionsWithChats.add(sessionData);
    }

    return sessionsWithChats;
  }

  static Future<bool> chatUserExsists({required String userDataId}) async {
    DocumentReference documentReference = fireStoreChatCollection.doc(
      userDataId,
    );
    DocumentSnapshot snapshot = await documentReference.get();
    return snapshot.exists;
  }

  static Future<List<Map<String, dynamic>>> getFutureChats({
    required String userId,
    required String otherUserDataId,
    required String sessionId,
    required bool isSent,
  }) async {
    final querySnapshot = await fireStoreChatCollection
        .doc(userId)
        .collection('users')
        .doc(otherUserDataId)
        .collection('session')
        .doc(sessionId)
        .collection(isSent ? "chatsSent" : "chatsReceived")
        .orderBy("timeStamp", descending: false)
        .get();

    return querySnapshot.docs.map((doc) => doc.data()).toList();
  }

  static Future<List<Map<String, dynamic>>> getFutureChatsByPageName({
    required String userId,
    required String userName,
    required String sessionId,
  }) async {
    final pageQuerySnapshot = await fireStoreChatCollection
        .doc(userId)
        .collection('users')
        .where('userName', isEqualTo: userName)
        .limit(1)
        .get();

    if (pageQuerySnapshot.docs.isEmpty) {
      return [];
    }

    final otherUserDataId = pageQuerySnapshot.docs.first.id;

    final querySnapshot = await fireStoreChatCollection
        .doc(userId)
        .collection('users')
        .doc(otherUserDataId)
        .collection('session')
        .doc(sessionId)
        .collection("chats")
        .orderBy("timeStamp", descending: false)
        .get();

    return querySnapshot.docs.map((doc) => doc.data()).toList();
  }

  static Future<int> getChatsPageCount(String userDataId) async {
    try {
      // Reference to the userChats collection
      CollectionReference userChatsCollection = fireStoreChatCollection;

      DocumentReference userDocument = userChatsCollection.doc(userDataId);

      QuerySnapshot pagesSnapshot = await userDocument
          .collection('users')
          .get();

      return pagesSnapshot.size;
    } catch (e) {
      return 0; // Return 0 if there's an error
    }
  }

  static Future<int> getTotalLikedProfileCount(String userDataId) async {
    try {
      CollectionReference userDataCollection = FirebaseFirestore.instance
          .collection('userData');
      DocumentReference userDocument = userDataCollection.doc(userDataId);
      QuerySnapshot likedProfileSnapshot = await userDocument
          .collection('otherslikedProfile')
          .get();
      int totalLikedCount = 0;
      for (QueryDocumentSnapshot likedProfileDoc in likedProfileSnapshot.docs) {
        Map<String, dynamic> likedProfileData =
            likedProfileDoc.data() as Map<String, dynamic>;

        if (likedProfileData.containsKey('superLiked') &&
            likedProfileData['superLiked'] == true) {
          totalLikedCount++;
        }

        if (likedProfileData.containsKey('liked') &&
            likedProfileData['liked'] == true) {
          totalLikedCount++;
        }
      }

      return totalLikedCount;
    } catch (e) {
      return 0; // Return 0 if there's an error
    }
  }

  static Future<void> updateChatUser({
    required String userDataId,
    required String newUserName,
  }) async {
    try {
      DocumentReference userDocRef = fireStoreChatCollection.doc(userDataId);

      // Check if the document exists
      DocumentSnapshot userDocSnapshot = await userDocRef.get();

      if (userDocSnapshot.exists) {
        await userDocRef.update({'userName': newUserName});
      } else {}
    } catch (e) {}
  }

  static Future<void> updatePageName({
    required String pageDocumentId,
    required String newPageName,
  }) async {
    try {
      QuerySnapshot usersSnapshot = await fireStoreChatCollection.get();

      bool pageFound = false;

      for (QueryDocumentSnapshot userDoc in usersSnapshot.docs) {
        DocumentReference pageDocRef = userDoc.reference
            .collection('users')
            .doc(pageDocumentId);

        DocumentSnapshot pageDocSnapshot = await pageDocRef.get();

        if (pageDocSnapshot.exists) {
          await pageDocRef.update({'userName': newPageName});

          pageFound = true;
          break;
        }
      }

      if (!pageFound) {}
    } catch (e) {}
  }

  static Future<List<Map<String, dynamic>>> getAllChatUsersCheck() async {
    try {
      CollectionReference userDataCollection = fireStoreChatCollection;

      QuerySnapshot querySnapshot = await userDataCollection.get();

      List<Map<String, dynamic>> userDataList = [];

      for (QueryDocumentSnapshot document in querySnapshot.docs) {
        Map<String, dynamic> data = document.data() as Map<String, dynamic>;

        // Extract only the required fields
        userDataList.add({
          'userDataId': data['userDataId'],
          'userName': data['userName'],
        });
      }

      return userDataList;
    } catch (e) {
      return [];
    }
  }

  static Future<bool> doesChatDocumentExist(String docID) async {
    try {
      CollectionReference collection = fireStoreChatCollection;

      DocumentSnapshot docSnapshot = await collection.doc(docID).get();

      return docSnapshot.exists;
    } catch (e) {
      // Handle any errors that occur during the process
      return false;
    }
  }

  static Future<void> deleteChatUser({required String userDataId}) async {
    try {
      DocumentReference userDocRef = fireStoreChatCollection.doc(userDataId);

      await _deleteSubcollections(userDocRef);

      await userDocRef.delete();
    } catch (e) {}
  }

  static Future<void> _deleteSubcollections(DocumentReference docRef) async {
    QuerySnapshot pagesSnapshot = await docRef.collection('users').get();
    for (QueryDocumentSnapshot pageDoc in pagesSnapshot.docs) {
      DocumentReference pageDocRef = pageDoc.reference;

      QuerySnapshot sessionsSnapshot = await pageDocRef
          .collection('session')
          .get();
      for (QueryDocumentSnapshot sessionDoc in sessionsSnapshot.docs) {
        DocumentReference sessionDocRef = sessionDoc.reference;

        await _deleteIfExists(sessionDocRef.collection('openAiGenerated'));
        await _deleteIfExists(sessionDocRef.collection('system_prompt'));
        await _deleteIfExists(sessionDocRef.collection('chatsSent'));
        await _deleteIfExists(sessionDocRef.collection('chatsReceived'));

        await sessionDocRef.delete();
      }

      await pageDocRef.delete();
    }
  }

  static Future<void> _deleteIfExists(CollectionReference collection) async {
    QuerySnapshot querySnapshot = await collection.get();
    if (querySnapshot.docs.isNotEmpty) {
      for (QueryDocumentSnapshot doc in querySnapshot.docs) {
        await doc.reference.delete();
      }
    }
  }

  static Future<void> deletePageForUser({
    required String chatUserId,
    required String pageDocumentId,
  }) async {
    try {
      // Reference the specific user document using the chatUserId
      DocumentReference userDocRef = fireStoreChatCollection.doc(chatUserId);

      // Reference the specific page document within the user's users subcollection
      DocumentReference pageDocRef = userDocRef
          .collection('users')
          .doc(pageDocumentId);

      // Get the document to check if it exists
      DocumentSnapshot pageDocSnapshot = await pageDocRef.get();

      if (pageDocSnapshot.exists) {
        // Delete subcollections if needed (if your implementation includes subcollections)
        await _deletePageSubcollections(pageDocRef);

        // Delete the page document itself
        await pageDocRef.delete();
      } else {}
    } catch (e) {}
  }

  static Future<void> deletePages({required String pageDocumentId}) async {
    try {
      QuerySnapshot usersSnapshot = await fireStoreChatCollection.get();

      for (QueryDocumentSnapshot userDoc in usersSnapshot.docs) {
        DocumentReference pageDocRef = userDoc.reference
            .collection('users')
            .doc(pageDocumentId);

        DocumentSnapshot pageDocSnapshot = await pageDocRef.get();

        if (pageDocSnapshot.exists) {
          await _deletePageSubcollections(pageDocRef);

          await pageDocRef.delete();
          break;
        }
      }
    } catch (e) {}
  }

  static Future<void> _deletePageSubcollections(
    DocumentReference pageDocRef,
  ) async {
    QuerySnapshot sessionsSnapshot = await pageDocRef
        .collection('session')
        .get();

    for (QueryDocumentSnapshot sessionDoc in sessionsSnapshot.docs) {
      DocumentReference sessionDocRef = sessionDoc.reference;

      await _deleteSessionSubcollections(sessionDocRef);

      await sessionDocRef.delete();
    }
  }

  static Future<void> _deleteSessionSubcollections(
    DocumentReference sessionDocRef,
  ) async {
    List<String> subcollections = [
      'openAiGenerated',
      'system_prompt',
      'chatsSent',
      'chatsReceived',
    ];

    // Iterate over each subcollection and delete its documents
    for (String subcollectionName in subcollections) {
      CollectionReference subcollectionRef = sessionDocRef.collection(
        subcollectionName,
      );
      await _deleteAllDocumentsInCollection(subcollectionRef);
    }
  }

  static Future<void> _deleteAllDocumentsInCollection(
    CollectionReference collection,
  ) async {
    QuerySnapshot querySnapshot = await collection.get();
    if (querySnapshot.docs.isNotEmpty) {
      for (QueryDocumentSnapshot doc in querySnapshot.docs) {
        // Delete the document
        await doc.reference.delete();
      }
    }
  }

  static Future<String> checkChatsUserNameExists(String userName) async {
    try {
      QuerySnapshot querySnapshot = await fireStoreChatCollection
          .where('userName', isEqualTo: userName)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        String userId = querySnapshot.docs.first.get('userDataId');

        return 'Yes,\nThe UserName exists with the \nUserDataId: $userId';
      } else {
        return 'No,\nUserName does not exist';
      }
    } catch (e) {
      return 'An error occurred: $e';
    }
  }

  static Future<String> checkChatsUserPageNameExists({
    required String myuserName,
    required String userName,
  }) async {
    try {
      QuerySnapshot userQuerySnapshot = await fireStoreChatCollection
          .where('userName', isEqualTo: myuserName)
          .get();

      if (userQuerySnapshot.docs.isNotEmpty) {
        DocumentReference userDocRef = userQuerySnapshot.docs.first.reference;

        QuerySnapshot pageQuerySnapshot = await userDocRef
            .collection('users')
            .where('userName', isEqualTo: userName)
            .get();

        if (pageQuerySnapshot.docs.isNotEmpty) {
          return 'Yes,\nThe UserName and PageName exist';
        } else {
          return 'No,\nUserName exists but PageName does not exist';
        }
      } else {
        return 'No,\nUserName does not exist';
      }
    } catch (e) {
      return 'An error occurred: $e';
    }
  }

  static Stream<List<Map<String, dynamic>>> getAllChatsStream() {
    return fireStoreChatCollection.snapshots().map((querySnapshot) {
      return querySnapshot.docs.map((doc) => doc.data()).toList();
    });
  }

  static Stream<List<Map<String, dynamic>>> getMyChatsStream(
    List<String> userDataIds,
  ) {
    try {
      if (userDataIds.isEmpty) {
        return Stream.value([]);
      }

      return fireStoreChatCollection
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
      return Stream.value([]); // Return an empty stream if an exception occurs
    }
  }

  // static Stream<List<Map<String, dynamic>>> getMyChatsStream(
  //       List<String> userDataIds) {
  //     try {
  //       if (userDataIds.isEmpty) {
  //         return Stream.value([]); // Return empty stream if no IDs provided
  //       }

  //       // Split userDataIds into batches of 10 (Firestore's 'whereIn' limit)
  //       List<List<String>> batches = [];
  //       for (int i = 0; i < userDataIds.length; i += 10) {
  //         batches.add(userDataIds.sublist(
  //             i, i + 10 > userDataIds.length ? userDataIds.length : i + 10));
  //       }

  //       List<Stream<List<Map<String, dynamic>>>> batchStreams =
  //           batches.map((batch) {
  //         return fireStoreChatCollection
  //             .where("userDataId", whereIn: batch)
  //             .snapshots()
  //             .handleError((error, stackTrace) {})
  //             .map((querySnapshot) {
  //           if (querySnapshot.docs.isEmpty) return <Map<String, dynamic>>[];
  //           return querySnapshot.docs
  //               .map((doc) => doc.data() as Map<String, dynamic>)
  //               .toList();
  //         }) as Stream<List<Map<String, dynamic>>>; // 👈 Explicit cast here
  //       }).toList();

  //       return Stream<List<Map<String, dynamic>>>.multi((controller) async {
  //         List<Map<String, dynamic>> allChats = [];

  //         List<StreamSubscription<List<Map<String, dynamic>>>> subscriptions =
  //             batchStreams.map((stream) {
  //           return stream.listen((data) {
  //             allChats.addAll(data);
  //             controller.add(List.from(allChats));
  //           });
  //         }).toList();

  //         controller.onCancel = () {
  //           for (var subscription in subscriptions) {
  //             subscription.cancel();
  //           }
  //         };
  //       });
  //     } catch (e, stackTrace) {
  //       return Stream.value([]);
  //     }
  //   }

  static Future<void> changeChatUserDocumentId({
    required String oldUserDataId,
    required String newUserDataId,
    required String newUserName,
  }) async {
    try {
      DocumentReference oldDocRef = fireStoreChatCollection.doc(oldUserDataId);

      DocumentReference newDocRef = fireStoreChatCollection.doc(newUserDataId);

      DocumentSnapshot oldDocSnapshot = await oldDocRef.get();
      if (oldDocSnapshot.exists) {
        Map<String, dynamic> newData =
            oldDocSnapshot.data() as Map<String, dynamic>;

        newData['userDataId'] = newUserDataId;
        newData['userName'] = newUserName;

        await newDocRef.set(newData, SetOptions(merge: true));
      }

      await _copySubcollections(oldDocRef, newDocRef);

      await oldDocRef.delete();
    } catch (e) {}
  }

  static Future<void> _copySubcollections(
    DocumentReference oldDocRef,
    DocumentReference newDocRef,
  ) async {
    // Copy 'users' subcollection
    QuerySnapshot pagesSnapshot = await oldDocRef.collection('users').get();
    for (QueryDocumentSnapshot pageDoc in pagesSnapshot.docs) {
      DocumentReference oldPageDocRef = pageDoc.reference;
      DocumentReference newPageDocRef = newDocRef
          .collection('users')
          .doc(pageDoc.id);

      await newPageDocRef.set(pageDoc.data(), SetOptions(merge: true));

      // Copy 'session' subcollection under each 'users' document
      QuerySnapshot sessionsSnapshot = await oldPageDocRef
          .collection('session')
          .get();
      for (QueryDocumentSnapshot sessionDoc in sessionsSnapshot.docs) {
        DocumentReference oldSessionDocRef = sessionDoc.reference;
        DocumentReference newSessionDocRef = newPageDocRef
            .collection('session')
            .doc(sessionDoc.id);

        await newSessionDocRef.set(sessionDoc.data(), SetOptions(merge: true));

        // Copy all nested subcollections under each 'session' document
        await _copyIfExists(
          oldSessionDocRef.collection('openAiGenerated'),
          newSessionDocRef,
        );
        await _copyIfExists(
          oldSessionDocRef.collection('system_prompt'),
          newSessionDocRef,
        );
        await _copyIfExists(
          oldSessionDocRef.collection('chatsSent'),
          newSessionDocRef,
        );
        await _copyIfExists(
          oldSessionDocRef.collection('chatsReceived'),
          newSessionDocRef,
        );
      }
      QuerySnapshot memorySnapshot = await oldPageDocRef
          .collection('memory')
          .get();
      for (QueryDocumentSnapshot memoryDoc in memorySnapshot.docs) {
        DocumentReference newMemoryDocRef = newPageDocRef
            .collection('memory')
            .doc(memoryDoc.id);

        await newMemoryDocRef.set(memoryDoc.data(), SetOptions(merge: true));
      }
    }
  }

  static Future<void> cloneUsersInChatDocument({
    required String previousUserDataId,
    required String newUserDataId,
  }) async {
    try {
      QuerySnapshot mainDocsSnapshot = await fireStoreChatCollection.get();

      DocumentReference? oldUserDocRef;

      for (QueryDocumentSnapshot mainDoc in mainDocsSnapshot.docs) {
        QuerySnapshot usersSnapshot = await mainDoc.reference
            .collection("users")
            .get();

        for (QueryDocumentSnapshot userDoc in usersSnapshot.docs) {
          if (userDoc.id == previousUserDataId) {
            oldUserDocRef = userDoc.reference;
            break;
          }
        }

        if (oldUserDocRef != null) {
          break;
        }
      }

      if (oldUserDocRef == null) {
        return;
      }

      DocumentReference newUserDocRef = oldUserDocRef.parent.doc(newUserDataId);

      DocumentSnapshot oldUserDocSnapshot = await oldUserDocRef.get();
      await newUserDocRef.set(
        oldUserDocSnapshot.data(),
        SetOptions(merge: true),
      );

      await _copySubcollections(oldUserDocRef, newUserDocRef);
    } catch (e) {}
  }

  static Future<void> _copyIfExists(
    CollectionReference oldCollection,
    DocumentReference newParentDocRef,
  ) async {
    QuerySnapshot querySnapshot = await oldCollection.get();
    for (QueryDocumentSnapshot doc in querySnapshot.docs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

      await newParentDocRef
          .collection(oldCollection.id)
          .doc(doc.id)
          .set(data, SetOptions(merge: true));
    }
  }

  static Future<void> copyChatUsersToUserChats({
    required String userDataId,
    required String otherUserDataId,
  }) async {
    try {
      DocumentReference chatUserDocRef = fireStoreChatCollection.doc(
        userDataId,
      );

      DocumentSnapshot chatUserDocSnapshot = await chatUserDocRef.get();
      if (chatUserDocSnapshot.exists) {
        Map<String, dynamic> newData =
            chatUserDocSnapshot.data() as Map<String, dynamic>;

        DocumentReference userChatsBeforeDocRef = FirebaseFirestore.instance
            .collection('userChats')
            .doc(userDataId);

        await userChatsBeforeDocRef.set(newData, SetOptions(merge: true));

        await _copyChatSubcollections(chatUserDocRef, userChatsBeforeDocRef);
      } else {}
    } catch (e) {}
  }

  static Future<void> _copyChatSubcollections(
    DocumentReference oldDocRef,
    DocumentReference newDocRef,
  ) async {
    QuerySnapshot pagesSnapshot = await oldDocRef.collection('users').get();
    for (QueryDocumentSnapshot pageDoc in pagesSnapshot.docs) {
      DocumentReference oldPageDocRef = pageDoc.reference;
      DocumentReference newPageDocRef = newDocRef
          .collection('users')
          .doc(pageDoc.id);
      await newPageDocRef.set(pageDoc.data(), SetOptions(merge: true));

      QuerySnapshot sessionsSnapshot = await oldPageDocRef
          .collection('session')
          .get();
      for (QueryDocumentSnapshot sessionDoc in sessionsSnapshot.docs) {
        DocumentReference oldSessionDocRef = sessionDoc.reference;
        DocumentReference newSessionDocRef = newPageDocRef
            .collection('session')
            .doc(sessionDoc.id);
        await newSessionDocRef.set(sessionDoc.data(), SetOptions(merge: true));

        await _copyChatIfExists(
          oldSessionDocRef.collection('openAiGenerated'),
          newSessionDocRef,
        );
        await _copyChatIfExists(
          oldSessionDocRef.collection('system_prompt'),
          newSessionDocRef,
        );
        await _copyChatIfExists(
          oldSessionDocRef.collection('chatsSent'),
          newSessionDocRef,
        );
        await _copyChatIfExists(
          oldSessionDocRef.collection('chatsReceived'),
          newSessionDocRef,
        );
      }
    }
  }

  static Future<void> _copyChatIfExists(
    CollectionReference oldCollection,
    DocumentReference newParentDocRef,
  ) async {
    QuerySnapshot querySnapshot = await oldCollection.get();
    for (QueryDocumentSnapshot doc in querySnapshot.docs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

      await newParentDocRef
          .collection(oldCollection.id)
          .doc(doc.id)
          .set(data, SetOptions(merge: true));
    }
  }

  static Future<void> deleteUserDataById({
    required String prevUserDataId,
  }) async {
    try {
      bool isDeleted = false;

      DocumentReference topLevelDocRef = fireStoreChatCollection.doc(
        prevUserDataId,
      );
      DocumentSnapshot topLevelSnapshot = await topLevelDocRef.get();

      if (topLevelSnapshot.exists) {
        await _deleteDocumentWithSubcollections(topLevelDocRef);
        isDeleted = true;
      }

      QuerySnapshot mainDocsSnapshot = await fireStoreChatCollection.get();

      for (QueryDocumentSnapshot mainDoc in mainDocsSnapshot.docs) {
        QuerySnapshot usersSnapshot = await mainDoc.reference
            .collection("users")
            .get();

        for (QueryDocumentSnapshot userDoc in usersSnapshot.docs) {
          if (userDoc.id == prevUserDataId) {
            await _deleteDocumentFromUsersSubcollection(userDoc.reference);
            isDeleted = true;
            break;
          }
        }
      }

      if (!isDeleted) {}
    } catch (e) {}
  }

  static Future<void> _deleteDocumentWithSubcollections(
    DocumentReference docRef,
  ) async {
    try {
      QuerySnapshot subcollectionsSnapshot = await docRef
          .collection('session')
          .get();

      for (QueryDocumentSnapshot sessionDoc in subcollectionsSnapshot.docs) {
        await _deleteSessionDocumentWithSubcollections(sessionDoc.reference);
      }

      await docRef.delete();
    } catch (e) {}
  }

  static Future<void> _deleteDocumentFromUsersSubcollection(
    DocumentReference userDocRef,
  ) async {
    try {
      QuerySnapshot sessionSnapshot = await userDocRef
          .collection('session')
          .get();

      for (QueryDocumentSnapshot sessionDoc in sessionSnapshot.docs) {
        await _deleteSessionDocumentWithSubcollections(sessionDoc.reference);
      }

      await _deleteIfExists(userDocRef.collection('memory'));

      await userDocRef.delete();
    } catch (e) {}
  }

  static Future<void> _deleteSessionDocumentWithSubcollections(
    DocumentReference sessionDocRef,
  ) async {
    try {
      await _deleteIfExists2(sessionDocRef.collection('openAiGenerated'));
      await _deleteIfExists2(sessionDocRef.collection('system_prompt'));
      await _deleteIfExists2(sessionDocRef.collection('chatsSent'));
      await _deleteIfExists2(sessionDocRef.collection('chatsReceived'));

      await sessionDocRef.delete();
    } catch (e) {}
  }

  static Future<void> _deleteIfExists2(
    CollectionReference collectionRef,
  ) async {
    try {
      QuerySnapshot querySnapshot = await collectionRef.get();
      for (QueryDocumentSnapshot doc in querySnapshot.docs) {
        await doc.reference.delete();
      }
    } catch (e) {}
  }

  static Future<bool> checkIfExistsInUserChats({
    required String userDataId,
    required String otherUserDataId,
  }) async {
    try {
      DocumentReference userChatsDocRef = FirebaseFirestore.instance
          .collection('userChats')
          .doc(userDataId)
          .collection('users')
          .doc(otherUserDataId);

      DocumentSnapshot userChatsDocSnapshot = await userChatsDocRef.get();

      if (userChatsDocSnapshot.exists) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      return false;
    }
  }

  static Future<void> deleteSession({
    required String userDataId,
    required String otherUserDataId,
    required String sessionId,
  }) async {
    try {
      // Reference to the session document
      final sessionDocRef = fireStoreChatCollection
          .doc(userDataId)
          .collection('users')
          .doc(otherUserDataId)
          .collection('session')
          .doc(sessionId);

      // Delete the session document and its subcollections
      await _deleteSessionAndSubcollections(sessionDocRef);
    } catch (error) {}
  }

  static Future<void> _deleteSessionAndSubcollections(
    DocumentReference sessionDocRef,
  ) async {
    await _deleteSessionSubcollections(sessionDocRef);

    // Delete the session document itself
    await sessionDocRef.delete();
  }

  // static Future<void> _deleteSessionSubcollections(
  //     DocumentReference sessionDocRef) async {
  //   List<String> subcollections = [
  //     'openAiGenerated',
  //     'system_prompt',
  //     'chatsSent',
  //     'chatsReceived'
  //   ];

  //   // Iterate over each subcollection and delete its documents
  //   for (String subcollectionName in subcollections) {
  //     CollectionReference subcollectionRef =
  //         sessionDocRef.collection(subcollectionName);
  //     await _deleteAllDocumentsInCollection(subcollectionRef);
  //   }
  // }

  // static Future<void> _deleteAllDocumentsInCollection(
  //     CollectionReference collection) async {
  //   QuerySnapshot querySnapshot = await collection.get();
  //   if (querySnapshot.docs.isNotEmpty) {
  //     for (QueryDocumentSnapshot doc in querySnapshot.docs) {
  //       // Delete the document
  //       await doc.reference.delete();
  //     }
  //   }
  // }

  static Future<void> updateMemoryDetails({
    required String newDocId,
    required String userDataId,
    required String otherUserDataId,
    required String placeOfBirth,
    required String dateOfBirth,
    required String timeOfBirth,
    required String gender,
    required String country,
    required String name,
    required String relationship,
    required CollectionReference memoryCollection,
  }) async {
    Map<String, String?> birthDetails = {
      'placeOfBirth': placeOfBirth,
      'dateOfBirth': dateOfBirth,
      'timeOfBirth': timeOfBirth,
      'gender': gender,
      'country': country,
      'name': name,
      'relationship': relationship,
      'type': 'birthDetails',
    };

    await memoryCollection.doc(newDocId).set(birthDetails);
  }

  static Future<List<Map<String, dynamic>>?> fetchBirthDetails({
    required String userDataId,
    required String otherUserDataId,
  }) async {
    // Reference to the memory collection
    CollectionReference memoryCollection = fireStoreChatCollection
        .doc(userDataId)
        .collection('users')
        .doc(otherUserDataId)
        .collection('memory');

    // Query to get documents where 'type' is 'birthDetails'
    QuerySnapshot querySnapshot = await memoryCollection
        .where('type', isEqualTo: 'birthDetails')
        .get();

    // If no documents were found, return null
    if (querySnapshot.docs.isEmpty) {
      return null;
    }

    // Convert the documents to a list of maps
    List<Map<String, dynamic>> birthDetailsList = querySnapshot.docs.map((doc) {
      return doc.data() as Map<String, dynamic>;
    }).toList();

    return birthDetailsList;
  }

  static Future<void> addDemands({
    required String userDataId,
    required String otherUserDataId,
  }) async {}

  static Future<void> markSessionAsDeleted({
    required String userDataId,
    required String otherUserDataId,
    required String sessionId,
  }) async {
    // Reference to the session document
    final sessionDoc = fireStoreChatCollection
        .doc(userDataId)
        .collection('users')
        .doc(otherUserDataId)
        .collection('session')
        .doc(sessionId);

    // Update the session document with markAsDeleted field
    await sessionDoc
        .update({"markAsDeleted": true})
        .then((_) {})
        .catchError((error) {});
  }
}
