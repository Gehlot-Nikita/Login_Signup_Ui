import 'package:local_auth/local_auth.dart';

class BiometricService {
  BiometricService._();

  static final LocalAuthentication _auth =
      LocalAuthentication();

  static Future<bool> isAvailable() async {
    try {
      final canCheck =
          await _auth.canCheckBiometrics;

      final supported =
          await _auth.isDeviceSupported();

      return canCheck && supported;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> authenticate() async {
    try {
      final available =
          await isAvailable();

      if (!available) {
        return false;
      }

      return await _auth.authenticate(
        localizedReason:
            'Please authenticate to continue',
      );
    } catch (_) {
      return false;
    }
  }

  static Future<List<BiometricType>>
      availableBiometrics() async {
    try {
      return await _auth
          .getAvailableBiometrics();
    } catch (_) {
      return [];
    }
  }
}