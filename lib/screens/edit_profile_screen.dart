import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() =>
      _EditProfileScreenState();
}

class _EditProfileScreenState
    extends State<EditProfileScreen> {
  final GlobalKey<FormState> _formKey =
      GlobalKey<FormState>();

  final TextEditingController nameController =
      TextEditingController();

  late final TextEditingController emailController;

  bool saving = false;

  User? get currentUser =>
      FirebaseAuth.instance.currentUser;

  @override
  void initState() {
    super.initState();

    final user =
        FirebaseAuth.instance.currentUser;

    final email =
        user?.email ?? '';

    // Use Firebase displayName first.
    // If name is not saved yet, use Gmail username.
    final existingName =
        user?.displayName?.trim();

    final initialName =
        existingName != null &&
                existingName.isNotEmpty
            ? existingName
            : _getEmailName(email);

    nameController.text = initialName;

    emailController =
        TextEditingController(
      text: email,
    );
  }

  // ============================================================
  // SAVE PROFILE
  // ============================================================

  Future<void> saveProfile() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    final name =
        nameController.text.trim();

    setState(() {
      saving = true;
    });

    try {
      final user =
          FirebaseAuth.instance.currentUser;

      if (user == null) {
        throw 'User session not found. Please login again.';
      }

      await user.updateDisplayName(name);

      // Refresh Firebase user data.
      await user.reload();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Profile updated successfully.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );

      // Return true so ProfileScreen can refresh.
      Navigator.pop(
        context,
        true,
      );
    } on FirebaseAuthException catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            _firebaseError(e),
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            e.toString(),
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          saving = false;
        });
      }
    }
  }

  // ============================================================
  // NAME VALIDATION
  // ============================================================

  String? validateName(String? value) {
    final name =
        value?.trim() ?? '';

    if (name.isEmpty) {
      return 'Please enter your full name';
    }

    if (name.length < 2) {
      return 'Name must contain at least 2 characters';
    }

    if (name.length > 50) {
      return 'Name must not exceed 50 characters';
    }

    final regex = RegExp(
      r"^[a-zA-Z]+(?:[ .'-][a-zA-Z]+)*$",
    );

    if (!regex.hasMatch(name)) {
      return 'Please enter a valid name';
    }

    return null;
  }

  // ============================================================
  // EMAIL USERNAME
  // ============================================================

  String _getEmailName(
    String email,
  ) {
    if (!email.contains('@')) {
      return '';
    }

    final username =
        email.split('@').first;

    if (username.isEmpty) {
      return '';
    }

    return username;
  }

  // ============================================================
  // FIREBASE ERROR
  // ============================================================

  String _firebaseError(
    FirebaseAuthException e,
  ) {
    switch (e.code) {
      case 'requires-recent-login':
        return 'Please login again before updating your profile.';

      case 'network-request-failed':
        return 'Network error. Please check your internet connection.';

      default:
        return e.message ??
            'Unable to update your profile.';
    }
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    final user =
        FirebaseAuth.instance.currentUser;

    final email =
        user?.email ?? 'No email available';

    final name =
        nameController.text.trim();

    return Scaffold(
      backgroundColor:
          const Color(0xffF6F7FB),

      appBar: AppBar(
        backgroundColor:
            const Color(0xffF6F7FB),

        elevation: 0,

        leading: IconButton(
          onPressed: saving
              ? null
              : () {
                  Navigator.pop(
                    context,
                  );
                },

          icon: const Icon(
            Icons.arrow_back_rounded,
            color:
                Color(0xff171725),
          ),
        ),

        title: const Text(
          'Edit Profile',

          style: TextStyle(
            color:
                Color(0xff171725),
            fontWeight:
                FontWeight.bold,
          ),
        ),

        centerTitle: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          physics:
              const BouncingScrollPhysics(),

          padding:
              const EdgeInsets.fromLTRB(
            20,
            10,
            20,
            30,
          ),

          child: Form(
            key: _formKey,

            child: Column(
              children: [
                // ==================================================
                // PROFILE AVATAR
                // ==================================================

                Container(
                  height: 100,
                  width: 100,

                  decoration:
                      const BoxDecoration(
                    shape: BoxShape.circle,

                    gradient:
                        LinearGradient(
                      begin:
                          Alignment.topLeft,
                      end:
                          Alignment.bottomRight,

                      colors: [
                        Color(0xff4F46E5),
                        Color(0xff9333EA),
                      ],
                    ),
                  ),

                  child: Center(
                    child: Text(
                      _getInitial(
                        name,
                        email,
                      ),

                      style:
                          const TextStyle(
                        color:
                            Colors.white,
                        fontSize: 38,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  height: 12,
                ),

                const Text(
                  'Update your profile information',

                  style: TextStyle(
                    color:
                        Colors.grey,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(
                  height: 28,
                ),

                // ==================================================
                // NAME
                // ==================================================

                _fieldLabel(
                  'Full Name',
                ),

                const SizedBox(
                  height: 8,
                ),

                TextFormField(
                  controller:
                      nameController,

                  enabled: !saving,

                  textCapitalization:
                      TextCapitalization.words,

                  keyboardType:
                      TextInputType.name,

                  validator:
                      validateName,

                  onChanged: (_) {
                    setState(() {});
                  },

                  decoration:
                      _inputDecoration(
                    hint:
                        'Enter your full name',

                    icon:
                        Icons.person_outline_rounded,
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                // ==================================================
                // EMAIL
                // ==================================================

                _fieldLabel(
                  'Email Address',
                ),

                const SizedBox(
                  height: 8,
                ),

                TextFormField(
                  controller:
                      emailController,

                  readOnly: true,

                  decoration:
                      _inputDecoration(
                    hint:
                        'Your Gmail address',

                    icon:
                        Icons.email_outlined,
                  ),
                ),

                const SizedBox(
                  height: 8,
                ),

                const Align(
                  alignment:
                      Alignment.centerLeft,

                  child: Text(
                    'Your verified Gmail address cannot be changed here.',

                    style: TextStyle(
                      color:
                          Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ),

                const SizedBox(
                  height: 30,
                ),

                // ==================================================
                // SAVE BUTTON
                // ==================================================

                SizedBox(
                  width:
                      double.infinity,

                  height: 54,

                  child:
                      ElevatedButton(
                    onPressed:
                        saving
                            ? null
                            : saveProfile,

                    style:
                        ElevatedButton
                            .styleFrom(
                      backgroundColor:
                          const Color(
                        0xff4F46E5,
                      ),

                      disabledBackgroundColor:
                          const Color(
                        0xffA5A5C8,
                      ),

                      foregroundColor:
                          Colors.white,

                      elevation: 0,

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                          16,
                        ),
                      ),
                    ),

                    child: saving
                        ? const SizedBox(
                            height: 22,
                            width: 22,

                            child:
                                CircularProgressIndicator(
                              strokeWidth: 2,

                              color:
                                  Colors.white,
                            ),
                          )
                        : const Text(
                            'SAVE CHANGES',

                            style:
                                TextStyle(
                              fontSize: 15,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                  ),
                ),

                const SizedBox(
                  height: 15,
                ),

                // ==================================================
                // CANCEL
                // ==================================================

                SizedBox(
                  width:
                      double.infinity,

                  height: 50,

                  child:
                      TextButton(
                    onPressed:
                        saving
                            ? null
                            : () {
                                Navigator.pop(
                                  context,
                                );
                              },

                    child:
                        const Text(
                      'Cancel',
                      style:
                          TextStyle(
                        color:
                            Colors.grey,
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ============================================================
  // FIELD LABEL
  // ============================================================

  Widget _fieldLabel(
    String text,
  ) {
    return Align(
      alignment:
          Alignment.centerLeft,

      child: Text(
        text,

        style:
            const TextStyle(
          fontSize: 14,
          fontWeight:
              FontWeight.w600,
          color:
              Color(0xff171725),
        ),
      ),
    );
  }

  // ============================================================
  // INPUT DECORATION
  // ============================================================

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,

      prefixIcon: Icon(
        icon,

        color:
            const Color(
          0xff4F46E5,
        ),
      ),

      filled: true,

      fillColor:
          Colors.white,

      contentPadding:
          const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 17,
      ),

      border:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
          16,
        ),

        borderSide:
            const BorderSide(
          color:
              Color(0xffEEEEF4),
        ),
      ),

      enabledBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
          16,
        ),

        borderSide:
            const BorderSide(
          color:
              Color(0xffEEEEF4),
        ),
      ),

      focusedBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
          16,
        ),

        borderSide:
            const BorderSide(
          color:
              Color(0xff4F46E5),
          width: 1.5,
        ),
      ),

      errorBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
          16,
        ),

        borderSide:
            const BorderSide(
          color: Colors.red,
        ),
      ),

      focusedErrorBorder:
          OutlineInputBorder(
        borderRadius:
            BorderRadius.circular(
          16,
        ),

        borderSide:
            const BorderSide(
          color: Colors.red,
          width: 1.5,
        ),
      ),
    );
  }

  // ============================================================
  // INITIAL
  // ============================================================

  String _getInitial(
    String name,
    String email,
  ) {
    if (name.isNotEmpty) {
      return name[0].toUpperCase();
    }

    if (email.isNotEmpty) {
      return email[0].toUpperCase();
    }

    return 'U';
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();

    super.dispose();
  }
}