import '/components/filter_chip_widget.dart';
import '/components/text_field_widget.dart';
import '/components/transaction_item_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'transaction_history_screen_widget.dart'
    show TransactionHistoryScreenWidget;
import 'package:flutter/material.dart';

class TransactionHistoryScreenModel
    extends FlutterFlowModel<TransactionHistoryScreenWidget> {
  ///  Local state fields for this page.

  String userId = '\"\"';

  ///  State fields for stateful widgets in this page.

  // Model for TextField.
  late TextFieldModel textFieldModel;
  // Model for FilterChip.
  late FilterChipModel filterChipModel1;
  // Model for FilterChip.
  late FilterChipModel filterChipModel2;
  // Model for FilterChip.
  late FilterChipModel filterChipModel3;
  // Model for FilterChip.
  late FilterChipModel filterChipModel4;
  // Model for FilterChip.
  late FilterChipModel filterChipModel5;
  // Model for TransactionItem.
  late TransactionItemModel transactionItemModel1;
  // Model for TransactionItem.
  late TransactionItemModel transactionItemModel2;
  // Model for TransactionItem.
  late TransactionItemModel transactionItemModel3;
  // Model for TransactionItem.
  late TransactionItemModel transactionItemModel4;
  // Model for TransactionItem.
  late TransactionItemModel transactionItemModel5;
  // Model for TransactionItem.
  late TransactionItemModel transactionItemModel6;
  // Model for TransactionItem.
  late TransactionItemModel transactionItemModel7;
  // Model for TransactionItem.
  late TransactionItemModel transactionItemModel8;

  @override
  void initState(BuildContext context) {
    textFieldModel = createModel(context, () => TextFieldModel());
    filterChipModel1 = createModel(context, () => FilterChipModel());
    filterChipModel2 = createModel(context, () => FilterChipModel());
    filterChipModel3 = createModel(context, () => FilterChipModel());
    filterChipModel4 = createModel(context, () => FilterChipModel());
    filterChipModel5 = createModel(context, () => FilterChipModel());
    transactionItemModel1 = createModel(context, () => TransactionItemModel());
    transactionItemModel2 = createModel(context, () => TransactionItemModel());
    transactionItemModel3 = createModel(context, () => TransactionItemModel());
    transactionItemModel4 = createModel(context, () => TransactionItemModel());
    transactionItemModel5 = createModel(context, () => TransactionItemModel());
    transactionItemModel6 = createModel(context, () => TransactionItemModel());
    transactionItemModel7 = createModel(context, () => TransactionItemModel());
    transactionItemModel8 = createModel(context, () => TransactionItemModel());
  }

  @override
  void dispose() {
    textFieldModel.dispose();
    filterChipModel1.dispose();
    filterChipModel2.dispose();
    filterChipModel3.dispose();
    filterChipModel4.dispose();
    filterChipModel5.dispose();
    transactionItemModel1.dispose();
    transactionItemModel2.dispose();
    transactionItemModel3.dispose();
    transactionItemModel4.dispose();
    transactionItemModel5.dispose();
    transactionItemModel6.dispose();
    transactionItemModel7.dispose();
    transactionItemModel8.dispose();
  }
}
