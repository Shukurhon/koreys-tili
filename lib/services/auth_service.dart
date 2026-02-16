import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'progress_service.dart';
import 'lesson_service.dart';
import 'firestore_service.dart';

class AuthService {
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  static final GoogleSignIn _googleSignIn = GoogleSignIn();

  static User? get currentUser => _auth.currentUser;
  static bool get isLoggedIn => _auth.currentUser != null;
  static Stream<User?> get authStateChanges => _auth.authStateChanges();

  static Future<User?> signInWithGoogle() async {
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
    if (googleUser == null) return null;

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;

    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    final userCredential = await _auth.signInWithCredential(credential);
    return userCredential.user;
  }

  static Future<void> signOut() async {
    // Lokal ma'lumotlarni tozalash
    await ProgressService.clearLocal();
    LessonService.clearCache();
    await _googleSignIn.signOut();
    await _auth.signOut();
  }

  /// Hisobni butunlay o'chirish (Firestore + Firebase Auth)
  static Future<bool> deleteAccount() async {
    try {
      final user = _auth.currentUser;
      if (user == null) return false;

      final uid = user.uid;

      // Firestore dan ma'lumotlarni o'chirish
      await FirestoreService.deleteUser(uid);

      // Lokal ma'lumotlarni tozalash
      await ProgressService.clearLocal();
      LessonService.clearCache();

      // Google Sign-In dan chiqish
      await _googleSignIn.signOut();

      // Firebase Auth dan hisobni o'chirish
      await user.delete();

      return true;
    } catch (_) {
      // Agar re-authentication kerak bo'lsa
      return false;
    }
  }
}
