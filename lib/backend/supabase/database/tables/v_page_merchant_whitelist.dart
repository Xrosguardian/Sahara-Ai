import '../database.dart';

class VPageMerchantWhitelistTable
    extends SupabaseTable<VPageMerchantWhitelistRow> {
  @override
  String get tableName => 'v_page_merchant_whitelist';

  @override
  VPageMerchantWhitelistRow createRow(Map<String, dynamic> data) =>
      VPageMerchantWhitelistRow(data);
}

class VPageMerchantWhitelistRow extends SupabaseDataRow {
  VPageMerchantWhitelistRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VPageMerchantWhitelistTable();

  String? get whitelistId => getField<String>('whitelist_id');
  set whitelistId(String? value) => setField<String>('whitelist_id', value);

  String? get spendControlId => getField<String>('spend_control_id');
  set spendControlId(String? value) =>
      setField<String>('spend_control_id', value);

  String? get wardId => getField<String>('ward_id');
  set wardId(String? value) => setField<String>('ward_id', value);

  String? get guardianId => getField<String>('guardian_id');
  set guardianId(String? value) => setField<String>('guardian_id', value);

  String? get merchantName => getField<String>('merchant_name');
  set merchantName(String? value) => setField<String>('merchant_name', value);

  String? get category => getField<String>('category');
  set category(String? value) => setField<String>('category', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  String? get statusLabel => getField<String>('status_label');
  set statusLabel(String? value) => setField<String>('status_label', value);

  DateTime? get addedAt => getField<DateTime>('added_at');
  set addedAt(DateTime? value) => setField<DateTime>('added_at', value);
}
