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
Future<dynamic> callWardSendMoney(
  String wardId,
  int amountPaise,
  String recipientName,
  String? recipientAccount,
  String? category,
  String? note,
) async {
  try {
    final response = await SupaFlow.client.rpc(
      'fn_ward_send_money',
      params: {
        'p_ward_id': wardId,
        'p_amount_paise': amountPaise,
        'p_recipient_name': recipientName,
        'p_recipient_account': recipientAccount ?? '',
        'p_category': category ?? 'other',
        'p_note': note ?? '',
      },
    );
    return response;
  } catch (e) {
    return {
      'success': false,
      'error': 'Connection error. Please try again.',
    };
  }
}
