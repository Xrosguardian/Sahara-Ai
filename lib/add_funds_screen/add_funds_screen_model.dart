import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'add_funds_screen_widget.dart' show AddFundsScreenWidget;
import 'package:flutter/material.dart';

class AddFundsScreenModel extends FlutterFlowModel<AddFundsScreenWidget> {
  ///  Local state fields for this page.

  String enteredAmount = '\"\"';

  String selectedMethod = '\"bank_transfer\"';

  bool isProcessing = false;

  bool isTranferMode = false;

  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  TransactionsRow? newTx;
  // Stores action output result for [Backend Call - Query Rows] action in Button widget.
  List<WalletsRow>? wardWallet;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  TransactionsRow? newTx2;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
