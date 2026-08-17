import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/validators.dart';
import '../services/auth_service.dart';

import '../widgets/custom_button.dart';
import '../widgets/custom_text.dart';
import '../widgets/custom_text_field.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState
    extends State<ForgotPasswordScreen> {
  final GlobalKey<FormState> _formKey =
      GlobalKey<FormState>();

  final TextEditingController emailController =
      TextEditingController();

  final AuthService _authService = AuthService();

  bool loading = false;

  @override
  void dispose() {
    emailController.dispose();
    super.dispose();
  }

  Future<void> sendLink() async {
    FocusScope.of(context).unfocus();

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      loading = true;
    });

    try {
      await _authService.resetPassword(
        email: emailController.text.trim(),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Password reset email sent. Please check your inbox.",
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );

      Navigator.pop(context);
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
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,

      appBar: AppBar(
        title: const Text(
          "Forgot Password",
        ),
        centerTitle: true,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),

          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 20,
          ),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,

              children: [
                const SizedBox(height: 25),

                // ICON
                Center(
                  child: Container(
                    height: 100,
                    width: 100,

                    decoration: BoxDecoration(
                      color: AppColors.primary
                          .withOpacity(0.10),

                      shape: BoxShape.circle,
                    ),

                    child: const Icon(
                      Icons.lock_reset_rounded,
                      color: AppColors.primary,
                      size: 55,
                    ),
                  ),
                ),

                const SizedBox(height: 25),

                // TITLE
                const Center(
                  child: CustomText(
                    text: "Forgot Password?",
                    size: 28,
                    weight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                // DESCRIPTION
                const Center(
                  child: CustomText(
                    text:
                        "Enter your registered email address\n"
                        "and we'll send you a password reset link.",
                    size: 15,
                    color: Colors.grey,
                    align: TextAlign.center,
                  ),
                ),

                const SizedBox(height: 35),

                // EMAIL LABEL
                const CustomText(
                  text: "Email",
                  size: 15,
                  weight: FontWeight.w600,
                ),

                const SizedBox(height: 8),

                // EMAIL FIELD
                CustomTextField(
                  controller: emailController,
                  hint: "Enter Email",
                  icon: Icons.email_outlined,
                  keyboardType:
                      TextInputType.emailAddress,
                  validator: Validators.email,
                ),

                const SizedBox(height: 30),

                // SEND BUTTON
                CustomButton(
                  title: "SEND RESET LINK",
                  loading: loading,
                  onTap: sendLink,
                ),

                const SizedBox(height: 20),

                // BACK TO LOGIN
                Center(
                  child: TextButton.icon(
                    onPressed: loading
                        ? null
                        : () {
                            Navigator.pop(context);
                          },

                    icon: const Icon(
                      Icons.arrow_back,
                      size: 18,
                    ),

                    label: const Text(
                      "Back to Login",
                    ),
                  ),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}