import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'verify_otp_screen_widget.dart' show VerifyOtpScreenWidget;
import 'package:flutter/material.dart';

class VerifyOtpScreenModel extends FlutterFlowModel<VerifyOtpScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for PinCode widget.
  TextEditingController? pinCodeController;
  FocusNode? pinCodeFocusNode;
  String? Function(BuildContext, String?)? pinCodeControllerValidator;
  // Stores action output result for [Custom Action - verifyEmailOtp] action in Button widget.
  String? verifyResult;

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
