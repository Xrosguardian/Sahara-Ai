import '/components/button_widget.dart';
import '/components/category_toggle_widget.dart';
import '/components/limit_slider_widget.dart';
import '/components/switch_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'spend_controls_screen_widget.dart' show SpendControlsScreenWidget;
import 'package:flutter/material.dart';

class SpendControlsScreenModel
    extends FlutterFlowModel<SpendControlsScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for Button.
  late ButtonModel buttonModel1;
  // Model for LimitSlider.
  late LimitSliderModel limitSliderModel1;
  // Model for LimitSlider.
  late LimitSliderModel limitSliderModel2;
  // Model for CategoryToggle.
  late CategoryToggleModel categoryToggleModel1;
  // Model for CategoryToggle.
  late CategoryToggleModel categoryToggleModel2;
  // Model for CategoryToggle.
  late CategoryToggleModel categoryToggleModel3;
  // Model for CategoryToggle.
  late CategoryToggleModel categoryToggleModel4;
  // Model for CategoryToggle.
  late CategoryToggleModel categoryToggleModel5;
  // Model for SwitchComponent.
  late SwitchComponentModel switchComponentModel;
  // Model for Button.
  late ButtonModel buttonModel2;
  // Model for Button.
  late ButtonModel buttonModel3;

  @override
  void initState(BuildContext context) {
    buttonModel1 = createModel(context, () => ButtonModel());
    limitSliderModel1 = createModel(context, () => LimitSliderModel());
    limitSliderModel2 = createModel(context, () => LimitSliderModel());
    categoryToggleModel1 = createModel(context, () => CategoryToggleModel());
    categoryToggleModel2 = createModel(context, () => CategoryToggleModel());
    categoryToggleModel3 = createModel(context, () => CategoryToggleModel());
    categoryToggleModel4 = createModel(context, () => CategoryToggleModel());
    categoryToggleModel5 = createModel(context, () => CategoryToggleModel());
    switchComponentModel = createModel(context, () => SwitchComponentModel());
    buttonModel2 = createModel(context, () => ButtonModel());
    buttonModel3 = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    buttonModel1.dispose();
    limitSliderModel1.dispose();
    limitSliderModel2.dispose();
    categoryToggleModel1.dispose();
    categoryToggleModel2.dispose();
    categoryToggleModel3.dispose();
    categoryToggleModel4.dispose();
    categoryToggleModel5.dispose();
    switchComponentModel.dispose();
    buttonModel2.dispose();
    buttonModel3.dispose();
  }
}
