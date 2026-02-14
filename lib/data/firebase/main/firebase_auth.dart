import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthentication {
  static final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  static GoogleSignInAccount? _googleSignInAccount;

  get user => _firebaseAuth.currentUser;

  // static Future getUserContacts() async {
  //   String host = "https://people.googleapis.com";
  //   // String endPointEmails =
  //   //     "/v1/people/me/connections?personFields=names,emailAddresses";
  //   String endPointNumbers =
  //       "/v1/people/me/connections?personFields=names,phoneNumbers,emailAddresses";
  //   if (_googleSignInAccount == null) {
  //     throw Exception('User is not google signed in.');
  //   }

  //   final header = await _googleSignInAccount!.authHeaders;

  //   final Dio dio = Dio();

  //   final request = await dio.get("$host$endPointNumbers",
  //       options: Options(headers: header));

  //   if (request.statusCode == 200) {
  //     print("This is body ${request.data}");
  //   } else {
  //     print("Failed body ${request.data}");
  //   }
  // }

  static Future<User?> googleSignIn() async {
    final GoogleSignInAccount? googleSignInAccount =
        await GoogleSignIn().signIn();
    final GoogleSignInAuthentication googleSignInAuthentication =
        await googleSignInAccount!.authentication;

    final AuthCredential credential = GoogleAuthProvider.credential(
      accessToken: googleSignInAuthentication.accessToken,
      idToken: googleSignInAuthentication.idToken,
    );

    final UserCredential authResult =
        await _firebaseAuth.signInWithCredential(credential);
    final User? user = authResult.user;

    return user;
  }

  static Future<User> signUp(
      {required String email, required String password}) async {
    UserCredential result = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email, password: password);
    final user = result.user!;
    return user;
  }

  static Future<User> logIn(
      {required String email, required String password}) async {
    UserCredential result = await _firebaseAuth.signInWithEmailAndPassword(
        email: email, password: password);
    final user = result.user!;
    return user;
  }

  static Future<User> signInAnnoymously() async {
    UserCredential result = await _firebaseAuth.signInAnonymously();
    final user = result.user!;
    return user;
  }

  static Future<void> signOut() async => await _firebaseAuth.signOut();
}
