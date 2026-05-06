import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'request_money_screen_widget.dart' show RequestMoneyScreenWidget;
import 'package:flutter/material.dart';

class RequestMoneyScreenModel
    extends FlutterFlowModel<RequestMoneyScreenWidget> {
  ///  Local state fields for this page.

  String requestAmount = '\"\"';

  String selectedCategory = '\"\"';

  String reasonText = '\"\"';

  String isSubmitting = '\"\"';

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  FundRequestsRow? newRequest;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();
  }
}
