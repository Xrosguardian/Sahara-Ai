import '../database.dart';

class VPageSpendControlsTable extends SupabaseTable<VPageSpendControlsRow> {
  @override
  String get tableName => 'v_page_spend_controls';

  @override
  VPageSpendControlsRow createRow(Map<String, dynamic> data) =>
      VPageSpendControlsRow(data);
}

class VPageSpendControlsRow extends SupabaseDataRow {
  VPageSpendControlsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VPageSpendControlsTable();

  String? get spendControlId => getField<String>('spend_control_id');
  set spendControlId(String? value) =>
      setField<String>('spend_control_id', value);

  String? get wardId => getField<String>('ward_id');
  set wardId(String? value) => setField<String>('ward_id', value);

  String? get guardianId => getField<String>('guardian_id');
  set guardianId(String? value) => setField<String>('guardian_id', value);

  String? get wardName => getField<String>('ward_name');
  set wardName(String? value) => setField<String>('ward_name', value);

  String? get wardAvatarUrl => getField<String>('ward_avatar_url');
  set wardAvatarUrl(String? value) =>
      setField<String>('ward_avatar_url', value);

  int? get dailyLimitPaise => getField<int>('daily_limit_paise');
  set dailyLimitPaise(int? value) => setField<int>('daily_limit_paise', value);

  String? get dailyLimitDisplay => getField<String>('daily_limit_display');
  set dailyLimitDisplay(String? value) =>
      setField<String>('daily_limit_display', value);

  int? get monthlyLimitPaise => getField<int>('monthly_limit_paise');
  set monthlyLimitPaise(int? value) =>
      setField<int>('monthly_limit_paise', value);

  String? get monthlyLimitDisplay => getField<String>('monthly_limit_display');
  set monthlyLimitDisplay(String? value) =>
      setField<String>('monthly_limit_display', value);

  bool? get realtimeAlerts => getField<bool>('realtime_alerts');
  set realtimeAlerts(bool? value) => setField<bool>('realtime_alerts', value);

  bool? get merchantWhitelistOnly => getField<bool>('merchant_whitelist_only');
  set merchantWhitelistOnly(bool? value) =>
      setField<bool>('merchant_whitelist_only', value);

  bool? get catPharmacy => getField<bool>('cat_pharmacy');
  set catPharmacy(bool? value) => setField<bool>('cat_pharmacy', value);

  bool? get catGroceries => getField<bool>('cat_groceries');
  set catGroceries(bool? value) => setField<bool>('cat_groceries', value);

  bool? get catTransport => getField<bool>('cat_transport');
  set catTransport(bool? value) => setField<bool>('cat_transport', value);

  bool? get catDining => getField<bool>('cat_dining');
  set catDining(bool? value) => setField<bool>('cat_dining', value);

  bool? get catAtm => getField<bool>('cat_atm');
  set catAtm(bool? value) => setField<bool>('cat_atm', value);

  bool? get catUtilities => getField<bool>('cat_utilities');
  set catUtilities(bool? value) => setField<bool>('cat_utilities', value);

  bool? get catEducation => getField<bool>('cat_education');
  set catEducation(bool? value) => setField<bool>('cat_education', value);
}
