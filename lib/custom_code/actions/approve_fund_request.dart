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

Future<dynamic> approveFundRequest(String requestId) async {
  try {
    final response =
        await Supabase.instance.client.rpc('approve_fund_request', params: {
      'p_request_id': requestId,
    });
    print('approve_fund_request result: $response');
    return response;
  } catch (e) {
    print('approve_fund_request error: $e');
    return {'success': false, 'error': e.toString()};
  }
}
