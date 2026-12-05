import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthService {
  static Future<void>? _googleSignInInitialization;

  Stream<String?> get loggedUserId$ =>
      FirebaseAuth.instance.authStateChanges().map((User? user) => user?.uid);

  Future<void> signInWithGoogle() async {
    await _initializeGoogleSignIn();
    final GoogleSignInAccount googleUser;
    try {
      googleUser = await GoogleSignIn.instance.authenticate();
    } on GoogleSignInException catch (exception) {
      if (exception.code == GoogleSignInExceptionCode.canceled) return;
      rethrow;
    }
    final OAuthCredential authCredential = GoogleAuthProvider.credential(
      idToken: googleUser.authentication.idToken,
    );
    await FirebaseAuth.instance.signInWithCredential(authCredential);
  }

  Future<void> _initializeGoogleSignIn() async {
    try {
      await (_googleSignInInitialization ??= GoogleSignIn.instance
          .initialize());
    } catch (_) {
      _googleSignInInitialization = null;
      rethrow;
    }
  }

  Future<void> signOut() async {
    await FirebaseAuth.instance.signOut();
  }
}
