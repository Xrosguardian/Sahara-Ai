import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'send_money_screen_widget.dart' show SendMoneyScreenWidget;
import 'package:flutter/material.dart';

class SendMoneyScreenModel extends FlutterFlowModel<SendMoneyScreenWidget> {
  ///  Local state fields for this page.

  int enteredAmount = 0;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
