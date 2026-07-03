import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class AdminAuthController extends GetxController {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final Rxn<User> currentUser = Rxn<User>();

  @override
  void onInit() {
    super.onInit();
    currentUser.bindStream(_auth.authStateChanges());
  }

  bool get isLoggedIn => currentUser.value != null;

  Future<String?> login(String email, String password) async {
    try {
      await _auth.signInWithEmailAndPassword(
          email: email.trim(), password: password);
      return null;
    } on FirebaseAuthException catch (e) {
      return e.message ?? 'Login failed. Check your email/password.';
    }
  }

  Future<void> logout() => _auth.signOut();
}
