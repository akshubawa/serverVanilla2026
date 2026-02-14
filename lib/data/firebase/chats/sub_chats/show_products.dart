import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ShowProductsChats {
  static Future<String> showProductsChats({
    required String openApiKey,
    required Dio dio,
    required String content,
    required String collectionName,
    required String userProducts,
    required String backStory,
    required String prompt,
    required List<Map<String, dynamic>> previousChats,
  }) async {
    List<Map<String, dynamic>> tempMessages = [];

    tempMessages.add({
      "role": "system",
      "content": """
  You are an intelligent shopping assistant. Your primary task is to analyze the latest user query and determine:
  **The correct category of products** the user is referring to.  
  **Whether they are asking for all products in that category or a specific product.**  

  - If the user is asking for **all** products in a category, return just the category_id.  
  - If the user is asking about a **specific product**, return both the category_id and the product name.  

  Previous System Prompt : 
  $userProducts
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
        "description": "Extracts the category_id from the user's request.",
        "parameters": {
          "type": "object",
          "properties": {
            "category_id": {
              "type": "string",
              "description":
                  "The category ID related to the requested products."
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

    print("This is the response $tempJsonResponse");
    final functionCall =
        tempJsonResponse['choices'][0]['message']['function_call'];

    if (functionCall == null || functionCall['name'] != 'extract_category_id') {
      return "I couldn't determine the category. Could you specify what kind of products you're looking for?";
    }

    String categoryId;
    try {
      final arguments = jsonDecode(functionCall['arguments']);
      categoryId = arguments['category_id'];
    } catch (e) {
      return "Sorry, I couldn't extract the category. Please try again.";
    }

    try {
      QuerySnapshot productSnapshot = await FirebaseFirestore.instance
          .collection(collectionName)
          .doc(categoryId)
          .collection('products')
          .get();

      if (productSnapshot.docs.isEmpty) {
        return "It looks like there are no products available in this category at the moment.";
      }

      List<Map<String, dynamic>> productList = [];

      for (var doc in productSnapshot.docs) {
        Map<String, dynamic> product = doc.data() as Map<String, dynamic>;
        productList.add({
          "name": product['product_name'],
          "image": product['product_image'],
        });
      }

      print("This is the products list $productList");

      return await generateAiResponse(
          backStory: backStory,
          dio: dio,
          openApiKey: openApiKey,
          products: productList,
          tempMessages: tempMessages,
          userProducts: userProducts);
    } catch (e) {
      return "I encountered an error while fetching the products. Please try again.";
    }
  }

  static Future<String> generateAiResponse(
      {required String openApiKey,
      required Dio dio,
      // required String content,
      required List<Map<String, dynamic>> products,
      required List<Map<String, dynamic>> tempMessages,
      required String userProducts,
      required String backStory}) async {
    String productDescriptions = products.map((p) {
      return "- **${p['name']}**\n"
          "Here is what it looks like:\n"
          '{"generatedUrl":"${p['image']}"} {"generatedType":"image"}\n';
    }).join("\n");

      print("This is temp messages $tempMessages");

    tempMessages.add({
      "role": "system",
      "content": """
Below are the relevant products based on the latest user request:

$productDescriptions

You are an expert shopping assistant for above products. Based on the user's latest request, please follow these rules:

1. If the user is asking about multiple products in a category:
   - List and talk about all products from the relevant category.
   - Provide a conversational description of each product based on previous discussion.
   - Do not include any image details or the string for showing images.

2. If the user is asking about a specific product:
   - Talk in detail about that product based on previous conversation.
   - Include the image using the exact format: 
       {"generatedUrl":"productImageUrl"} {"generatedType":"image"}
     where **productImageUrl** is replaced with the actual URL of the product's image at the end of the response.

**Important:**  
- Do not display the category ID anywhere in the response.  
- Only include image details when the user asks about a single, specific product.
  
Respond accordingly, ensuring that your reply is natural, engaging, and follows these rules.
""",
    });

    

    final aiResponse = await dio.post(
      'https://api.openai.com/v1/chat/completions',
      options: Options(headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $openApiKey",
      }),
      data: jsonEncode({
        "temperature": 0.4,
        "model": "gpt-4o-mini",
        "messages": tempMessages,
      }),
    );

    final aiJsonResponse = jsonDecode(aiResponse.toString());
    return aiJsonResponse['choices'][0]['message']['content'] ??
        "Let me know how I can assist further!";
  }
}
