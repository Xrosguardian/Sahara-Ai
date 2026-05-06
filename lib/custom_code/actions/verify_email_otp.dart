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
import 'package:supabase_flutter/supabase_flutter.dart';

Future<String> verifyEmailOtp(String email, String otpCode) async {
  try {
    final response = await Supabase.instance.client.auth.verifyOTP(
      email: email,
      token: otpCode,
      type: OtpType.email,
    );

    if (response.session != null && response.user != null) {
      // Force FlutterFlow to recognize the authenticated user
      return 'success';
    } else {
      return 'Verification failed - no session created';
    }
  } catch (e) {
    return e.toString();
  }
}
