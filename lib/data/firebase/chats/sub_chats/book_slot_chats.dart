import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class BookSlotsChats {
  static Future<String> storeBookedChats({
    required String openApiKey,
    required Dio dio,
    required String userDataId,
    required String otherUserId,
    required String userName,
    required String timeSlots,
    required List<Map<String, dynamic>> previousChats,
  }) async {
    final fireStoreTimeSlotsCollection =
        FirebaseFirestore.instance.collection("userTimeSlots");

    List<Map<String, dynamic>> tempMessages = [];

    Map<String, dynamic> tempSystemText = {
      "role": "system",
      "content": """
   You are an intelligent assistant. Identify any **confirmed booked time slots** mentioned in the conversation.

   Time Slots and their Slot IDs:
   $timeSlots

   **Your task:**
   - When a user confirms a booking, extract the **corresponding `slot_id`** from the available time slots above.
   - Ensure the extracted `slot_id` correctly corresponds to the booked time.

   **Output only the confirmed `slot_id` when identified.**
"""
    };

    tempMessages.add(tempSystemText);

    if (previousChats.isNotEmpty) {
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
    }

    List<Map<String, dynamic>> tempFunctions = [
      {
        "name": "extract_confirmed_booking",
        "description":
            "Extracts the confirmed booking slot_id from both user and assistant messages based on the confirmed time slot.",
        "parameters": {
          "type": "object",
          "properties": {
            "slot_id": {
              "type": "string",
              "description":
                  "The slot ID of the confirmed booked time slot, based on the available time slots provided in the system message."
            }
          },
          "required": ["slot_id"]
        }
      }
    ];

    final convoResponse = await dio.post(
      'https://api.openai.com/v1/chat/completions',
      options: Options(headers: {
        "Content-Type": "application/json",
        "Authorization": "Bearer $openApiKey",
      }),
      data: jsonEncode(
        {
          "temperature": 0.4,
          "model": "gpt-4o-mini",
          "messages": tempMessages,
          "functions": tempFunctions,
        },
      ),
    );

    final tempJsonResponse = jsonDecode(convoResponse.toString());
    final functionCall =
        tempJsonResponse['choices'][0]['message']['function_call'];
    print("OpenAI Function Call Response: $functionCall");

    if (functionCall != null &&
        functionCall['name'] == 'extract_confirmed_booking') {
      try {
        final arguments = jsonDecode(functionCall['arguments']);
        String slotId = arguments['slot_id'];

        DocumentReference slotRef = fireStoreTimeSlotsCollection
            .doc(otherUserId)
            .collection('timeSlots')
            .doc(slotId);

        DocumentSnapshot slotSnapshot = await slotRef.get();

        if (slotSnapshot.exists) {
          await slotRef.update({
            'booked_email': FirebaseAuth.instance.currentUser!.email,
            'booked_status': true,
            'booked_timestamp': Timestamp.now(),
            'booked_userId': FirebaseAuth.instance.currentUser!.uid,
            'booked_userdata_id': userDataId,
          });

           return "Booking confirmed.\n Please feel free to continue the conversation";
        } else {
          return "No matching slot found for the extracted slot ID.";
        }
      } catch (e) {
        print('Error updating booking details: ${e.toString()}');
        return "Error processing the booking.";
      }
    }

    return "No confirmed booking detected in the conversation.";
  }
}
