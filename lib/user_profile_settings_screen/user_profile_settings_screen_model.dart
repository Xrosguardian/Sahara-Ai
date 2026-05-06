import '/components/settings_item_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'user_profile_settings_screen_widget.dart'
    show UserProfileSettingsScreenWidget;
import 'package:flutter/material.dart';

class UserProfileSettingsScreenModel
    extends FlutterFlowModel<UserProfileSettingsScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for SettingsItem.
  late SettingsItemModel settingsItemModel1;
  // Model for SettingsItem.
  late SettingsItemModel settingsItemModel2;
  // Stores action output result for [Custom Action - biometricAuth] action in SettingsItem widget.
  String? bioResult;
  // Model for SettingsItem.
  late SettingsItemModel settingsItemModel3;
  // Model for SettingsItem.
  late SettingsItemModel settingsItemModel4;
  // Model for SettingsItem.
  late SettingsItemModel settingsItemModel5;
  // Model for SettingsItem.
  late SettingsItemModel settingsItemModel6;
  // Model for SettingsItem.
  late SettingsItemModel settingsItemModel7;

  @override
  void initState(BuildContext context) {
    settingsItemModel1 = createModel(context, () => SettingsItemModel());
    settingsItemModel2 = createModel(context, () => SettingsItemModel());
    settingsItemModel3 = createModel(context, () => SettingsItemModel());
    settingsItemModel4 = createModel(context, () => SettingsItemModel());
    settingsItemModel5 = createModel(context, () => SettingsItemModel());
    settingsItemModel6 = createModel(context, () => SettingsItemModel());
    settingsItemModel7 = createModel(context, () => SettingsItemModel());
  }

  @override
  void dispose() {
    settingsItemModel1.dispose();
    settingsItemModel2.dispose();
    settingsItemModel3.dispose();
    settingsItemModel4.dispose();
    settingsItemModel5.dispose();
    settingsItemModel6.dispose();
    settingsItemModel7.dispose();
  }
}
