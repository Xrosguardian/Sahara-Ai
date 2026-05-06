import '/components/switch_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'category_toggle_widget.dart' show CategoryToggleWidget;
import 'package:flutter/material.dart';

class CategoryToggleModel extends FlutterFlowModel<CategoryToggleWidget> {
  ///  State fields for stateful widgets in this component.

  // Model for SwitchComponent.
  late SwitchComponentModel switchComponentModel;

  @override
  void initState(BuildContext context) {
    switchComponentModel = createModel(context, () => SwitchComponentModel());
  }

  @override
  void dispose() {
    switchComponentModel.dispose();
  }
}
