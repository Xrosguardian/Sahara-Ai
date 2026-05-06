// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_liveness_detection/flutter_liveness_detection.dart';
import 'package:cross_file/cross_file.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

Future<String?> verifyLiveness(BuildContext context) async {
  try {
    final FlutterLivenessDetection livenessDetection =
        FlutterLivenessDetection();
    final List<Expression> expressions = [
      Expression.smile,
      Expression.eyeblink
    ];

    // Open scanner
    final XFile? result = await livenessDetection.start(
      context: context,
      expressions: expressions,
    );

    if (!context.mounted) return null;

    if (result != null && result.path.isNotEmpty) {
      final File capturedFile = File(result.path);

      if (await capturedFile.exists()) {
        // --- UPLOAD DIRECTLY TO SUPABASE ---
        final supabase = Supabase.instance.client;
        final userId = supabase.auth.currentUser?.id;

        if (userId != null) {
          final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
          final storagePath = '$userId/selfie/$fileName';

          final bytes = await capturedFile.readAsBytes();

          // Upload to kyc_documents bucket
          await supabase.storage
              .from('kyc_documents')
              .uploadBinary(storagePath, bytes);

          // Get the URL and return it!
          final publicUrl =
              supabase.storage.from('kyc_documents').getPublicUrl(storagePath);
          debugPrint("Selfie uploaded: $publicUrl");
          return publicUrl;
        }
      }
    }
    return null;
  } catch (e) {
    debugPrint("Liveness error: $e");
    return null;
  }
}
