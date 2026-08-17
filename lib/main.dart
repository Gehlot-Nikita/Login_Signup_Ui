import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options:
        DefaultFirebaseOptions.currentPlatform,
  );

  runApp(
    const MyApp(),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'Professional Auth UI',

      theme: ThemeData(
        useMaterial3: true,

        colorScheme:
            ColorScheme.fromSeed(
          seedColor:
              const Color(0xff4F46E5),
        ),

        scaffoldBackgroundColor:
            const Color(0xffF6F7FB),

        appBarTheme:
            const AppBarTheme(
          centerTitle: true,
          elevation: 0,
          backgroundColor:
              Color(0xffF6F7FB),
          foregroundColor:
              Color(0xff171725),
        ),
      ),

      home: const AuthGate(),
    );
  }
}

// ============================================================
// AUTH GATE
// ============================================================

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream:
          FirebaseAuth.instance
              .authStateChanges(),

      builder: (
        context,
        snapshot,
      ) {
        if (snapshot.connectionState ==
            ConnectionState.waiting) {
          return const _LoadingScreen();
        }

        final user =
            snapshot.data;

        if (user == null) {
          return const LoginScreen();
        }

        // Don't allow an unverified
        // Firebase account into Home.
        if (!user.emailVerified) {
          return const LoginScreen();
        }

        return const HomeScreen();
      },
    );
  }
}

// ============================================================
// LOADING SCREEN
// ============================================================

class _LoadingScreen
    extends StatelessWidget {
  const _LoadingScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor:
          Color(0xffF6F7FB),

      body: Center(
        child: Column(
          mainAxisSize:
              MainAxisSize.min,

          children: [
            SizedBox(
              height: 45,
              width: 45,

              child:
                  CircularProgressIndicator(
                strokeWidth: 3,
                color:
                    Color(0xff4F46E5),
              ),
            ),

            SizedBox(height: 18),

            Text(
              'Loading...',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey,
                fontWeight:
                    FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}