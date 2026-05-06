import '../database.dart';

class VPageGuardianDashboardWardsTable
    extends SupabaseTable<VPageGuardianDashboardWardsRow> {
  @override
  String get tableName => 'v_page_guardian_dashboard_wards';

  @override
  VPageGuardianDashboardWardsRow createRow(Map<String, dynamic> data) =>
      VPageGuardianDashboardWardsRow(data);
}

class VPageGuardianDashboardWardsRow extends SupabaseDataRow {
  VPageGuardianDashboardWardsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VPageGuardianDashboardWardsTable();

  String? get linkId => getField<String>('link_id');
  set linkId(String? value) => setField<String>('link_id', value);

  String? get guardianId => getField<String>('guardian_id');
  set guardianId(String? value) => setField<String>('guardian_id', value);

  String? get wardId => getField<String>('ward_id');
  set wardId(String? value) => setField<String>('ward_id', value);

  String? get wardName => getField<String>('ward_name');
  set wardName(String? value) => setField<String>('ward_name', value);

  String? get wardInitials => getField<String>('ward_initials');
  set wardInitials(String? value) => setField<String>('ward_initials', value);

  String? get wardAvatarUrl => getField<String>('ward_avatar_url');
  set wardAvatarUrl(String? value) =>
      setField<String>('ward_avatar_url', value);

  String? get kycStatus => getField<String>('kyc_status');
  set kycStatus(String? value) => setField<String>('kyc_status', value);

  String? get wardStatusLabel => getField<String>('ward_status_label');
  set wardStatusLabel(String? value) =>
      setField<String>('ward_status_label', value);

  String? get wardStatusColor => getField<String>('ward_status_color');
  set wardStatusColor(String? value) =>
      setField<String>('ward_status_color', value);

  int? get balancePaise => getField<int>('balance_paise');
  set balancePaise(int? value) => setField<int>('balance_paise', value);

  String? get balanceDisplay => getField<String>('balance_display');
  set balanceDisplay(String? value) =>
      setField<String>('balance_display', value);

  DateTime? get linkedAt => getField<DateTime>('linked_at');
  set linkedAt(DateTime? value) => setField<DateTime>('linked_at', value);
}
