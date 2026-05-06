import '../database.dart';

class SpendControlsTable extends SupabaseTable<SpendControlsRow> {
  @override
  String get tableName => 'spend_controls';

  @override
  SpendControlsRow createRow(Map<String, dynamic> data) =>
      SpendControlsRow(data);
}

class SpendControlsRow extends SupabaseDataRow {
  SpendControlsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => SpendControlsTable();

  String? get id => getField<String>('id');
  set id(String? value) => setField<String>('id', value);

  String get wardId => getField<String>('ward_id')!;
  set wardId(String value) => setField<String>('ward_id', value);

  String get guardianId => getField<String>('guardian_id')!;
  set guardianId(String value) => setField<String>('guardian_id', value);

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

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);
}
