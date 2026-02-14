import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class SourcingAstroChats {
  static Future<String> storeSourcingAstroChats({
    required String openApiKey,
    required Dio dio,
    required String userDataId,
    required String otherUserDataId,
    required String myselfUserName,
    required String userName,
    required List<Map<String, dynamic>> previousChats,
    required String content,
    required List<Map<String, dynamic>> messages,
  }) async {
    final fireStoreChatCollection =
        FirebaseFirestore.instance.collection("userChats");

    List<Map<String, dynamic>> tempMessages = [];

    Map<String, dynamic> tempSystemText = {
      "role": "system",
      "content": """
You are an intelligent assistant. Your task is to extract and compile all demands or what they looking for from the following user interactions. Please list each demands clearly and ensure they are well-formatted for easy extraction.
Also provide a single expected response time (SLA) as a json object.
Here are the previous user inputs:
${previousChats.map((chat) => chat["userInput"]).join("\n")}

Please provide a list of demands or what they looking for extracted from these inputs, formatted one per line, and clearly indicate each demands.
"""
    };

    tempMessages.add(tempSystemText);

    if (previousChats.isNotEmpty) {
      for (var chat in previousChats) {
          tempMessages.add({
            "role": "user",
            "content": chat["userInput"],
          });
        }
    }

    List<Map<String, dynamic>> tempfunctions = [
      {
        "name": "extract_demands_and_sla",
        "description":
            "Extracts a list of demands from the chat along with a single SLA.",
        "parameters": {
          "type": "object",
          "properties": {
            "demands": {
              "type": "array",
              "items": {"type": "string"},
              "description":
                  "A list of demands or what they looking for from the user's inputs."
            },
            "sla": {
              "type": "string",
              "description":
                  "The expected response time (SLA) extracted from the user input which can be hours,days,weeks or months"
            }
          },
          "required": ["demands", "sla"]
        }
      }
    ];

    String newMessage = "We will get back to you soon!";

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
    final functionCall =
        tempjsonResponse['choices'][0]['message']['function_call'];

    if (functionCall != null &&
        functionCall['name'] == 'extract_demands_and_sla') {
      try {
        final arguments = jsonDecode(functionCall['arguments']);
        List<String> demands = List<String>.from(arguments['demands']);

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
            'type': "userDemand",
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
        Map<String, dynamic> astroSystemText = {
          "role": "system",
          "content":
              "You are a data extraction bot. Based on the conversation gather the birth details: name, date_of_birth, place_of_birth, time_of_birth, relationship,country and gender. You do not need to confirm each detail. If any detail is missing, assign it a value of None."
        };
        messages[0] = astroSystemText;
        final newFunctionResponse = await dio.post(
          'https://api.openai.com/v1/chat/completions',
          options: Options(headers: {
            "Content-Type": " application/json",
            "Authorization": "Bearer $openApiKey",
          }),
          data: jsonEncode(
            {
              "temperature": 0.4,
              "model": "gpt-4o-mini",
              "messages": messages,
            },
          ),
        );
        final jsonResponse = jsonDecode(newFunctionResponse.toString());
        newMessage = jsonResponse['choices'][0]['message']['content'];
      } catch (e) {
        print('New error ${e.toString()}');
        return newMessage;
      }
    } else {
      return newMessage;
    }

    // final tools = [
    //   {
    //     "name": "store_birth_details",
    //     "description":
    //         "Store birth details including name, relationship, date of birth, place of birth, time of birth,country of birth,relationship and gender. Relationship,country and gender to be understood from previous conversation.",
    //     "parameters": {
    //       "type": "object",
    //       "properties": {
    //         "name": {"type": "string", "description": "Name of the person"},
    //         "relationship": {
    //           "type": "string",
    //           "description": "Relationship to the person"
    //         },
    //         "date_of_birth": {
    //           "type": "string",
    //           "description": "Date of birth (YYYY-MM-DD)"
    //         },
    //         "place_of_birth": {
    //           "type": "string",
    //           "description": "Place of birth"
    //         },
    //         "time_of_birth": {
    //           "type": "string",
    //           "description": "Time of birth (HH:MM)"
    //         },
    //         "gender": {
    //           "type": "string",
    //           "description": "Gender (Male, Female, Other)"
    //         },
    //         "country": {"type": "string", "description": "Country of birth"},
    //       },
    //       "required": [
    //         "name",
    //         "date_of_birth",
    //         "place_of_birth",
    //         "time_of_birth",
    //       ],
    //       "additionalProperties": false
    //     }
    //   }
    // ];

    // Map<String, dynamic> astroSystemText = {
    //   "role": "system",
    //   "content":
    //       "You are a data extraction bot. Based on the conversation gather the birth details: name, date_of_birth, place_of_birth, time_of_birth, relationship,country and gender. You do not need to confirm each detail. If any detail is missing, assign it a value of None."
    // };

    // messages[0] = astroSystemText;

    // String newMessage = "We will get back to you soon!";

    // try {
    //   final newFunctionResponse = await dio.post(
    //     'https://api.openai.com/v1/chat/completions',
    //     options: Options(headers: {
    //       "Content-Type": " application/json",
    //       "Authorization": "Bearer $openApiKey",
    //     }),
    //     data: jsonEncode(
    //       {
    //         "temperature": 0.4,
    //         "model": "gpt-4o-mini",
    //         "messages": messages,
    //         "functions": tools,
    //       },
    //     ),
    //   );
    //   final jsonResponse = jsonDecode(newFunctionResponse.toString());
    //   final functionCall =
    //       jsonResponse['choices'][0]['message']['function_call'];
    //   newMessage = jsonResponse['choices'][0]['message']['content'];

    //   if (newFunctionResponse.statusCode == 200) {
    //     if (functionCall != null &&
    //         functionCall['name'] == 'store_birth_details') {
    //       // final arguments = jsonDecode(functionCall['arguments']);

    //       // print("This are arguments $arguments");

    //       // CollectionReference memoryCollection = fireStoreChatCollection
    //       //     .doc(userDataId)
    //       //     .collection('users')
    //       //     .doc(otherUserDataId)
    //       //     .collection('memory');

    //       // String newDocId = memoryCollection.doc().id;

    //       // await FirebaseUserDetails.updateBirthDetails(
    //       //   userDataId: userDataId,
    //       //   country: arguments['country'],
    //       //   dateOfBirth: arguments['date_of_birth'],
    //       //   gender: arguments['gender'],
    //       //   name: arguments['name'],
    //       //   placeOfBirth: arguments['place_of_birth'],
    //       //   relationship: arguments['relationship'],
    //       //   timeOfBirth: arguments['time_of_birth'],
    //       //   newDocId: newDocId,
    //       // );

    //       // await updateMemoryDetails(
    //       //     userDataId: userDataId,
    //       //     otherUserDataId: otherUserDataId,
    //       //     placeOfBirth: arguments['place_of_birth'],
    //       //     dateOfBirth: arguments['date_of_birth'],
    //       //     timeOfBirth: arguments['time_of_birth'],
    //       //     gender: arguments['gender'] ?? "",
    //       //     country: arguments['country'] ?? "",
    //       //     name: arguments['name'],
    //       //     relationship: arguments['relationship'] ?? "",
    //       //     memoryCollection: memoryCollection,
    //       //     newDocId: newDocId);
    //     }
    //   } else {
    //     return newMessage;
    //   }
    // } catch (e) {
    //   print("Error open ai ${e.toString()}");
    // }

    return newMessage;
  }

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
}




