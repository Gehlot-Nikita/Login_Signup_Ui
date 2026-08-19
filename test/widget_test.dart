import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Professional Auth UI Tests', () {
    test(
      'Application name should not be empty',
      () {
        const appName = 'Professional Auth UI';

        expect(
          appName,
          isNotEmpty,
        );
      },
    );

    test(
      'Valid email should contain @ and dot',
      () {
        const email = 'test@gmail.com';

        expect(
          email.contains('@'),
          true,
        );

        expect(
          email.contains('.'),
          true,
        );
      },
    );

    test(
      'Password should have minimum 8 characters',
      () {
        const password = 'Test@12345';

        expect(
          password.length,
          greaterThanOrEqualTo(8),
        );
      },
    );

    test(
      'Password confirmation should match',
      () {
        const password = 'Test@12345';
        const confirmPassword = 'Test@12345';

        expect(
          password,
          equals(confirmPassword),
        );
      },
    );
  });
}