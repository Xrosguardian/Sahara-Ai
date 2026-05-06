import '../database.dart';

class VWardSpendingSummaryTable extends SupabaseTable<VWardSpendingSummaryRow> {
  @override
  String get tableName => 'v_ward_spending_summary';

  @override
  VWardSpendingSummaryRow createRow(Map<String, dynamic> data) =>
      VWardSpendingSummaryRow(data);
}

class VWardSpendingSummaryRow extends SupabaseDataRow {
  VWardSpendingSummaryRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VWardSpendingSummaryTable();

  String? get wardId => getField<String>('ward_id');
  set wardId(String? value) => setField<String>('ward_id', value);

  String? get guardianId => getField<String>('guardian_id');
  set guardianId(String? value) => setField<String>('guardian_id', value);

  int? get dailyLimitPaise => getField<int>('daily_limit_paise');
  set dailyLimitPaise(int? value) => setField<int>('daily_limit_paise', value);

  int? get monthlyLimitPaise => getField<int>('monthly_limit_paise');
  set monthlyLimitPaise(int? value) =>
      setField<int>('monthly_limit_paise', value);

  bool? get realtimeAlerts => getField<bool>('realtime_alerts');
  set realtimeAlerts(bool? value) => setField<bool>('realtime_alerts', value);

  bool? get merchantWhitelistOnly => getField<bool>('merchant_whitelist_only');
  set merchantWhitelistOnly(bool? value) =>
      setField<bool>('merchant_whitelist_only', value);

  int? get monthlySpentPaise => getField<int>('monthly_spent_paise');
  set monthlySpentPaise(int? value) =>
      setField<int>('monthly_spent_paise', value);

  int? get monthlySpentPercent => getField<int>('monthly_spent_percent');
  set monthlySpentPercent(int? value) =>
      setField<int>('monthly_spent_percent', value);

  String? get monthlySpentDisplay => getField<String>('monthly_spent_display');
  set monthlySpentDisplay(String? value) =>
      setField<String>('monthly_spent_display', value);

  String? get monthlyLimitDisplay => getField<String>('monthly_limit_display');
  set monthlyLimitDisplay(String? value) =>
      setField<String>('monthly_limit_display', value);

  String? get monthStartLabel => getField<String>('month_start_label');
  set monthStartLabel(String? value) =>
      setField<String>('month_start_label', value);

  String? get monthEndLabel => getField<String>('month_end_label');
  set monthEndLabel(String? value) =>
      setField<String>('month_end_label', value);
}
