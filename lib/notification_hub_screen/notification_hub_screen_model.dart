import '/components/button_widget.dart';
import '/components/notification_item_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'notification_hub_screen_widget.dart' show NotificationHubScreenWidget;
import 'package:flutter/material.dart';

class NotificationHubScreenModel
    extends FlutterFlowModel<NotificationHubScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for NotificationItem.
  late NotificationItemModel notificationItemModel1;
  // Model for NotificationItem.
  late NotificationItemModel notificationItemModel2;
  // Model for NotificationItem.
  late NotificationItemModel notificationItemModel3;
  // Model for NotificationItem.
  late NotificationItemModel notificationItemModel4;
  // Model for NotificationItem.
  late NotificationItemModel notificationItemModel5;
  // Model for NotificationItem.
  late NotificationItemModel notificationItemModel6;
  // Model for Button.
  late ButtonModel buttonModel;

  @override
  void initState(BuildContext context) {
    notificationItemModel1 =
        createModel(context, () => NotificationItemModel());
    notificationItemModel2 =
        createModel(context, () => NotificationItemModel());
    notificationItemModel3 =
        createModel(context, () => NotificationItemModel());
    notificationItemModel4 =
        createModel(context, () => NotificationItemModel());
    notificationItemModel5 =
        createModel(context, () => NotificationItemModel());
    notificationItemModel6 =
        createModel(context, () => NotificationItemModel());
    buttonModel = createModel(context, () => ButtonModel());
  }

  @override
  void dispose() {
    notificationItemModel1.dispose();
    notificationItemModel2.dispose();
    notificationItemModel3.dispose();
    notificationItemModel4.dispose();
    notificationItemModel5.dispose();
    notificationItemModel6.dispose();
    buttonModel.dispose();
  }
}
