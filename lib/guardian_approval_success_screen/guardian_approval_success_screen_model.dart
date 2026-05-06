import '/components/button_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'guardian_approval_success_screen_widget.dart'
    show GuardianApprovalSuccessScreenWidget;
import 'package:flutter/material.dart';

class GuardianApprovalSuccessScreenModel
    extends FlutterFlowModel<GuardianApprovalSuccessScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Button.
  late ButtonModel buttonModel1;
  // Model for Button.
  late ButtonModel buttonModel2;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => ButtonModel());
    buttonModel2 = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    buttonModel1.dispose();
    buttonModel2.dispose();
  }
}
