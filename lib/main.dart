import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';

import 'core/app_theme.dart';

import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'screens/splash_screen.dart';

import 'services/app_preferences.dart';
import 'services/notification_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options:
        DefaultFirebaseOptions
            .currentPlatform,
  );

  await NotificationService
      .initialize();

  final savedDarkMode =
      await AppPreferences
          .getDarkMode();

  runApp(
    MyApp(
      initialDarkMode:
          savedDarkMode,
    ),
  );
}

class MyApp extends StatefulWidget {
  final bool initialDarkMode;

  const MyApp({
    super.key,
    required this.initialDarkMode,
  });

  @override
  State<MyApp> createState() =>
      _MyAppState();
}

class _MyAppState
    extends State<MyApp> {
  late bool isDarkMode;

  @override
  void initState() {
    super.initState();

    isDarkMode =
        widget.initialDarkMode;
  }

  void changeTheme(
    bool value,
  ) {
    setState(() {
      isDarkMode = value;
    });
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return MaterialApp(
      debugShowCheckedModeBanner:
          false,

      title:
          'Professional Auth UI',

      theme:
          AppTheme.lightTheme,

      darkTheme:
          AppTheme.darkTheme,

      themeMode:
          isDarkMode
              ? ThemeMode.dark
              : ThemeMode.light,

      home:
          SplashScreen(
        onThemeChanged:
            changeTheme,
      ),
    );
  }
}

// ============================================================
// AUTH GATE
// ============================================================

class AuthGate
    extends StatelessWidget {
  final ValueChanged<bool>?
      onThemeChanged;

  const AuthGate({
    super.key,
    this.onThemeChanged,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return StreamBuilder<User?>(
      stream:
          FirebaseAuth.instance
              .authStateChanges(),

      builder: (
        context,
        snapshot,
      ) {
        if (snapshot
                .connectionState ==
            ConnectionState.waiting) {
          return const _LoadingScreen();
        }

        final user =
            snapshot.data;

        if (user == null) {
          return const LoginScreen();
        }

        if (!user.emailVerified) {
          return const LoginScreen();
        }

        return HomeScreen(
          onThemeChanged:
              onThemeChanged,
        );
      },
    );
  }
}

// ============================================================
// LOADING
// ============================================================

class _LoadingScreen
    extends StatelessWidget {
  const _LoadingScreen();

  @override
  Widget build(
    BuildContext context,
  ) {
    return const Scaffold(
      body: Center(
        child:
            CircularProgressIndicator(
          color:
              Color(0xff4F46E5),
        ),
      ),
    );
  }
}