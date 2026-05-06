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

Future<String?> getSignedUrl(String publicUrl) async {
  try {
    // Extract file path from the full public URL
    // URL: https://xxx.supabase.co/storage/v1/object/public/kyc_documents/userId/cnic_front/file.jpg
    final parts = publicUrl.split('/kyc_documents/');
    if (parts.length < 2) return null;
    final filePath = parts.last;

    final supabase = Supabase.instance.client;
    final signedUrl = await supabase.storage
        .from('kyc_documents')
        .createSignedUrl(filePath, 300); // 5-minute expiry

    return signedUrl;
  } catch (e) {
    return null;
  }
}
