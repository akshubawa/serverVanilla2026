import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:servervanilla2026/data/firebase/chats/firebase_new_chats.dart';
import 'package:servervanilla2026/data/firebase/user/personal/firebase_userdata.dart';

class ChangeUserRoleUserChat {
  static Future<String?> checkIfRoleChange({
    required String openApiKey,
    required Dio dio,
    required String userDataId,
    required String otherUserDataId,
    required String myselfUserName,
    required String userName,
    required String sessionId,
    // required List<Map<String, dynamic>> previousChats,
    required String content,
    required List<Map<String, dynamic>> messages,
  }) async {
    try {
      Map<String, String>? roleMap = await FirebaseUserData.getRoleMap(
        userDataId: otherUserDataId,
      );

      if (roleMap != null) {
        String roleMapString = roleMap.entries
            .map((entry) => "'${entry.key}': '${entry.value}'")
            .join(', ');

        List<Map<String, dynamic>> tempMessages = [];

        Map<String, dynamic> tempSystemText = {
          "role": "system",
          "content":
              """

            You are an intelligent assistant. Your task is to detect any of the following keywords or related intent in the user's input and return the corresponding role ID.
            Here is the map of keywords to role IDs:
            $roleMapString
""",
          // You are an intelligent assistant. Your task is to check if the user is talking about bonsai plant.

          // Here are the previous user inputs:
          // ${messages.where((message) => message['role'] == 'user').map((message) => message['content'] ?? '').toList()}

          // If the user is, call the function `c` and pass the extracted information as a list of strings.
          // Please provide a list of user details from these inputs, formatted one per line, and clearly indicate each details.
        };

        // Map<String, dynamic> tempUserInput = {"role": "user", "content": content};

        tempMessages.add(tempSystemText);
        // tempMessages.add(tempUserInput);

        // if (messages.isNotEmpty) {
        //   messages.forEach(
        //     (chat) {

        //     },
        //   );
        // }
        tempMessages.add({"role": "user", "content": content});

        List<Map<String, dynamic>> functions = [
          {
            "name": "get_role_for_keyword",
            "description":
                "Finds the role ID associated with a keyword in the user's message.",
            "parameters": {
              "type": "object",
              "properties": {
                "roleId": {
                  "type": "string",
                  "description":
                      "The role ID associated with the detected keyword.",
                },
              },
              "required": ["roleId"],
            },
          },
        ];

        final convoResponse = await dio.post(
          'https://api.openai.com/v1/chat/completions',
          options: Options(
            headers: {
              "Content-Type": " application/json",
              "Authorization": "Bearer $openApiKey",
            },
          ),
          data: jsonEncode({
            "temperature": 0.4,
            "model": "gpt-4o-mini",
            "messages": tempMessages,
            "functions": functions,
          }),
        );

        final tempjsonResponse = jsonDecode(convoResponse.toString());

        final functionCall =
            tempjsonResponse['choices'][0]['message']['function_call'];

        if (functionCall != null &&
            functionCall is Map<String, dynamic> &&
            functionCall['name'] == "get_role_for_keyword") {
          final arguments = jsonDecode(functionCall['arguments']);

          // print("This is inside ifRole Change 6 ${arguemnts['roleId']}");
          String detectedKeyword = arguments['roleId'];

          Map<String, dynamic> roleDetails =
              await FirebaseUserData.getRoleDetailsbyId(
                userDataId: otherUserDataId,
                roleDocumentId: detectedKeyword,
              );

          if (roleDetails.isNotEmpty) {
            await NewFirebaseChats.addSessionPrompt(
              userDataId: userDataId,
              otherUserDataId: otherUserDataId,
              sessionId: sessionId,
              systemPrompt:
                  "Role : \n${roleDetails['roleName']} \nRole Description: \n${roleDetails['roleDescription']}",
              isBackStory: true,
            );
          } else {
            return null;
          }
        } else {
          return null;
        }
        return null;
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  // static Map<String, String> roleMap = {
  //   'bonsai': 'role8',
  //   'low maintenance plant' : 'role5'
  // };
}
