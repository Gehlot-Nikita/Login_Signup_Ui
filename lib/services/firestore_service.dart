import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  FirestoreService._();

  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  static final FirebaseAuth _auth =
      FirebaseAuth.instance;

  // ============================================================
  // CURRENT USER
  // ============================================================

  static User? get currentUser =>
      _auth.currentUser;

  // ============================================================
  // USER DOCUMENT
  // ============================================================

  static DocumentReference<Map<String, dynamic>>
      _userRef(String uid) {
    return _firestore
        .collection('users')
        .doc(uid);
  }

  // ============================================================
  // CREATE / UPDATE USER PROFILE
  // ============================================================

  static Future<void> createUserProfile({
    required User user,
    String? name,
  }) async {
    final ref =
        _userRef(user.uid);

    final snapshot =
        await ref.get();

    if (snapshot.exists) {
      await ref.set(
        {
          'email': user.email,
          'emailVerified':
              user.emailVerified,
          'updatedAt':
              FieldValue.serverTimestamp(),
        },
        SetOptions(
          merge: true,
        ),
      );

      return;
    }

    await ref.set({
      'uid': user.uid,
      'name':
          name?.trim().isNotEmpty == true
              ? name!.trim()
              : user.displayName ??
                  'User',
      'email': user.email,
      'emailVerified':
          user.emailVerified,
      'createdAt':
          FieldValue.serverTimestamp(),
      'updatedAt':
          FieldValue.serverTimestamp(),
    });
  }

  // ============================================================
  // GET USER PROFILE
  // ============================================================

  static Future<
      DocumentSnapshot<Map<String, dynamic>>>
      getUserProfile() async {
    final user =
        _auth.currentUser;

    if (user == null) {
      throw Exception(
        'No logged-in user found.',
      );
    }

    return await _userRef(
      user.uid,
    ).get();
  }

  // ============================================================
  // USER PROFILE STREAM
  // ============================================================

  static Stream<
      DocumentSnapshot<Map<String, dynamic>>>
      userProfileStream() {
    final user =
        _auth.currentUser;

    if (user == null) {
      return const Stream.empty();
    }

    return _userRef(
      user.uid,
    ).snapshots();
  }

  // ============================================================
  // UPDATE USER PROFILE
  // ============================================================

  static Future<void> updateUserProfile({
    String? name,
    String? email,
    bool? emailVerified,
  }) async {
    final user =
        _auth.currentUser;

    if (user == null) {
      throw Exception(
        'No logged-in user found.',
      );
    }

    final data =
        <String, dynamic>{
      'updatedAt':
          FieldValue.serverTimestamp(),
    };

    if (name != null) {
      data['name'] =
          name.trim();
    }

    if (email != null) {
      data['email'] =
          email.trim();
    }

    if (emailVerified != null) {
      data['emailVerified'] =
          emailVerified;
    }

    await _userRef(
      user.uid,
    ).set(
      data,
      SetOptions(
        merge: true,
      ),
    );
  }

  // ============================================================
  // ADD ACTIVITY
  // ============================================================

  static Future<void> addActivity({
    required String type,
    required String title,
    required String description,
  }) async {
    final user =
        _auth.currentUser;

    if (user == null) {
      return;
    }

    await _userRef(
      user.uid,
    )
        .collection('activities')
        .add({
      'type': type,
      'title': title,
      'description':
          description,
      'createdAt':
          FieldValue.serverTimestamp(),
    });
  }

  // ============================================================
  // ACTIVITY STREAM
  // ============================================================

  static Stream<
      QuerySnapshot<Map<String, dynamic>>>
      activitiesStream() {
    final user =
        _auth.currentUser;

    if (user == null) {
      return const Stream.empty();
    }

    return _userRef(
      user.uid,
    )
        .collection('activities')
        .orderBy(
          'createdAt',
          descending: true,
        )
        .limit(50)
        .snapshots();
  }

  // ============================================================
  // DELETE ALL ACTIVITIES
  // ============================================================

  static Future<void>
      deleteAllActivities() async {
    final user =
        _auth.currentUser;

    if (user == null) {
      return;
    }

    final snapshot =
        await _userRef(
      user.uid,
    )
        .collection('activities')
        .get();

    final batch =
        _firestore.batch();

    for (final doc
        in snapshot.docs) {
      batch.delete(doc.reference);
    }

    await batch.commit();
  }
}