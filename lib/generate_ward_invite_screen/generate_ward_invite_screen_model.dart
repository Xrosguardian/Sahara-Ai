import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'generate_ward_invite_screen_widget.dart'
    show GenerateWardInviteScreenWidget;
import 'package:flutter/material.dart';

class GenerateWardInviteScreenModel
    extends FlutterFlowModel<GenerateWardInviteScreenWidget> {
  ///  Local state fields for this page.

  String? inviteCode;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Insert Row] action in GenerateWardInviteScreen widget.
  WardInviteCodesRow? code;
  Stream<List<GuardianWardLinksRow>>? columnSupabaseStream;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
