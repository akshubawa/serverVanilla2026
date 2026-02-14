import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class FirebaseUserDetailsSupport {
  static final fireStoreUserSupportCollection =
      FirebaseFirestore.instance.collection("userDetailsSupport");

  static Future<bool> newphoneNumberRegCheck(
      {required String phoneNumber, required String brand}) async {
    try {
      final querySnapshot = await fireStoreUserSupportCollection
          .where('phoneNumber', isEqualTo: "91$phoneNumber")
          .where('brand', isEqualTo: brand)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print("phoneNumber check registration error ${e.toString()}");
    }
    return false;
  }

  static Future<void> newregisterSupportDetail({
    required String phoneNumber,
    required String brand,
    required String name,
    required String email,
    required String address,
    required String landmark,
    required String state,
    required String city,
    required String pincode,
  }) async {
    try {
      final querySnapshot = await fireStoreUserSupportCollection
          .where('phoneNumber', isEqualTo: "91$phoneNumber")
          .where('brand', isEqualTo: brand)
          .limit(1)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        final docId = querySnapshot.docs.first.id;
        await fireStoreUserSupportCollection.doc(docId).update({
          "name": name,
          "email": email,
          "address": address,
          "landmark": landmark,
          "state": state,
          "city": city,
          "brand": brand,
          "pincode": pincode,
          "timeStamp": Timestamp.now(),
        });
      } else {
        await fireStoreUserSupportCollection.add({
          "phoneNumber": "91$phoneNumber",
          "brand": brand,
          "name": name,
          "email": email,
          "address": address,
          "landmark": landmark,
          "state": state,
          "city": city,
          "pincode": pincode,
          "timeStamp": Timestamp.now(),
        });
      }
    } catch (e) {
      print("Error registering support detail: ${e.toString()}");
    }
  }

  static Future<Map<String, String>> newaddComplaint({
    required String phoneNumber,
    required String brand,
    required String botName,
    required String product,
    required String productIssue,
    required String model,
    required String purchaseDate,
    required String warrantyPeriod,
  }) async {
    final querySnapshot = await fireStoreUserSupportCollection
        .where('phoneNumber', isEqualTo: "91$phoneNumber")
        .where('brand', isEqualTo: brand)
        .limit(1)
        .get();

    final userDocument = querySnapshot.docs.first.reference;

    String ticketRef = await userDocument.collection("complaints").add({
      "phoneNumber": "91$phoneNumber",
      "productName": botName,
      "product": product,
      "productIssue": productIssue,
      "model": model,
      "purchaseDate": purchaseDate,
      "warrantyPeriod": warrantyPeriod,
      "status": "Under Review",
      "currentProductStatus": "Currently being reviewed",
      "generatedTicketId": "",
      "timeStamp": Timestamp.now(),
    }).then((DocumentReference doc) async {
      String ticketId = doc.id;
      await userDocument
          .collection("complaints")
          .doc(ticketId)
          .update({"generatedTicketId": ticketId});
      return ticketId;
    });
    DocumentSnapshot complaintSnapshot =
        await userDocument.collection("complaints").doc(ticketRef).get();
    Timestamp timeStamp = complaintSnapshot["timeStamp"];

    DateTime dateTime = timeStamp.toDate();
    String formattedDate = DateFormat('dd/MM/yy').format(dateTime);
    String formattedTime = DateFormat('hh:mm a').format(dateTime);

    return {
      "ticketRef": ticketRef,
      "timeStamp": "$formattedDate at $formattedTime",
    };
  }

  static Future<String> newcheckComplaintUpdates(
      {required String phoneNumber,
      required String brand,
      required String product}) async {
    final querySnapshot = await fireStoreUserSupportCollection
        .where('phoneNumber', isEqualTo: "91$phoneNumber")
        .where('brand', isEqualTo: brand)
        .limit(1)
        .get();

    final userDocument = querySnapshot.docs.first.reference;

    CollectionReference complaints = userDocument.collection('complaints');

    QuerySnapshot complaintsSnapshot =
        await complaints.where('product', isEqualTo: product).get();

    if (complaintsSnapshot.docs.isNotEmpty) {
      return complaintsSnapshot.docs.first["currentProductStatus"];
    }
    return "There isn't any current status we will get back to you once we have an update";
  }

  static Future<List<String>> newlatestComplaints(
      {required String phoneNumber,
      required String botName,
      required String brand}) async {
    List<String> pendingProductNames = [];
    final querySnapshot = await fireStoreUserSupportCollection
        .where('phoneNumber', isEqualTo: "91$phoneNumber")
        .where('brand', isEqualTo: brand)
        .limit(1)
        .get();

    final userDocument = querySnapshot.docs.first.reference;

    CollectionReference complaints = userDocument.collection('complaints');

    QuerySnapshot complaintsSnapshot = await complaints
        .where('status', isEqualTo: 'Under Review')
        .where('productName', isEqualTo: botName)
        .get();

    for (var complaintDoc in complaintsSnapshot.docs) {
      pendingProductNames.add(complaintDoc['product']);
    }

    return pendingProductNames;
  }

  static Future<List<Map<String, dynamic>>> checkAllOpenComplaints({
    required String brand,
  }) async {
    final querySnapshot = await fireStoreUserSupportCollection
        .where('brand', isEqualTo: brand)
        .get();

    List<Map<String, dynamic>> result = [];

    for (var userDoc in querySnapshot.docs) {
      final userDocument = userDoc.reference;
      CollectionReference complaints = userDocument.collection('complaints');

      QuerySnapshot complaintsSnapshot =
          await complaints.where('status', isEqualTo: 'Under Review').get();
      Map<String, dynamic> userData = userDoc.data();
      for (var complaintDoc in complaintsSnapshot.docs) {
        Map<String, dynamic> complaintData =
            complaintDoc.data() as Map<String, dynamic>;

        Map<String, dynamic> combinedData = {
          ...userData,
          'complaint': complaintData,
        };
        result.add(combinedData);
      }
    }

    return result;
  }

  static Future<List<Map<String, dynamic>>> checkSpecificOpenComplaints({
    required String phoneNumber,
    required String productName,
    required String brand,
  }) async {
    final querySnapshot = await fireStoreUserSupportCollection
        .where('phoneNumber', isEqualTo: phoneNumber)
        .where('brand', isEqualTo: brand)
        .get();

    List<Map<String, dynamic>> result = [];

    for (var userDoc in querySnapshot.docs) {
      final userDocument = userDoc.reference;
      CollectionReference complaints = userDocument.collection('complaints');

      QuerySnapshot complaintsSnapshot = await complaints
          .where('status', isEqualTo: 'Under Review')
          .where('phoneNumber', isEqualTo: phoneNumber)
          .where('productName', isEqualTo: productName)
          .get();

      Map<String, dynamic> userData = userDoc.data();

      for (var complaintDoc in complaintsSnapshot.docs) {
        Map<String, dynamic> complaintData =
            complaintDoc.data() as Map<String, dynamic>;

        Map<String, dynamic> combinedData = {
          ...userData,
          'complaint': complaintData,
        };

        result.add(combinedData);
      }
    }

    return result;
  }

  static Future<void> updateCurrentProductStatus(
      {required String phoneNumber,
      required String productName,
      required String newcurrentProductStatus,
      required String newStatus}) async {
    final querySnapshot = await fireStoreUserSupportCollection
        .where('phoneNumber', isEqualTo: phoneNumber)
        .get();

    if (querySnapshot.docs.isEmpty) {
      throw Exception("No user found with the specified phone number.");
    }

    final userDocument = querySnapshot.docs.first.reference;

    CollectionReference complaints = userDocument.collection('complaints');

    final complaintSnapshot =
        await complaints.where('productName', isEqualTo: productName).get();

    if (complaintSnapshot.docs.isEmpty) {
      throw Exception("No complaint found with the specified bot name.");
    }

    final complaintDocument = complaintSnapshot.docs.first.reference;

    await complaintDocument.update({
      'currentProductStatus': newcurrentProductStatus,
      'status': newStatus,
    });
  }

  static Future<List<String>> newOtherBotslatestComplaints(
      {required String phoneNumber, required String brand}) async {
    List<String> pendingProductNames = [];
    final querySnapshot = await fireStoreUserSupportCollection
        .where('phoneNumber', isEqualTo: "91$phoneNumber")
        .where('brand', isEqualTo: brand)
        .limit(1)
        .get();

    final userDocument = querySnapshot.docs.first.reference;

    CollectionReference complaints = userDocument.collection('complaints');

    QuerySnapshot complaintsSnapshot =
        await complaints.where('status', isEqualTo: 'Under Review').get();

    for (var complaintDoc in complaintsSnapshot.docs) {
      pendingProductNames.add(complaintDoc['productName']);
    }

    return pendingProductNames;
  }

  static Future<bool> phoneNumberRegCheck(String phoneNumber) async {
    try {
      final docRef = fireStoreUserSupportCollection.doc("91$phoneNumber");

      final docSnapshot = await docRef.get();

      if (docSnapshot.exists) {
        return true;
      } else {
        return false;
      }
    } catch (e) {
      print("phoneNumber check registration error ${e.toString()}");
    }
    return false;
  }

  static Future<void> registerSupportDetail({
    required String phoneNumber,
    required String name,
    required String email,
    required String address,
    required String landmark,
    required String state,
    required String city,
    required String pincode,
  }) async {
    return await fireStoreUserSupportCollection.doc("91$phoneNumber").set({
      "phoneNumber": "91$phoneNumber",
      "name": name,
      "email": email,
      "address": address,
      "landmark": landmark,
      "state": state,
      "city": city,
      "pincode": pincode,
      "timeStamp": Timestamp.now()
    });
  }

  static Future<Map<String, String>> addComplaint({
    required String phoneNumber,
    required String botName,
    required String product,
    required String productIssue,
    required String model,
    required String purchaseDate,
    required String warrantyPeriod,
  }) async {
    DocumentReference userDocument =
        fireStoreUserSupportCollection.doc("91$phoneNumber");

    String ticketRef = await userDocument.collection("complaints").add({
      "phoneNumber": "91$phoneNumber",
      "productName": botName,
      "product": product,
      "productIssue": productIssue,
      "model": model,
      "purchaseDate": purchaseDate,
      "warrantyPeriod": warrantyPeriod,
      "status": "Under Review",
      "currentProductStatus": "Currently being reviewed",
      "generatedTicketId": "",
      "timeStamp": Timestamp.now(),
    }).then((DocumentReference doc) async {
      String ticketId = doc.id;
      await userDocument
          .collection("complaints")
          .doc(ticketId)
          .update({"generatedTicketId": ticketId});
      return ticketId;
    });
    DocumentSnapshot complaintSnapshot =
        await userDocument.collection("complaints").doc(ticketRef).get();
    Timestamp timeStamp = complaintSnapshot["timeStamp"];

    DateTime dateTime = timeStamp.toDate();
    String formattedDate = DateFormat('dd/MM/yy').format(dateTime);
    String formattedTime = DateFormat('hh:mm a').format(dateTime);

    return {
      "ticketRef": ticketRef,
      "timeStamp": "$formattedDate at $formattedTime",
    };
  }

  static Future<String> checkComplaintUpdates(
      {required String phoneNumber, required String product}) async {
    CollectionReference userDetailsSupport =
        FirebaseFirestore.instance.collection('userDetailsSupport');

    DocumentReference userDocRef = userDetailsSupport.doc("91$phoneNumber");

    CollectionReference complaints = userDocRef.collection('complaints');

    QuerySnapshot complaintsSnapshot =
        await complaints.where('product', isEqualTo: product).get();

    if (complaintsSnapshot.docs.isNotEmpty) {
      return complaintsSnapshot.docs.first["currentProductStatus"];
    }
    return "There isn't any current status we will get back to you once we have an update";
  }

  static Future<List<String>> latestComplaints(
      String phoneNumber, String botName) async {
    List<String> pendingProductNames = [];
    CollectionReference userDetailsSupport =
        FirebaseFirestore.instance.collection('userDetailsSupport');

    DocumentReference userDocRef = userDetailsSupport.doc("91$phoneNumber");

    CollectionReference complaints = userDocRef.collection('complaints');

    QuerySnapshot complaintsSnapshot = await complaints
        .where('status', isEqualTo: 'Under Review')
        .where('productName', isEqualTo: botName)
        .get();

    for (var complaintDoc in complaintsSnapshot.docs) {
      pendingProductNames.add(complaintDoc['product']);
    }

    return pendingProductNames;
  }
}
