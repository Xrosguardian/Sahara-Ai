import '../database.dart';

class MerchantWhitelistTable extends SupabaseTable<MerchantWhitelistRow> {
  @override
  String get tableName => 'merchant_whitelist';

  @override
  MerchantWhitelistRow createRow(Map<String, dynamic> data) =>
      MerchantWhitelistRow(data);
}

class MerchantWhitelistRow extends SupabaseDataRow {
  MerchantWhitelistRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => MerchantWhitelistTable();

  String? get id => getField<String>('id');
  set id(String? value) => setField<String>('id', value);

  String get spendControlId => getField<String>('spend_control_id')!;
  set spendControlId(String value) =>
      setField<String>('spend_control_id', value);

  String get merchantName => getField<String>('merchant_name')!;
  set merchantName(String value) => setField<String>('merchant_name', value);

  String? get category => getField<String>('category');
  set category(String? value) => setField<String>('category', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  DateTime? get addedAt => getField<DateTime>('added_at');
  set addedAt(DateTime? value) => setField<DateTime>('added_at', value);
}
