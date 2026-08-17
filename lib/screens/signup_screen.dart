import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../services/auth_service.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_password_field.dart';
import '../widgets/custom_text_field.dart';

import 'login_screen.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final GlobalKey<FormState> _formKey =
      GlobalKey<FormState>();

  final TextEditingController nameController =
      TextEditingController();

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController mobileController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  final TextEditingController confirmPasswordController =
      TextEditingController();

  final AuthService _authService = AuthService();

  bool loading = false;
  bool agreeTerms = false;

  // =========================================================
  // NAME VALIDATION
  // =========================================================

  String? validateName(String? value) {
    final name = value?.trim() ?? '';

    if (name.isEmpty) {
      return 'Full name is required';
    }

    if (name.length < 2) {
      return 'Name must be at least 2 characters';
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

  // =========================================================
  // GMAIL VALIDATION
  // =========================================================

  String? validateEmail(String? value) {
    final email = value?.trim().toLowerCase() ?? '';

    if (email.isEmpty) {
      return 'Gmail address is required';
    }

    if (!email.endsWith('@gmail.com')) {
      return 'Only Gmail addresses are allowed';
    }

    final regex = RegExp(
      r'^[a-z0-9][a-z0-9._%+-]*@gmail\.com$',
    );

    if (!regex.hasMatch(email)) {
      return 'Please enter a valid Gmail address';
    }

    final username = email.split('@').first;

    if (username.length < 6) {
      return 'Please enter a valid Gmail address';
    }

    if (username.length > 30) {
      return 'Please enter a valid Gmail address';
    }

    return null;
  }

  // =========================================================
  // MOBILE VALIDATION
  // =========================================================

  String? validateMobile(String? value) {
    final mobile = value?.trim() ?? '';

    if (mobile.isEmpty) {
      return 'Mobile number is required';
    }

    if (!RegExp(r'^[6-9][0-9]{9}$').hasMatch(mobile)) {
      return 'Enter a valid 10 digit mobile number';
    }

    return null;
  }

  // =========================================================
  // PASSWORD VALIDATION
  // =========================================================

  String? validatePassword(String? value) {
    final password = value ?? '';

    if (password.isEmpty) {
      return 'Password is required';
    }

    if (password.length < 8) {
      return 'Password must be at least 8 characters';
    }

    if (password.length > 64) {
      return 'Password must not exceed 64 characters';
    }

    if (!RegExp(r'[A-Z]').hasMatch(password)) {
      return 'Add at least one uppercase letter';
    }

    if (!RegExp(r'[a-z]').hasMatch(password)) {
      return 'Add at least one lowercase letter';
    }

    if (!RegExp(r'[0-9]').hasMatch(password)) {
      return 'Add at least one number';
    }

    if (!RegExp(
      r'[!@#$%^&*(),.?":{}|<>_\-]',
    ).hasMatch(password)) {
      return 'Add at least one special character';
    }

    return null;
  }

  // =========================================================
  // CONFIRM PASSWORD VALIDATION
  // =========================================================

  String? validateConfirmPassword(String? value) {
    final confirmPassword = value ?? '';

    if (confirmPassword.isEmpty) {
      return 'Please confirm your password';
    }

    if (confirmPassword != passwordController.text) {
      return 'Passwords do not match';
    }

    return null;
  }

  // =========================================================
  // SIGNUP
  // =========================================================

  Future<void> signup() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (!agreeTerms) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please accept Terms & Conditions and Privacy Policy.',
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );

      return;
    }

    setState(() {
      loading = true;
    });

    try {
      await _authService.createAccount(
        email: emailController.text.trim().toLowerCase(),
        password: passwordController.text,
      );

      if (!mounted) return;

      // Firebase verification email sent.
      await showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) {
          return AlertDialog(
            title: const Text(
              'Verify Your Gmail',
            ),
            content: Text(
              'A verification link has been sent to:\n\n'
              '${emailController.text.trim()}\n\n'
              'Please open your Gmail and verify your email address before logging in.',
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: const Text('OK'),
              ),
            ],
          );
        },
      );

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        ),
        (route) => false,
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
          loading = false;
        });
      }
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,

      body: Container(
        width: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xff4F46E5),
              Color(0xff6D28D9),
              Color(0xff9333EA),
            ],
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),

            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 25,
            ),

            child: Column(
              children: [
                const SizedBox(height: 15),

                // =====================================================
                // HEADER
                // =====================================================

                const Text(
                  'Create Account',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Create your account to get started',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 30),

                // =====================================================
                // FORM CARD
                // =====================================================

                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(22),

                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.10),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),

                  child: Form(
                    key: _formKey,

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [
                        // =================================================
                        // FULL NAME
                        // =================================================

                        const Text(
                          'Full Name',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 8),

                        CustomTextField(
                          controller: nameController,
                          hint: 'Enter Full Name',
                          icon: Icons.person_outline,
                          keyboardType: TextInputType.name,
                          textCapitalization:
                              TextCapitalization.words,
                          validator: validateName,
                        ),

                        const SizedBox(height: 18),

                        // =================================================
                        // GMAIL
                        // =================================================

                        const Text(
                          'Gmail Address',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 8),

                        CustomTextField(
                          controller: emailController,
                          hint: 'Enter Gmail Address',
                          icon: Icons.email_outlined,
                          keyboardType:
                              TextInputType.emailAddress,
                          validator: validateEmail,
                        ),

                        const SizedBox(height: 18),

                        // =================================================
                        // MOBILE
                        // =================================================

                        const Text(
                          'Mobile Number',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 8),

                        CustomTextField(
                          controller: mobileController,
                          hint: 'Enter 10 Digit Mobile Number',
                          icon: Icons.phone_outlined,
                          keyboardType:
                              TextInputType.phone,
                          validator: validateMobile,
                        ),

                        const SizedBox(height: 18),

                        // =================================================
                        // PASSWORD
                        // =================================================

                        const Text(
                          'Password',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 8),

                        CustomPasswordField(
                          controller: passwordController,
                          hint: 'Enter Password',
                          validator: validatePassword,
                        ),

                        const SizedBox(height: 18),

                        // =================================================
                        // CONFIRM PASSWORD
                        // =================================================

                        const Text(
                          'Confirm Password',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        const SizedBox(height: 8),

                        CustomPasswordField(
                          controller:
                              confirmPasswordController,
                          hint: 'Confirm Password',
                          validator:
                              validateConfirmPassword,
                        ),

                        const SizedBox(height: 15),

                        // =================================================
                        // TERMS
                        // =================================================

                        Row(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,

                          children: [
                            Checkbox(
                              value: agreeTerms,
                              activeColor:
                                  AppColors.primary,

                              materialTapTargetSize:
                                  MaterialTapTargetSize
                                      .shrinkWrap,

                              onChanged: loading
                                  ? null
                                  : (value) {
                                      setState(() {
                                        agreeTerms =
                                            value ?? false;
                                      });
                                    },
                            ),

                            const Expanded(
                              child: Padding(
                                padding: EdgeInsets.only(
                                  left: 5,
                                  top: 10,
                                ),
                                child: Text(
                                  'I agree to the Terms & Conditions and Privacy Policy.',
                                  style: TextStyle(
                                    fontSize: 13,
                                    height: 1.4,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 15),

                        // =================================================
                        // CREATE ACCOUNT
                        // =================================================

                        CustomButton(
                          title: 'CREATE ACCOUNT',
                          loading: loading,
                          onTap: signup,
                        ),

                        const SizedBox(height: 20),

                        // =================================================
                        // LOGIN
                        // =================================================

                        Center(
                          child: Wrap(
                            alignment:
                                WrapAlignment.center,

                            children: [
                              const Text(
                                'Already have an account? ',
                                style: TextStyle(
                                  color: Colors.grey,
                                  fontSize: 14,
                                ),
                              ),

                              GestureDetector(
                                onTap: loading
                                    ? null
                                    : () {
                                        Navigator
                                            .pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                const LoginScreen(),
                                          ),
                                        );
                                      },

                                child: const Text(
                                  'Login',
                                  style: TextStyle(
                                    color:
                                        AppColors.primary,
                                    fontSize: 15,
                                    fontWeight:
                                        FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  '© 2026 Professional Auth UI',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),

                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ),
    );
  }
}