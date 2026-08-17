class Validators {
  // =========================
  // REQUIRED FIELD
  // =========================

  static String? required(
    String? value, {
    String fieldName = "This field",
  }) {
    if (value == null || value.trim().isEmpty) {
      return "$fieldName is required";
    }

    return null;
  }

  // =========================
  // FULL NAME
  // =========================

  static String? name(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Full name is required";
    }

    final name = value.trim();

    if (name.length < 2) {
      return "Name must be at least 2 characters";
    }

    if (name.length > 50) {
      return "Name must not exceed 50 characters";
    }

    final nameRegex = RegExp(
      r"^[a-zA-Z]+(?:[ .'-][a-zA-Z]+)*$",
    );

    if (!nameRegex.hasMatch(name)) {
      return "Please enter a valid name";
    }

    return null;
  }

  // =========================
  // EMAIL
  // =========================

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Email is required";
    }

    final email = value.trim();

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(email)) {
      return "Please enter a valid email address";
    }

    return null;
  }

  // =========================
  // PASSWORD
  // =========================

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return "Password is required";
    }

    if (value.length < 8) {
      return "Password must be at least 8 characters";
    }

    if (value.length > 64) {
      return "Password must not exceed 64 characters";
    }

    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return "Add at least one uppercase letter";
    }

    if (!RegExp(r'[a-z]').hasMatch(value)) {
      return "Add at least one lowercase letter";
    }

    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return "Add at least one number";
    }

    if (!RegExp(r'[!@#$%^&*(),.?":{}|<>_\-]').hasMatch(value)) {
      return "Add at least one special character";
    }

    return null;
  }

  // =========================
  // CONFIRM PASSWORD
  // =========================

  static String? confirmPassword(
    String? value,
    String originalPassword,
  ) {
    if (value == null || value.isEmpty) {
      return "Please confirm your password";
    }

    if (value != originalPassword) {
      return "Passwords do not match";
    }

    return null;
  }

  // =========================
  // MOBILE NUMBER
  // =========================

  static String? mobile(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Mobile number is required";
    }

    final mobile = value.trim();

    final mobileRegex = RegExp(
      r'^[6-9][0-9]{9}$',
    );

    if (!mobileRegex.hasMatch(mobile)) {
      return "Enter a valid 10 digit mobile number";
    }

    return null;
  }

  // =========================
  // OTP
  // =========================

  static String? otp(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "OTP is required";
    }

    if (!RegExp(r'^[0-9]{6}$').hasMatch(value.trim())) {
      return "Enter a valid 6 digit OTP";
    }

    return null;
  }
}