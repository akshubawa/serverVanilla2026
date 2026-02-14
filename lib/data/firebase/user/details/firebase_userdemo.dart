import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseUserDetailsDemo {
  static final fireStoreUserDetailsDemoCollection =
      FirebaseFirestore.instance.collection("userDetailsDemo");

  static Future<void> registerUserForDemo({
    required String phoneNumber,
    required String email,
    required String fullName,
    required String company,
    required String jobTitle,
    required String lookingFor,
    required String scheduleDate,
    required String scheduleTime,
  }) async {
    try {
      final querySnapshot = await fireStoreUserDetailsDemoCollection
          .where('phoneNumber', isEqualTo: "91$phoneNumber")
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        final docId = querySnapshot.docs.first.id;
        await fireStoreUserDetailsDemoCollection.doc(docId).update({
          "name": fullName,
          "email": email,
          "phoneNumber": "91$phoneNumber",
          "company": company,
          "job_title": jobTitle,
          "looking_for": lookingFor,
          "schedule_date": scheduleDate,
          "schedule_time": scheduleTime,
          "timeStamp": Timestamp.now(),
        });
      } else {
        await fireStoreUserDetailsDemoCollection.add({
          "name": fullName,
          "email": email,
          "phoneNumber": "91$phoneNumber",
          "company": company,
          "job_title": jobTitle,
          "looking_for": lookingFor,
          "schedule_date": scheduleDate,
          "schedule_time": scheduleTime,
          "timeStamp": Timestamp.now(),
        });
      }
    } catch (e) {
      print("Error registering support detail: ${e.toString()}");
    }
  }

  static Future<bool> phoneNumberRegCheck(String phoneNumber) async {
    try {
      QuerySnapshot querySnapshot = await fireStoreUserDetailsDemoCollection
          .where('phoneNumber', isEqualTo: "91$phoneNumber")
          .get();

      return querySnapshot.docs.isNotEmpty;
    } catch (e) {
      print('Error checking phone number: $e');
      return false;
    }
  }

  static Future<Map<String, String>> getScheduleDetails(
      String phoneNumber) async {
    try {
      final querySnapshot = await fireStoreUserDetailsDemoCollection
          .where('phoneNumber', isEqualTo: "91$phoneNumber")
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        final doc = querySnapshot.docs.first;
        final scheduleDate = doc.get('schedule_date') as String;
        final scheduleTime = doc.get('schedule_time') as String;

        return {
          'schedule_date': scheduleDate,
          'schedule_time': scheduleTime,
        };
      } else {
        return {
          'schedule_date': "Unable to get",
          'schedule_time': "Unable to get",
        };
      }
    } catch (e) {
      return {
        'schedule_date': "Unable to get",
        'schedule_time': "Unable to get",
      };
    }
  }
}
