import 'package:firebase_auth/firebase_auth.dart';

class AuthErrorHandler {
  AuthErrorHandler._();

  static String message(
    Object error,
  ) {
    if (error
        is! FirebaseAuthException) {
      return error
          .toString()
          .replaceFirst(
            'Exception: ',
            '',
          );
    }

    switch (error.code) {
      case 'invalid-email':
        return 'Please enter a valid email address.';

      case 'user-not-found':
        return 'No account found with this email.';

      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect email or password.';

      case 'email-already-in-use':
        return 'This email is already registered.';

      case 'weak-password':
        return 'Password is too weak. Use a stronger password.';

      case 'user-disabled':
        return 'This account has been disabled.';

      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';

      case 'network-request-failed':
        return 'Network error. Please check your internet connection.';

      case 'requires-recent-login':
        return 'Please login again before making this security change.';

      case 'operation-not-allowed':
        return 'This authentication method is currently disabled.';

      default:
        return error.message ??
            'Something went wrong. Please try again.';
    }
  }
}