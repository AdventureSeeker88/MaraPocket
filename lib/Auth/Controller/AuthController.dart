import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthController extends GetxController {
  static AuthController instance = Get.find();

  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Rxn<User> firebaseUser = Rxn<User>();

  @override
  void onInit() {
    super.onInit();
    firebaseUser.bindStream(_auth.authStateChanges());
  }

  /// ---------------------------
  /// Register with Email & Password
  /// ---------------------------
  Future<void> registerWithEmail(
      {required String email,
        required String password,
        required String name}) async {
    try {
      UserCredential userCredential = await _auth
          .createUserWithEmailAndPassword(email: email, password: password);

      // Save user profile in Firestore
      await _firestore.collection("users").doc(userCredential.user!.uid).set({
        "uid": userCredential.user!.uid,
        "name": name,
        "email": email,
        "createdAt": DateTime.now(),
      });

      Get.snackbar("Success", "Account created successfully!");
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", e.message ?? "Something went wrong");
    }
  }

  /// ---------------------------
  /// Sign in with Email & Password
  /// ---------------------------
  Future<void> signInWithEmail(
      {required String email, required String password}) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);
      Get.snackbar("Success", "Logged in successfully!");
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", e.message ?? "Login failed");
    }
  }

  /// ---------------------------
  /// Google Sign-In
  /// ---------------------------
  /// ---------------------------
  /// Google Sign-In
  /// ---------------------------
  Future<void> signInWithGoogle() async {
    try {
      final GoogleSignIn _googleSignIn = GoogleSignIn(
        scopes: [
          'email',
          'profile',
        ],
      );

      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) return; // user canceled login

      final GoogleSignInAuthentication googleAuth =
      await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      UserCredential userCredential =
      await _auth.signInWithCredential(credential);

      // Save user data to Firestore if new user
      DocumentSnapshot userDoc = await _firestore
          .collection("users")
          .doc(userCredential.user!.uid)
          .get();

      if (!userDoc.exists) {
        await _firestore.collection("users").doc(userCredential.user!.uid).set({
          "uid": userCredential.user!.uid,
          "name": userCredential.user!.displayName ?? "",
          "email": userCredential.user!.email ?? "",
          "photoUrl": userCredential.user!.photoURL ?? "",
          "createdAt": DateTime.now(),
        });
      }

      Get.snackbar("Success", "Logged in with Google!");
    } on FirebaseAuthException catch (e) {
      Get.snackbar("Error", e.message ?? "Google Sign-In failed");
    } catch (e) {
      Get.snackbar("Error", "Google Sign-In failed: $e");
    }
  }


  /// ---------------------------
  /// Profile Setup / Update
  /// ---------------------------
  Future<void> setupProfile({
    required String uid,
    required String name,
    required String phone,
    String? photoUrl,
  }) async {
    try {
      await _firestore.collection("users").doc(uid).update({
        "name": name,
        "phone": phone,
        "photoUrl": photoUrl ?? "",
        "updatedAt": DateTime.now(),
      });

      Get.snackbar("Success", "Profile updated!");
    } catch (e) {
      Get.snackbar("Error", "Profile update failed: $e");
    }
  }

  /// ---------------------------
  /// Sign Out
  /// ---------------------------
  Future<void> signOut() async {
    await _auth.signOut();
    await GoogleSignIn().signOut();
  }
}
