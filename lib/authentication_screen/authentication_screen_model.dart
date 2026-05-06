import '/components/auth_header_widget.dart';
import '/components/text_field_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'authentication_screen_widget.dart' show AuthenticationScreenWidget;
import 'package:flutter/material.dart';

class AuthenticationScreenModel
    extends FlutterFlowModel<AuthenticationScreenWidget> {
  ///  Local state fields for this page.

  String phoneNumber = ' ';

  ///  State fields for stateful widgets in this page.

  // Model for AuthHeader.
  late AuthHeaderModel authHeaderModel;
  // Model for TextField.
  late TextFieldModel textFieldModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {
    authHeaderModel = createModel(context, () => AuthHeaderModel());
    textFieldModel = createModel(context, () => TextFieldModel());
  }

  @override
  void dispose() {
    authHeaderModel.dispose();
    textFieldModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
