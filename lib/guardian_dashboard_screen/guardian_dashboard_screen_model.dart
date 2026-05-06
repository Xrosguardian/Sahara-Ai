import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'guardian_dashboard_screen_widget.dart'
    show GuardianDashboardScreenWidget;
import 'package:flutter/material.dart';

class GuardianDashboardScreenModel
    extends FlutterFlowModel<GuardianDashboardScreenWidget> {
  ///  Local state fields for this page.

  bool balanceVisible = false;

  int pendingCount = 0;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Query Rows] action in GuardianDashboardScreen widget.
  List<VPageGuardianDashboardRequestsRow>? pendingRequestsList;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