// Future<void> storeDemandsInFirestore(
//   FirebaseFirestore firestore,
//   List<String> demands,
//   String sla,
//   String userDataId,
//   String otherUserDataId,
//   String myselfUserName,
//   String userName,
// ) async {
//   CollectionReference userDemands = firestore.collection('userDemands');
//   CollectionReference memoryCollection = firestore
//       .collection('chatCollection')
//       .doc(userDataId)
//       .collection('users')
//       .doc(otherUserDataId)
//       .collection('memory');

//   String newDocId = memoryCollection.doc().id;

//   await userDemands.doc(newDocId).set({
//     'demands': demands,
//     'requestingUserDataId': userDataId,
//     'requestingUserName': myselfUserName,
//     'requestedUserDataId': otherUserDataId,
//     'requestedUserName': userName,
//     'sla': sla,
//     'type': "userDemand",
//     'timeStamp': Timestamp.now(),
//   });

//   Map<String, dynamic> demandDetails = {
//     'demands': demands,
//     'requestingUserDataId': userDataId,
//     'requestingUserName': myselfUserName,
//     'requestedUserDataId': otherUserDataId,
//     'requestedUserName': userName,
//     'sla': sla,
//     'timeStamp': Timestamp.now(),
//   };

//   await memoryCollection.doc(newDocId).set(demandDetails);
// }
