import '/components/button_widget.dart';
import '/components/ward_action_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'ward_detail_screen_widget.dart' show WardDetailScreenWidget;
import 'package:flutter/material.dart';

class WardDetailScreenModel extends FlutterFlowModel<WardDetailScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for WardAction.
  late WardActionModel wardActionModel1;
  // Model for WardAction.
  late WardActionModel wardActionModel2;
  // Model for WardAction.
  late WardActionModel wardActionModel3;
  // Model for Button.
  late ButtonModel buttonModel;

  @override
  void initState(BuildContext context) {
    wardActionModel1 = createModel(context, () => WardActionModel());
    wardActionModel2 = createModel(context, () => WardActionModel());
    wardActionModel3 = createModel(context, () => WardActionModel());
    buttonModel = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    wardActionModel1.dispose();
    wardActionModel2.dispose();
    wardActionModel3.dispose();
    buttonModel.dispose();
  }
}
