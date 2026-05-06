import '../database.dart';

class VPageWardDashboardTable extends SupabaseTable<VPageWardDashboardRow> {
  @override
  String get tableName => 'v_page_ward_dashboard';

  @override
  VPageWardDashboardRow createRow(Map<String, dynamic> data) =>
      VPageWardDashboardRow(data);
}

class VPageWardDashboardRow extends SupabaseDataRow {
  VPageWardDashboardRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VPageWardDashboardTable();

  String? get wardId => getField<String>('ward_id');
  set wardId(String? value) => setField<String>('ward_id', value);

  String? get wardName => getField<String>('ward_name');
  set wardName(String? value) => setField<String>('ward_name', value);

  String? get avatarUrl => getField<String>('avatar_url');
  set avatarUrl(String? value) => setField<String>('avatar_url', value);

  int? get balancePaise => getField<int>('balance_paise');
  set balancePaise(int? value) => setField<int>('balance_paise', value);

  String? get balanceDisplay => getField<String>('balance_display');
  set balanceDisplay(String? value) =>
      setField<String>('balance_display', value);

  int? get dailyLimitPaise => getField<int>('daily_limit_paise');
  set dailyLimitPaise(int? value) => setField<int>('daily_limit_paise', value);

  String? get dailyLimitDisplay => getField<String>('daily_limit_display');
  set dailyLimitDisplay(String? value) =>
      setField<String>('daily_limit_display', value);

  double? get todaySpendPaise => getField<double>('today_spend_paise');
  set todaySpendPaise(double? value) =>
      setField<double>('today_spend_paise', value);

  String? get guardianName => getField<String>('guardian_name');
  set guardianName(String? value) => setField<String>('guardian_name', value);

  String? get guardianId => getField<String>('guardian_id');
  set guardianId(String? value) => setField<String>('guardian_id', value);
}
