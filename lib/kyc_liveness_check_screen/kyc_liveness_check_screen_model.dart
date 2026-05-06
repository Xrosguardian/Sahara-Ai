import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'kyc_liveness_check_screen_widget.dart'
    show KycLivenessCheckScreenWidget;
import 'package:flutter/material.dart';

class KycLivenessCheckScreenModel
    extends FlutterFlowModel<KycLivenessCheckScreenWidget> {
  ///  Local state fields for this page.

  String? selfieFilePath;

  String? selfieUrl;

  String? selfiePreview;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - verifyLiveness] action in Button widget.
  String? getSelfieUrl;
  // Stores action output result for [Custom Action - getSignedUrl] action in Button widget.
  String? getSelfieUrlPreview;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
