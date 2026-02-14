import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AddUserServices {
  static Future<String> addServicesUserData({
    required String openApiKey,
    required Dio dio,
    required String content,
    required String
        userServices, 
    required String prompt,
    required String userDataId,
    required List<Map<String, dynamic>> previousChats,
    required String backStory,
  }) async {
    List<Map<String, dynamic>> tempMessages = [];

    tempMessages.add({
      "role": "system",
      "content": """
You are an intelligent service assistant. Your primary task is to analyze the user chats and determine:
  - The correct service category (via category_id) the user is referring to.
  - Whether the user is give about all services in that category or a specific service.
  
If the user is asking about a specific service, also extract:
  - service_id (a unique identifier for the service),
  - service_description, and
  - service_image (the URL for the service image).

Previous System Prompt:
$userServices
$backStory
""",
    });

    for (var chat in previousChats) {
      tempMessages.add({
        "role": "user",
        "content": chat["userInput"],
      });
      tempMessages.add({
        "role": "assistant",
        "content": chat["appResponse"],
      });
    }

    tempMessages.add({
      "role": "assistant",
      "content": content,
    });
    tempMessages.add({
      "role": "user",
      "content": prompt,
    });

    List<Map<String, dynamic>> tempFunctions = [
      {
        "name": "extract_category_id",
        "description":
            "Extracts the service category ID and (if applicable) service details from the user's request.",
        "parameters": {
          "type": "object",
          "properties": {
            "category_id": {
              "type": "string",
              "description": "The service category ID from the user's request."
            },
            "service_id": {
              "type": "string",
              "description":
                  "The unique identifier of the specific service (if applicable)."
            },
            "service_description": {
              "type": "string",
              "description":
                  "A brief description of the specific service (if applicable)."
            },
            "service_image": {
              "type": "string",
              "description": "URL of the service image (if applicable)."
            }
          },
          "required": ["category_id"]
        }
      }
    ];

    final convoResponse = await dio.post(
      'https://api.openai.com/v1/chat/completions',
      options: Options(headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $openApiKey",
      }),
      data: jsonEncode({
        "temperature": 0.4,
        "model": "gpt-4o-mini",
        "messages": tempMessages,
        "functions": tempFunctions,
      }),
    );

    final tempJsonResponse = jsonDecode(convoResponse.toString());
    final functionCall =
        tempJsonResponse['choices'][0]['message']['function_call'];

    if (functionCall == null || functionCall['name'] != 'extract_category_id') {
      return "I couldn't determine the service category. Could you please specify what kind of services you're looking for?";
    }

    String categoryId;
    String serviceId = "";
    String serviceDescription = "";
    String serviceImage = "";
    try {
      final arguments = jsonDecode(functionCall['arguments']);
      categoryId = arguments['category_id'];
      serviceId = arguments['service_id'] ?? "";
      serviceDescription = arguments['service_description'] ?? "";
      serviceImage = arguments['service_image'] ?? "";
    } catch (e) {
      return "Sorry, I couldn't extract the service details. Please try again.";
    }

    try {
      final userServicesRef = FirebaseFirestore.instance
          .collection('userData')
          .doc(userDataId)
          .collection('userServices')
          .doc(categoryId);

      final docSnapshot = await userServicesRef.get();
      if (!docSnapshot.exists) {
        await userServicesRef.set({"category_id": categoryId});
      }

      if (serviceId.isNotEmpty) {
        await userServicesRef.collection('services').doc(serviceId).set({
          "service_id": serviceId,
          "service_description": serviceDescription,
          "service_image": serviceImage,
        });
        return "Service added successfully under category $categoryId.";
      } else {
        return "Service category $categoryId identified. Please specify which service you need if you require more details.";
      }
    } catch (e) {
      return "I encountered an error while saving the service details. Please try again.";
    }
  }
}
