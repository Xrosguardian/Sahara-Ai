import '../database.dart';

class VPageWardDetailTable extends SupabaseTable<VPageWardDetailRow> {
  @override
  String get tableName => 'v_page_ward_detail';

  @override
  VPageWardDetailRow createRow(Map<String, dynamic> data) =>
      VPageWardDetailRow(data);
}

class VPageWardDetailRow extends SupabaseDataRow {
  VPageWardDetailRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VPageWardDetailTable();

  String? get guardianId => getField<String>('guardian_id');
  set guardianId(String? value) => setField<String>('guardian_id', value);

  String? get wardId => getField<String>('ward_id');
  set wardId(String? value) => setField<String>('ward_id', value);

  String? get wardName => getField<String>('ward_name');
  set wardName(String? value) => setField<String>('ward_name', value);

  String? get wardInitials => getField<String>('ward_initials');
  set wardInitials(String? value) => setField<String>('ward_initials', value);

  String? get avatarUrl => getField<String>('avatar_url');
  set avatarUrl(String? value) => setField<String>('avatar_url', value);

  String? get kycStatus => getField<String>('kyc_status');
  set kycStatus(String? value) => setField<String>('kyc_status', value);

  int? get balancePaise => getField<int>('balance_paise');
  set balancePaise(int? value) => setField<int>('balance_paise', value);

  String? get balanceDisplay => getField<String>('balance_display');
  set balanceDisplay(String? value) =>
      setField<String>('balance_display', value);

  int? get monthlyLimitPaise => getField<int>('monthly_limit_paise');
  set monthlyLimitPaise(int? value) =>
      setField<int>('monthly_limit_paise', value);

  String? get monthlyLimitDisplay => getField<String>('monthly_limit_display');
  set monthlyLimitDisplay(String? value) =>
      setField<String>('monthly_limit_display', value);

  double? get monthSpendPaise => getField<double>('month_spend_paise');
  set monthSpendPaise(double? value) =>
      setField<double>('month_spend_paise', value);

  double? get monthlySpendPct => getField<double>('monthly_spend_pct');
  set monthlySpendPct(double? value) =>
      setField<double>('monthly_spend_pct', value);

  DateTime? get linkedAt => getField<DateTime>('linked_at');
  set linkedAt(DateTime? value) => setField<DateTime>('linked_at', value);
}
