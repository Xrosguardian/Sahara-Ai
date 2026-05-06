// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
import 'package:local_auth/local_auth.dart';

Future<String> biometricAuth() async {
  final LocalAuthentication auth = LocalAuthentication();

  // Check if device supports biometrics or device credentials
  final bool canAuthenticate =
      await auth.canCheckBiometrics || await auth.isDeviceSupported();

  if (!canAuthenticate) {
    // SECURITY DECISION: Device has no biometric/PIN hardware.
    // Supabase auth is the primary gate; biometric is a local-only lock.
    return 'unsupported';
  }

  // Check if any biometrics are actually enrolled
  final List<BiometricType> available = await auth.getAvailableBiometrics();
  if (available.isEmpty) {
    return 'not_enrolled';
  }

  try {
    final bool didAuthenticate = await auth.authenticate(
      localizedReason: 'Verify your identity to access Sahara',
      biometricOnly: false,
      persistAcrossBackgrounding: true,
    );
    return didAuthenticate ? 'success' : 'cancelled';
  } on LocalAuthException catch (e) {
    if (e.code == LocalAuthExceptionCode.temporaryLockout) {
      return 'locked_out';
    } else if (e.code == LocalAuthExceptionCode.biometricLockout) {
      return 'permanently_locked';
    } else if (e.code == LocalAuthExceptionCode.noBiometricHardware) {
      return 'unsupported';
    }
    return 'error';
  } catch (e) {
    return 'error';
  }
}
