import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'splash_screen_widget.dart' show SplashScreenWidget;
import 'package:flutter/material.dart';

class SplashScreenModel extends FlutterFlowModel<SplashScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in SplashScreen widget.
  List<ProfilesRow>? currentProfile;
  // Stores action output result for [Custom Action - biometricAuth] action in SplashScreen widget.
  String? bioResult;
  // Stores action output result for [Backend Call - Query Rows] action in SplashScreen widget.
  List<ProfilesRow>? userProfileData;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
