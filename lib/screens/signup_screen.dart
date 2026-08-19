import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_strings.dart';
import '../core/validators.dart';
import '../services/auth_service.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_password_field.dart';
import '../widgets/custom_text_field.dart';

import 'login_screen.dart';

class SignupScreen
    extends StatefulWidget {
  const SignupScreen({
    super.key,
  });

  @override
  State<SignupScreen> createState() =>
      _SignupScreenState();
}

class _SignupScreenState
    extends State<SignupScreen> {
  final _formKey =
      GlobalKey<FormState>();

  final nameController =
      TextEditingController();

  final emailController =
      TextEditingController();

  final mobileController =
      TextEditingController();

  final passwordController =
      TextEditingController();

  final confirmPasswordController =
      TextEditingController();

  final AuthService _authService =
      AuthService();

  bool loading = false;
  bool agreeTerms = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    mobileController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();

    super.dispose();
  }

  // ============================================================
  // SIGNUP
  // ============================================================

  Future<void> signup() async {
    FocusScope.of(context)
        .unfocus();

    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    if (!agreeTerms) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Please accept Terms & Conditions and Privacy Policy.',
          ),
        ),
      );

      return;
    }

    setState(() {
      loading = true;
    });

    try {
      await _authService
          .createAccount(
        email:
            emailController.text.trim(),
        password:
            passwordController.text,
        name:
            nameController.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            AppStrings.signupSuccess,
          ),
        ),
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const LoginScreen(),
        ),
        (route) => false,
      );
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content:
              Text(e.toString()),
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
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      resizeToAvoidBottomInset:
          true,

      body: Container(
        width: double.infinity,

        decoration:
            const BoxDecoration(
          gradient:
              LinearGradient(
            begin:
                Alignment.topLeft,
            end:
                Alignment.bottomRight,
            colors: [
              Color(0xff4F46E5),
              Color(0xff6D28D9),
              Color(0xff9333EA),
            ],
          ),
        ),

        child: SafeArea(
          child:
              SingleChildScrollView(
            physics:
                const BouncingScrollPhysics(),

            padding:
                const EdgeInsets.symmetric(
              horizontal: 24,
              vertical: 25,
            ),

            child: Column(
              children: [
                const SizedBox(
                  height: 20,
                ),

                const Text(
                  'Create Account',
                  style:
                      TextStyle(
                    color:
                        Colors.white,
                    fontSize: 30,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 8,
                ),

                const Text(
                  'Sign up to get started',
                  style:
                      TextStyle(
                    color:
                        Colors.white70,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(
                  height: 30,
                ),

                Container(
                  width:
                      double.infinity,

                  padding:
                      const EdgeInsets.all(
                    22,
                  ),

                  decoration:
                      BoxDecoration(
                    color:
                        Colors.white,

                    borderRadius:
                        BorderRadius.circular(
                      28,
                    ),

                    boxShadow: [
                      BoxShadow(
                        color: Colors.black
                            .withOpacity(
                          .10,
                        ),
                        blurRadius:
                            20,
                        offset:
                            const Offset(
                          0,
                          10,
                        ),
                      ),
                    ],
                  ),

                  child: Form(
                    key:
                        _formKey,

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Full Name',
                          style:
                              TextStyle(
                            fontWeight:
                                FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(
                          height: 8,
                        ),

                        CustomTextField(
                          controller:
                              nameController,
                          hint:
                              'Enter Full Name',
                          icon:
                              Icons
                                  .person_outline,
                          validator:
                              Validators.required,
                        ),

                        const SizedBox(
                          height: 18,
                        ),

                        const Text(
                          'Email',
                          style:
                              TextStyle(
                            fontWeight:
                                FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(
                          height: 8,
                        ),

                        CustomTextField(
                          controller:
                              emailController,
                          hint:
                              'Enter Email',
                          icon:
                              Icons
                                  .email_outlined,
                          keyboardType:
                              TextInputType
                                  .emailAddress,
                          validator:
                              Validators.email,
                        ),

                        const SizedBox(
                          height: 18,
                        ),

                        const Text(
                          'Mobile Number',
                          style:
                              TextStyle(
                            fontWeight:
                                FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(
                          height: 8,
                        ),

                        CustomTextField(
                          controller:
                              mobileController,
                          hint:
                              'Enter Mobile Number',
                          icon:
                              Icons
                                  .phone_outlined,
                          keyboardType:
                              TextInputType.phone,
                          validator:
                              (value) {
                            final mobile =
                                value?.trim() ??
                                    '';

                            if (mobile
                                .isEmpty) {
                              return 'Please enter mobile number.';
                            }

                            if (!RegExp(
                              r'^[0-9]{10}$',
                            ).hasMatch(
                              mobile,
                            )) {
                              return 'Enter a valid 10-digit mobile number.';
                            }

                            return null;
                          },
                        ),

                        const SizedBox(
                          height: 18,
                        ),

                        const Text(
                          'Password',
                          style:
                              TextStyle(
                            fontWeight:
                                FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(
                          height: 8,
                        ),

                        CustomPasswordField(
                          controller:
                              passwordController,
                          hint:
                              'Enter Password',
                          validator:
                              Validators.password,
                        ),

                        const SizedBox(
                          height: 18,
                        ),

                        const Text(
                          'Confirm Password',
                          style:
                              TextStyle(
                            fontWeight:
                                FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),

                        const SizedBox(
                          height: 8,
                        ),

                        CustomPasswordField(
                          controller:
                              confirmPasswordController,
                          hint:
                              'Confirm Password',
                          validator:
                              (value) {
                            return Validators
                                .confirmPassword(
                              value,
                              passwordController
                                  .text,
                            );
                          },
                        ),

                        const SizedBox(
                          height: 15,
                        ),

                        Row(
                          crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                          children: [
                            Checkbox(
                              value:
                                  agreeTerms,
                              activeColor:
                                  AppColors
                                      .primary,
                              onChanged:
                                  (value) {
                                setState(
                                  () {
                                    agreeTerms =
                                        value ??
                                            false;
                                  },
                                );
                              },
                            ),

                            const Expanded(
                              child:
                                  Padding(
                                padding:
                                    EdgeInsets
                                        .only(
                                  top: 12,
                                ),
                                child:
                                    Text(
                                  'I agree to the Terms & Conditions and Privacy Policy.',
                                  style:
                                      TextStyle(
                                    fontSize:
                                        13,
                                    height:
                                        1.4,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(
                          height: 15,
                        ),

                        CustomButton(
                          title:
                              'CREATE ACCOUNT',
                          loading:
                              loading,
                          onTap:
                              signup,
                        ),

                        const SizedBox(
                          height: 20,
                        ),

                        Center(
                          child:
                              TextButton(
                            onPressed:
                                () {
                              Navigator.pop(
                                context,
                              );
                            },
                            child:
                                const Text(
                              'Already have an account? Login',
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}