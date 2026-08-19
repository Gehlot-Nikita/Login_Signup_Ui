import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  // ============================================================
  // CREATE ACCOUNT
  // ============================================================

  Future<UserCredential> createAccount({
    required String email,
    required String password,
    String? name,
    String? mobile,
  }) async {
    try {
      final credential =
          await _auth.createUserWithEmailAndPassword(
        email: email.trim().toLowerCase(),
        password: password,
      );

      final user = credential.user;

      if (user == null) {
        throw Exception(
          'Unable to create Firebase account.',
        );
      }

      // Save display name in Firebase Authentication.
      if (name != null &&
          name.trim().isNotEmpty) {
        await user.updateDisplayName(
          name.trim(),
        );
      }

      // ========================================================
      // SEND VERIFICATION EMAIL
      // ========================================================

      await user.sendEmailVerification();

      // ========================================================
      // SAVE USER IN FIRESTORE
      // ========================================================

      await _firestore
          .collection('users')
          .doc(user.uid)
          .set(
        {
          'uid': user.uid,
          'name': name?.trim() ?? '',
          'email': user.email ?? email,
          'mobile': mobile?.trim() ?? '',
          'emailVerified': false,
          'createdAt':
              FieldValue.serverTimestamp(),
          'updatedAt':
              FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );

      // ========================================================
      // ACCOUNT CREATED ACTIVITY
      // ========================================================

      await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('activities')
          .add(
        {
          'type': 'account_created',
          'title': 'Account Created',
          'description':
              'Your account was successfully created.',
          'createdAt':
              FieldValue.serverTimestamp(),
        },
      );

      return credential;
    } on FirebaseAuthException catch (e) {
      throw Exception(
        _getAuthErrorMessage(e),
      );
    }
  }

  // ============================================================
  // LOGIN
  // ============================================================

  Future<UserCredential> login({
    required String email,
    required String password,
  }) async {
    try {
      final credential =
          await _auth.signInWithEmailAndPassword(
        email: email.trim().toLowerCase(),
        password: password,
      );

      final user = credential.user;

      if (user == null) {
        throw Exception(
          'Unable to login.',
        );
      }

      // IMPORTANT:
      // Get the latest verification status from Firebase.
      await user.reload();

      final refreshedUser =
          _auth.currentUser;

      if (refreshedUser == null) {
        throw Exception(
          'Unable to load user account.',
        );
      }

      // ========================================================
      // BLOCK UNVERIFIED USERS
      // ========================================================

      if (!refreshedUser.emailVerified) {
        throw Exception(
          'Please verify your Gmail address before logging in.',
        );
      }

      // ========================================================
      // UPDATE FIRESTORE USER STATUS
      // ========================================================

      await _firestore
          .collection('users')
          .doc(refreshedUser.uid)
          .set(
        {
          'emailVerified': true,
          'updatedAt':
              FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );

      // ========================================================
      // LOGIN ACTIVITY
      // ========================================================

      await _firestore
          .collection('users')
          .doc(refreshedUser.uid)
          .collection('activities')
          .add(
        {
          'type': 'login',
          'title': 'Login Successful',
          'description':
              'You successfully logged into your account.',
          'createdAt':
              FieldValue.serverTimestamp(),
        },
      );

      return credential;
    } on FirebaseAuthException catch (e) {
      throw Exception(
        _getAuthErrorMessage(e),
      );
    }
  }

  // ============================================================
  // RESEND VERIFICATION EMAIL
  // ============================================================

  Future<void> resendVerificationEmail() async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception(
        'No logged-in user found.',
      );
    }

    await user.reload();

    final refreshedUser =
        _auth.currentUser;

    if (refreshedUser == null) {
      throw Exception(
        'Unable to load your account.',
      );
    }

    if (refreshedUser.emailVerified) {
      throw Exception(
        'Your email is already verified.',
      );
    }

    await refreshedUser.sendEmailVerification();
  }

  // ============================================================
  // CHECK EMAIL VERIFICATION
  // ============================================================

  Future<bool> checkEmailVerification() async {
    final user = _auth.currentUser;

    if (user == null) {
      return false;
    }

    await user.reload();

    final refreshedUser =
        _auth.currentUser;

    if (refreshedUser == null) {
      return false;
    }

    final verified =
        refreshedUser.emailVerified;

    // Update Firestore when verification succeeds.
    if (verified) {
      await _firestore
          .collection('users')
          .doc(refreshedUser.uid)
          .set(
        {
          'emailVerified': true,
          'updatedAt':
              FieldValue.serverTimestamp(),
        },
        SetOptions(merge: true),
      );
    }

    return verified;
  }

  // ============================================================
  // LOGOUT
  // ============================================================

  Future<void> logout() async {
    final user = _auth.currentUser;

    if (user != null) {
      try {
        await _firestore
            .collection('users')
            .doc(user.uid)
            .collection('activities')
            .add(
          {
            'type': 'logout',
            'title': 'Logged Out',
            'description':
                'You logged out of your account.',
            'createdAt':
                FieldValue.serverTimestamp(),
          },
        );
      } catch (_) {
        // Do not block logout if activity logging fails.
      }
    }

    await _auth.signOut();
  }

  // ============================================================
  // SIGN OUT
  // ============================================================

  Future<void> signOut() async {
    await logout();
  }

  // ============================================================
  // RESET PASSWORD
  // ============================================================

  Future<void> resetPassword({
    required String email,
  }) async {
    try {
      await _auth.sendPasswordResetEmail(
        email: email.trim().toLowerCase(),
      );
    } on FirebaseAuthException catch (e) {
      throw Exception(
        _getAuthErrorMessage(e),
      );
    }
  }

  // ============================================================
  // AUTH ERROR MESSAGES
  // ============================================================

  String _getAuthErrorMessage(
    FirebaseAuthException e,
  ) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'This Gmail address is already registered.';

      case 'invalid-email':
        return 'Please enter a valid Gmail address.';

      case 'weak-password':
        return 'The password is too weak.';

      case 'user-not-found':
        return 'No account found with this Gmail address.';

      case 'wrong-password':
      case 'invalid-credential':
        return 'Incorrect Gmail or password.';

      case 'user-disabled':
        return 'This account has been disabled.';

      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';

      case 'network-request-failed':
        return 'Network error. Please check your internet connection.';

      default:
        return e.message ??
            'Authentication failed.';
    }
  }
}