import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class RegisterUserChat {
  static Future<String> storeRegisterUserDetails({
    required String openApiKey,
    required Dio dio,
    required String userDataId,
    required String otherUserDataId,
    required String myselfUserName,
    required String userName,
    // required List<Map<String, dynamic>> previousChats,
    required String content,
    required List<Map<String, dynamic>> messages,
  }) async {
    try {
      final fireStoreChatCollection =
          FirebaseFirestore.instance.collection("userChats");

      List<Map<String, dynamic>> tempMessages = [];

      Map<String, dynamic> tempSystemText = {
        "role": "system",
        "content": """
You are an intelligent assistant. Your task is to extract the user deatils such as name, email, phone number and demands or what user is looking for. Please list each details clearly and ensure they are well-formatted for easy extraction.
Here are the previous user inputs:
${messages.where((message) => message['role'] == 'user').map((message) => message['content'] ?? '').toList()}
If the user provides such details, call the function `extract_details` and pass the extracted information as a list of strings.
Please provide a list of user details from these inputs, formatted one per line, and clearly indicate each details.
"""
      };

      print(
          "This are the user content ${messages.where((message) => message['role'] == 'user').map((message) => message['content'] ?? '').toList()}");

      tempMessages.add(tempSystemText);

      if (messages.isNotEmpty) {
        for (var chat in messages) {
            tempMessages.add({
              "role": "user",
              "content": chat["content"],
            });
          }
      }

      List<Map<String, dynamic>> tempfunctions = [
        {
          "name": "extract_details",
          "description":
              "Extracts details of user such as name, email, phone number and demands or looking for.",
          "parameters": {
            "type": "object",
            "properties": {
              "userdetails": {
                "type": "array",
                "items": {"type": "string"},
                "description":
                    "A list of details which includes name,email, phone number and demands or looking into from the user's inputs."
              },
            },
            "required": ["userdetails"]
          }
        }
      ];

      final convoResponse = await dio.post(
        'https://api.openai.com/v1/chat/completions',
        options: Options(headers: {
          "Content-Type": " application/json",
          "Authorization": "Bearer $openApiKey",
        }),
        data: jsonEncode(
          {
            "temperature": 0.4,
            "model": "gpt-4o-mini",
            "messages": tempMessages,
            "functions": tempfunctions,
          },
        ),
      );

      final tempjsonResponse = jsonDecode(convoResponse.toString());

      print("this is $tempjsonResponse");

      final functionCall =
          tempjsonResponse['choices'][0]['message']['function_call'];

          print("this is functioncall $functionCall");

      if (functionCall != null && functionCall['name'] == 'extract_details') {
        final arguments = jsonDecode(functionCall['arguments']);
        List<String> demands = List<String>.from(arguments['userdetails']);

        

        CollectionReference userDemands =
            FirebaseFirestore.instance.collection('userDemands');

        CollectionReference memoryCollection = fireStoreChatCollection
            .doc(userDataId)
            .collection('users')
            .doc(otherUserDataId)
            .collection('memory');

        String newDocId = memoryCollection.doc().id;

        await userDemands.doc(otherUserDataId).set(
            {'userDataId': otherUserDataId, 'userName': userName},
            SetOptions(merge: true));

        await userDemands
            .doc(otherUserDataId)
            .collection('users')
            .doc(userDataId)
            .set({'userDataId': userDataId, 'userName': myselfUserName},
                SetOptions(merge: true));

        await userDemands
            .doc(otherUserDataId)
            .collection('users')
            .doc(userDataId)
            .collection('demands')
            .doc(newDocId)
            .set({'timeStamp': Timestamp.now()});

        for (String demand in demands) {
          await userDemands
              .doc(otherUserDataId)
              .collection('users')
              .doc(userDataId)
              .collection('demands')
              .doc(newDocId)
              .collection('items')
              .add({
            'demand': demand,
            'type': "userDetails",
            'timeStamp': Timestamp.now(),
          });
        }

        Map<String, dynamic> demandDetails = {
          'demands': demands,
          'requestingUserDataId': userDataId,
          'requestingUserName': myselfUserName,
          'requestedUserDataId': otherUserDataId,
          'requestedUserName': userName,
          'timeStamp': Timestamp.now(),
        };

        await memoryCollection.doc(newDocId).set(demandDetails);
      } else {
        String normalResponse =
            tempjsonResponse['choices'][0]['message']['content'];
        print("Normal response from astro: $normalResponse");
      }

      return "Your details has been stored! Would you like to continue the conversation?";
    } catch (e) {
      return "Unable to store ";
    }
  }
}
