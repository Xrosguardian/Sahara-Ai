import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'lat_lng.dart';
import 'place.dart';
import 'uploaded_file.dart';
import '/backend/supabase/supabase.dart';
import '/auth/supabase_auth/auth_util.dart';

String generateNumericOtp() {
  return (100000 + math.Random().nextInt(900000)).toString();
}

String? getInitials(String fullName) {
  List<String> names = fullName.trim().split(' ');
  if (names.isEmpty) return '';
  if (names.length == 1) return names[0][0].toUpperCase();
  return (names[0][0] + names.last[0]).toUpperCase();
}

double? calculateProgress(
  double? spent,
  int? limit,
) {
  if ((limit ?? 0) <= 0) return 0.0;
  return ((spent ?? 0).toDouble() / limit!.toDouble()).clamp(0.0, 1.0);
}

dynamic saveChatHistory(
  dynamic chatHistory,
  dynamic newChat,
) {
  // If chatHistory isn't a list, make it a list and then add newChat
  if (chatHistory is List) {
    chatHistory.add(newChat);
    return chatHistory;
  } else {
    return [newChat];
  }
}

dynamic convertToJSON(String prompt) {
  // take the prompt and return a JSON with form [{"role": "user", "content": prompt}]
  return json.decode('{"role": "user", "content": "$prompt"}');
}

dynamic formatAiMessage(String aiText) {
  return {
    "role": "assistant",
    "content": aiText,
  };
}

bool isValidPhone(String phone) {
  return phone.length >= 10;
}
