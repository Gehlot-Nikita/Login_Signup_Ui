import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../services/auth_service.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_password_field.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_text_field.dart';

import 'forgot_password_screen.dart';
import 'home_screen.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey =
      GlobalKey<FormState>();

  final AuthService _authService = AuthService();

  final TextEditingController emailController =
      TextEditingController();

  final TextEditingController passwordController =
      TextEditingController();

  bool rememberMe = false;
  bool isLoading = false;

  // =========================================================
  // GMAIL VALIDATION
  // =========================================================

  String? validateEmail(String? value) {
    final email = value?.trim().toLowerCase() ?? '';

    if (email.isEmpty) {
      return 'Gmail address is required';
    }

    // Only Gmail allowed
    if (!email.endsWith('@gmail.com')) {
      return 'Only Gmail addresses are allowed';
    }

    // Gmail format
    final gmailRegex = RegExp(
      r'^[a-z0-9][a-z0-9._%+-]*@gmail\.com$',
    );

    if (!gmailRegex.hasMatch(email)) {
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

    return null;
  }

  // =========================================================
  // LOGIN
  // =========================================================

  Future<void> login() async {
    FocusScope.of(context).unfocus();

    // Validate form
    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      await _authService.login(
        email: emailController.text.trim().toLowerCase(),
        password: passwordController.text,
      );

      if (!mounted) return;

      // Login successful
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => const HomeScreen(),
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
          isLoading = false;
        });
      }
    }
  }

  // =========================================================
  // FORGOT PASSWORD
  // =========================================================

  void openForgotPassword() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const ForgotPasswordScreen(),
      ),
    );
  }

  // =========================================================
  // SIGNUP
  // =========================================================

  void openSignup() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const SignupScreen(),
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // =========================================================
  // UI
  // =========================================================

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      resizeToAvoidBottomInset: true,

      body: Container(
        width: double.infinity,
        height: double.infinity,

        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xff4F46E5),
              Color(0xff6D28D9),
              Color(0xff7C3AED),
            ],
          ),
        ),

        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),

            padding: const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 20,
            ),

            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: size.height - 40,
              ),

              child: Column(
                children: [
                  const SizedBox(height: 15),

                  // =====================================================
                  // LOGO
                  // =====================================================

                  Container(
                    height: 95,
                    width: 95,

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(28),

                      boxShadow: [
                        BoxShadow(
                          color:
                              Colors.black.withOpacity(.15),
                          blurRadius: 25,
                          offset:
                              const Offset(0, 8),
                        ),
                      ],
                    ),

                    child: const Icon(
                      Icons.lock_outline,
                      size: 48,
                      color: AppColors.primary,
                    ),
                  ),

                  const SizedBox(height: 28),

                  // =====================================================
                  // TITLE
                  // =====================================================

                  const CustomText(
                    text: 'Welcome Back',
                    size: 32,
                    weight: FontWeight.bold,
                    color: Colors.white,
                  ),

                  const SizedBox(height: 8),

                  const CustomText(
                    text: 'Sign in to continue',
                    size: 17,
                    color: Colors.white70,
                  ),

                  const SizedBox(height: 32),

                  // =====================================================
                  // LOGIN CARD
                  // =====================================================

                  Container(
                    width: double.infinity,

                    padding:
                        const EdgeInsets.all(24),

                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius:
                          BorderRadius.circular(28),

                      boxShadow: [
                        BoxShadow(
                          color:
                              Colors.black.withOpacity(.08),
                          blurRadius: 20,
                          offset:
                              const Offset(0, 10),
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
                          // EMAIL
                          // =================================================

                          const CustomText(
                            text: 'Email',
                            size: 15,
                            weight: FontWeight.w600,
                          ),

                          const SizedBox(height: 8),

                          CustomTextField(
                            controller:
                                emailController,
                            hint: 'Enter Gmail Address',
                            icon:
                                Icons.email_outlined,
                            keyboardType:
                                TextInputType.emailAddress,
                            validator:
                                validateEmail,
                          ),

                          const SizedBox(height: 20),

                          // =================================================
                          // PASSWORD
                          // =================================================

                          const CustomText(
                            text: 'Password',
                            size: 15,
                            weight: FontWeight.w600,
                          ),

                          const SizedBox(height: 8),

                          CustomPasswordField(
                            controller:
                                passwordController,
                            hint: 'Enter Password',
                            validator:
                                validatePassword,
                          ),

                          const SizedBox(height: 15),

                          // =================================================
                          // REMEMBER ME + FORGOT
                          // =================================================

                          Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: [
                                    Checkbox(
                                      value:
                                          rememberMe,

                                      activeColor:
                                          AppColors
                                              .primary,

                                      materialTapTargetSize:
                                          MaterialTapTargetSize
                                              .shrinkWrap,

                                      visualDensity:
                                          VisualDensity
                                              .compact,

                                      onChanged:
                                          isLoading
                                              ? null
                                              : (value) {
                                                  setState(
                                                    () {
                                                      rememberMe =
                                                          value ??
                                                              false;
                                                    },
                                                  );
                                                },
                                    ),

                                    const Flexible(
                                      child: Text(
                                        'Remember Me',
                                        overflow:
                                            TextOverflow
                                                .ellipsis,

                                        style:
                                            TextStyle(
                                          fontSize: 14,
                                          fontWeight:
                                              FontWeight
                                                  .w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              TextButton(
                                onPressed:
                                    isLoading
                                        ? null
                                        : openForgotPassword,

                                child:
                                    const Text(
                                  'Forgot?',
                                  style:
                                      TextStyle(
                                    fontWeight:
                                        FontWeight
                                            .w600,
                                  ),
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 15),

                          // =================================================
                          // LOGIN BUTTON
                          // =================================================

                          CustomButton(
                            title: 'LOGIN',
                            loading: isLoading,
                            onTap: login,
                          ),

                          const SizedBox(height: 25),

                          // =================================================
                          // OR
                          // =================================================

                          Row(
                            children: const [
                              Expanded(
                                child: Divider(
                                  thickness: 1,
                                ),
                              ),

                              Padding(
                                padding:
                                    EdgeInsets
                                        .symmetric(
                                  horizontal: 12,
                                ),

                                child: Text(
                                  'OR',
                                  style:
                                      TextStyle(
                                    color:
                                        Colors.grey,
                                    fontWeight:
                                        FontWeight
                                            .w600,
                                  ),
                                ),
                              ),

                              Expanded(
                                child: Divider(
                                  thickness: 1,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 25),

                          // =================================================
                          // GOOGLE BUTTON
                          // =================================================

                          SizedBox(
                            width: double.infinity,
                            height: 55,

                            child:
                                OutlinedButton.icon(
                              onPressed:
                                  isLoading
                                      ? null
                                      : () {
                                          ScaffoldMessenger
                                              .of(
                                                  context)
                                              .showSnackBar(
                                            const SnackBar(
                                              content:
                                                  Text(
                                                'Google Login will be connected next.',
                                              ),
                                              behavior:
                                                  SnackBarBehavior
                                                      .floating,
                                            ),
                                          );
                                        },

                              icon: const Icon(
                                Icons.g_mobiledata,
                                size: 28,
                                color: Colors.red,
                              ),

                              label: const Text(
                                'Continue with Google',
                                style:
                                    TextStyle(
                                  fontSize: 16,
                                  fontWeight:
                                      FontWeight
                                          .w600,
                                ),
                              ),

                              style:
                                  OutlinedButton
                                      .styleFrom(
                                shape:
                                    RoundedRectangleBorder(
                                  borderRadius:
                                      BorderRadius
                                          .circular(
                                    16,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 18),

                          // =================================================
                          // SIGNUP
                          // =================================================

                          Center(
                            child: Wrap(
                              alignment:
                                  WrapAlignment
                                      .center,

                              spacing: 4,
                              runSpacing: 2,

                              children: [
                                const Text(
                                  "Don't have an account?",
                                  style:
                                      TextStyle(
                                    color:
                                        Colors.grey,
                                    fontSize: 15,
                                  ),
                                ),

                                GestureDetector(
                                  onTap: isLoading
                                      ? null
                                      : openSignup,

                                  child:
                                      const Padding(
                                    padding:
                                        EdgeInsets
                                            .symmetric(
                                      horizontal: 4,
                                      vertical: 6,
                                    ),

                                    child: Text(
                                      'Sign Up',
                                      style:
                                          TextStyle(
                                        color: AppColors
                                            .primary,
                                        fontWeight:
                                            FontWeight
                                                .bold,
                                        fontSize: 16,
                                      ),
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

                  const SizedBox(height: 15),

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
      ),
    );
  }
}