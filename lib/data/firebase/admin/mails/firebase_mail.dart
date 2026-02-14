import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:servervanilla2026/domain/models/admin/mail/mail_model.dart';
import 'package:servervanilla2026/domain/models/chats/message/message_add_model.dart';

class FirebaseMail {
  static final fireStoreMailCollection = FirebaseFirestore.instance.collection(
    "mail",
  );

  static Future<void> addMail(MailModel mailMessage) async {
    try {
      print("This is the mail to and message $mailMessage");
      await fireStoreMailCollection.add(mailMessage.toMap());
    } catch (e) {
      print("Mail error : ${e.toString()}");
    }
  }

  static Stream<List<MessageAdd>> getMailStream(String email) {
    return FirebaseFirestore.instance
        .collection('mail')
        .where('bcc', arrayContains: email)
        .snapshots()
        .map(
          (querySnapshot) => querySnapshot.docs.map((doc) {
            var message = doc['message'];
            var timestamp = doc['delivery']["endTime"].toDate();
            return MessageAdd(message: message, timestamp: timestamp);
          }).toList(),
        );
  }
}
