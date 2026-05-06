import '../database.dart';

class CategorySpendRulesTable extends SupabaseTable<CategorySpendRulesRow> {
  @override
  String get tableName => 'category_spend_rules';

  @override
  CategorySpendRulesRow createRow(Map<String, dynamic> data) =>
      CategorySpendRulesRow(data);
}

class CategorySpendRulesRow extends SupabaseDataRow {
  CategorySpendRulesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CategorySpendRulesTable();

  String? get id => getField<String>('id');
  set id(String? value) => setField<String>('id', value);

  String get spendControlId => getField<String>('spend_control_id')!;
  set spendControlId(String value) =>
      setField<String>('spend_control_id', value);

  String get category => getField<String>('category')!;
  set category(String value) => setField<String>('category', value);

  bool? get isEnabled => getField<bool>('is_enabled');
  set isEnabled(bool? value) => setField<bool>('is_enabled', value);

  int? get monthlyLimitPaise => getField<int>('monthly_limit_paise');
  set monthlyLimitPaise(int? value) =>
      setField<int>('monthly_limit_paise', value);

  bool? get allowOnline => getField<bool>('allow_online');
  set allowOnline(bool? value) => setField<bool>('allow_online', value);

  bool? get weekendOnly => getField<bool>('weekend_only');
  set weekendOnly(bool? value) => setField<bool>('weekend_only', value);

  int? get alertThresholdPaise => getField<int>('alert_threshold_paise');
  set alertThresholdPaise(int? value) =>
      setField<int>('alert_threshold_paise', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);
}
