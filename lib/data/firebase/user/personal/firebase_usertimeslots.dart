import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseUserTimeSlots {
  static final fireStoreTimeSlotsCollection =
      FirebaseFirestore.instance.collection("userTimeSlots");

  static Future<List<Map<String, dynamic>>> fetchUserTimeSlots(
      String userId) async {
    List<Map<String, dynamic>> timeSlotsList = [];
    try {
      DocumentSnapshot userDoc =
          await fireStoreTimeSlotsCollection.doc(userId).get();

      if (!userDoc.exists) {
        print("User timeslot document does not exist.");
        return timeSlotsList;
      }

      QuerySnapshot timeSlotsSnapshot = await fireStoreTimeSlotsCollection
          .doc(userId)
          .collection('timeSlots')
          .get();

      for (var doc in timeSlotsSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        data['id'] = doc.id;
        timeSlotsList.add(data);
      }
      timeSlotsList.sort((a, b) {
        DateTime startA = (a['available_start_time'] is Timestamp)
            ? a['available_start_time'].toDate()
            : DateTime(2100);

        DateTime startB = (b['available_start_time'] is Timestamp)
            ? b['available_start_time'].toDate()
            : DateTime(2100);

        return startA.compareTo(startB);
      });
    } catch (e) {
      print("Error fetching user time slots: $e");
    }
    return timeSlotsList;
  }

  static Future<void> addTimeSlot({
    required String userId,
    required DateTime availableStartTime,
    required DateTime availableEndTime,
    required String email,
  }) async {
    try {
      DocumentReference userDocRef =
          fireStoreTimeSlotsCollection.doc(userId);

      DocumentSnapshot userDoc = await userDocRef.get();
      if (!userDoc.exists) {
        await userDocRef.set({
          "userId": userId,
          "email": email,
        });
        print("Created new userTimeSlots document for $userId");
      }

      CollectionReference timeSlotsRef = userDocRef.collection('timeSlots');

      DocumentReference slotDocRef = timeSlotsRef.doc();
      String slotId = slotDocRef.id;

      Map<String, dynamic> timeSlotData = {
        "slot_id": slotId, 
        "available_start_time": Timestamp.fromDate(availableStartTime),
        "available_end_time": Timestamp.fromDate(availableEndTime),
        "booked_status": false,
        "booked_email": "",
        "booked_timestamp": null,
        "booked_userId": "",
        "booked_userdata_id": "",
      };

      await slotDocRef.set(timeSlotData);

      print("Time slot $slotId added successfully for user $userId.");
    } catch (e) {
      print("Error adding time slot: $e");
    }
  }

  static Future<List<Map<String, dynamic>>> fetchAvailableTimeSlots(
      String userId) async {
    List<Map<String, dynamic>> availableSlotsList = [];
    try {
      DocumentSnapshot userDoc =
          await fireStoreTimeSlotsCollection.doc(userId).get();

      if (!userDoc.exists) {
        print("User timeslot document does not exist.");
        return availableSlotsList;
      }

      DateTime now = DateTime.now();

      QuerySnapshot timeSlotsSnapshot = await fireStoreTimeSlotsCollection
          .doc(userId)
          .collection('timeSlots')
          .where('booked_status', isEqualTo: false)
          .get();

      for (var doc in timeSlotsSnapshot.docs) {
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;

        Timestamp startTimeStamp = data['available_start_time'];
        DateTime startTime = startTimeStamp.toDate();

        if (startTime.isAfter(now)) {
          availableSlotsList.add(data);
        }
      }
    } catch (e) {
      print("Error fetching available time slots: $e");
    }
    return availableSlotsList;
  }

  static Future<bool> checkUserHasTimeSlots(String userId) async {
    try {
      DocumentSnapshot userDoc =
          await fireStoreTimeSlotsCollection.doc(userId).get();
      return userDoc.exists;
    } catch (e) {
      print("Error checking user document: $e");
      return false;
    }
  }
}
