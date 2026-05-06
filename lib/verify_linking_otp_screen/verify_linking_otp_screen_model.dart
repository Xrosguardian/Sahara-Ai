import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'verify_linking_otp_screen_widget.dart'
    show VerifyLinkingOtpScreenWidget;
import 'package:flutter/material.dart';

class VerifyLinkingOtpScreenModel
    extends FlutterFlowModel<VerifyLinkingOtpScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<WardInviteCodesRow>? inviteQuery;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<ProfilesRow>? profileQuery;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<GuardianWardLinksRow>? existingLink;

  @override
  void initState(BuildContext context) {
    pinCodeController = TextEditingController();
  }

  @override
  void dispose() {
    pinCodeFocusNode?.dispose();
    pinCodeController?.dispose();
  }
}
