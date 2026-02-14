import 'dart:convert';
import 'package:dio/dio.dart';

class SelectServiceChats {
  static Future<Map<String, String>?> selectCategoryAndService({
    required String openApiKey,
    required Dio dio,
    required String content,
    required String collectionName,
    required String userServices,  
    required String backStory,
    required String prompt,
    required List<Map<String, dynamic>> previousChats,
  }) async {
    List<Map<String, dynamic>> messages = [];
    // System message to guide the assistant.
    messages.add({
      "role": "system",
      "content": """
You are an intelligent service assistant. You are provided with a collection where each document represents a service category with the following fields:
- category_id
- category_name

Each service category document contains a subcollection named "services" with documents having:
- service_id
- service_name

Based on the user's latest request, help select the appropriate service category and service. Return the following JSON structure exactly (do not include any extra information):

{
  "category_id": "...",
  "category_name": "...",
  "service_id": "...",
  "service_name": "..."
}

If the user asks for a specific service, return that service's details. If the user asks for all services in a category, return the category details and set both service_id and service_name to "All Services".

Previous System Prompt:
$userServices
$backStory
""",
    });

    // Add previous chat context.
    for (var chat in previousChats) {
      messages.add({
        "role": "user",
        "content": chat["userInput"],
      });
      messages.add({
        "role": "assistant",
        "content": chat["appResponse"],
      });
    }

    // Add the latest conversation.
    messages.add({
      "role": "assistant",
      "content": content,
    });
    messages.add({
      "role": "user",
      "content": prompt,
    });

    // Define a function for extracting service details.
    List<Map<String, dynamic>> functions = [
      {
        "name": "select_service",
        "description": "Selects a service category and service based on the user's request.",
        "parameters": {
          "type": "object",
          "properties": {
            "category_id": {
              "type": "string",
              "description": "The ID of the selected service category."
            },
            "category_name": {
              "type": "string",
              "description": "The name of the selected service category."
            },
            "service_id": {
              "type": "string",
              "description": "The ID of the selected service or 'All Services' if all services in the category are requested."
            },
            "service_name": {
              "type": "string",
              "description": "The name of the selected service or 'All Services' if all services in the category are requested."
            }
          },
          "required": ["category_id", "category_name", "service_id", "service_name"]
        }
      }
    ];

    final response = await dio.post(
      'https://api.openai.com/v1/chat/completions',
      options: Options(
        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $openApiKey",
        },
      ),
      data: jsonEncode({
        "temperature": 0.4,
        "model": "gpt-4o-mini",
        "messages": messages,
        "functions": functions,
      }),
    );

    final data = jsonDecode(response.toString());
    final functionCall = data['choices'][0]['message']['function_call'];

    if (functionCall == null || functionCall['name'] != 'select_service') {
      return null;
    }

    try {
      final args = jsonDecode(functionCall['arguments']);
      return {
        "category_id": args['category_id'] ?? "",
        "category_name": args['category_name'] ?? "",
        "service_id": args['service_id'] ?? "",
        "service_name": args['service_name'] ?? "",
      };
    } catch (e) {
      return null;
    }
  }
}
