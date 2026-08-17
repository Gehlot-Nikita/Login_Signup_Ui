import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // =========================================================
  // CREATE ACCOUNT
  // =========================================================

  Future<UserCredential> createAccount({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential credential =
          await _auth.createUserWithEmailAndPassword(
        email: email.trim().toLowerCase(),
        password: password,
      );

      final User? user = credential.user;

      if (user != null) {
        await user.sendEmailVerification();
      }

      return credential;
    } on FirebaseAuthException catch (e) {
      throw _getAuthErrorMessage(e);
    } catch (e) {
      throw e.toString();
    }
  }

  // =========================================================
  // LOGIN
  // =========================================================

  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential credential =
          await _auth.signInWithEmailAndPassword(
        email: email.trim().toLowerCase(),
        password: password,
      );

      User? user = credential.user;

      if (user == null) {
        throw 'Unable to login. Please try again.';
      }

      // IMPORTANT:
      // Get latest Firebase user information.
      await user.reload();

      user = _auth.currentUser;

      if (user == null) {
        throw 'Unable to login. Please try again.';
      }

      // Check email verification
      if (!user.emailVerified) {
        await _auth.signOut();

        throw 'Please verify your Gmail address before logging in.';
      }

      return credential;
    } on FirebaseAuthException catch (e) {
      throw _getAuthErrorMessage(e);
    } catch (e) {
      throw e.toString();
    }
  }

  // =========================================================
  // RESEND VERIFICATION EMAIL
  // =========================================================

  Future<void> resendVerificationEmail({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential credential =
          await _auth.signInWithEmailAndPassword(
        email: email.trim().toLowerCase(),
        password: password,
      );

      final User? user = credential.user;

      if (user == null) {
        throw 'Unable to find your account.';
      }

      await user.reload();

      final User? refreshedUser = _auth.currentUser;

      if (refreshedUser == null) {
        throw 'Unable to find your account.';
      }

      if (refreshedUser.emailVerified) {
        throw 'Your Gmail is already verified. You can login now.';
      }

      await refreshedUser.sendEmailVerification();

      await _auth.signOut();
    } on FirebaseAuthException catch (e) {
      throw _getAuthErrorMessage(e);
    } catch (e) {
      throw e.toString();
    }
  }

  // =========================================================
  // RESET PASSWORD
  // =========================================================

  Future<void> resetPassword({
    required String email,
  }) async {
    try {
      await _auth.sendPasswordResetEmail(
        email: email.trim().toLowerCase(),
      );
    } on FirebaseAuthException catch (e) {
      throw _getAuthErrorMessage(e);
    } catch (e) {
      throw 'Unable to send password reset email.';
    }
  }

  // =========================================================
  // LOGOUT
  // =========================================================

  Future<void> logout() async {
    await _auth.signOut();
  }

  // =========================================================
  // CURRENT USER
  // =========================================================

  User? get currentUser {
    return _auth.currentUser;
  }

  // =========================================================
  // ERROR HANDLER
  // =========================================================

  String _getAuthErrorMessage(
    FirebaseAuthException e,
  ) {
    switch (e.code) {
      case 'invalid-email':
        return 'Please enter a valid Gmail address.';

      case 'email-already-in-use':
        return 'This Gmail is already registered. Please login.';

      case 'weak-password':
        return 'Password is too weak.';

      case 'user-not-found':
        return 'No account found with this Gmail.';

      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect Gmail or password.';

      case 'user-disabled':
        return 'This account has been disabled.';

      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';

      case 'network-request-failed':
        return 'Network error. Please check your internet connection.';

      case 'operation-not-allowed':
        return 'Email/Password authentication is not enabled in Firebase.';

      default:
        return e.message ??
            'Authentication failed. Please try again.';
    }
  }
}