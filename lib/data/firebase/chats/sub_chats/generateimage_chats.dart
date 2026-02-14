import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/services.dart';

class GenerateImage {
  static Future<String> generateImage({required String content}) async {
    RegExp regExp = RegExp(r'\{.*?\}');

    // Find all matches in the input string
    Iterable<Match> matches = regExp.allMatches(content);

    // List to hold the parsed key-value pairs
    List<Map<String, dynamic>> keyValuePairs = [];

    for (Match match in matches) {
      String jsonString = match.group(0)!;
      Map<String, dynamic> jsonObject = jsonDecode(jsonString);
      keyValuePairs.add(jsonObject);
    }
    String prompt = keyValuePairs[0]["generateImagePrompt"];
    print("This is the prompt $prompt");
    String downloadUrl = await getImageOpenAi(prompt: prompt);
    //remove the json
    String cleanedInput = content.replaceAllMapped(regExp, (match) {
      String jsonString = match.group(0)!;
      Map<String, dynamic> jsonObject = jsonDecode(jsonString);
      keyValuePairs.add(jsonObject);
      return ""; // Replace with empty string
    });

    String response =
        '$cleanedInput {"generatedUrl":"$downloadUrl"} {"generatedType":"image"}';

    return response;
  }

  static Future<String> getImageOpenAi({required String prompt}) async {
    const openApiKey = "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";
    final dio = Dio();
    print("still loading..");
    String documentURL = "";
    try {
      final response = await dio.post(
        'https://api.openai.com/v1/images/generations',
        options: Options(headers: {
          "Content-Type": " application/json",
          "Authorization": "Bearer $openApiKey",
        }),
        data: jsonEncode(
          {
            "model": "dall-e-2",
            "prompt": prompt,
            'n': 1,
            "size": "1024x1024",
            'response_format': 'b64_json',
          },
        ),
      );
      print("post loading..");
      if (response.statusCode == 200) {
        var value = jsonDecode(response.toString())['data'][0]['b64_json'];
        print("response loading..");
        // print(value);

        Uint8List jsonObject = base64Decode(value);

        // print("This is json $jsonObject");

        try {
          final fileName = DateTime.now().millisecondsSinceEpoch.toString();
          FirebaseStorage storage = FirebaseStorage.instance;
          Reference refe = storage.ref().child('generatedImages/$fileName');
          UploadTask uploadTask = refe.putData(jsonObject);

          TaskSnapshot snapshot = await uploadTask.whenComplete(
            () {},
          );
          documentURL = await snapshot.ref.getDownloadURL();

          return documentURL;
        } catch (e) {
          print("Error uploading ${e.toString()}");
        }
        // return value;
      }
      return documentURL;
    } catch (e) {
      print("issue getting the image prompt ${e.toString()}");
      return "";
    }
  }
}
