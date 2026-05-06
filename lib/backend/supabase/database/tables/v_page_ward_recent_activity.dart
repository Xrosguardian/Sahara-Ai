import '../database.dart';

class VPageWardRecentActivityTable
    extends SupabaseTable<VPageWardRecentActivityRow> {
  @override
  String get tableName => 'v_page_ward_recent_activity';

  @override
  VPageWardRecentActivityRow createRow(Map<String, dynamic> data) =>
      VPageWardRecentActivityRow(data);
}

class VPageWardRecentActivityRow extends SupabaseDataRow {
  VPageWardRecentActivityRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VPageWardRecentActivityTable();

  String? get transactionId => getField<String>('transaction_id');
  set transactionId(String? value) => setField<String>('transaction_id', value);

  String? get wardId => getField<String>('ward_id');
  set wardId(String? value) => setField<String>('ward_id', value);

  String? get merchantName => getField<String>('merchant_name');
  set merchantName(String? value) => setField<String>('merchant_name', value);

  String? get category => getField<String>('category');
  set category(String? value) => setField<String>('category', value);

  String? get direction => getField<String>('direction');
  set direction(String? value) => setField<String>('direction', value);

  int? get amountPaise => getField<int>('amount_paise');
  set amountPaise(int? value) => setField<int>('amount_paise', value);

  String? get amountDisplay => getField<String>('amount_display');
  set amountDisplay(String? value) => setField<String>('amount_display', value);

  String? get amountColor => getField<String>('amount_color');
  set amountColor(String? value) => setField<String>('amount_color', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get dateLabel => getField<String>('date_label');
  set dateLabel(String? value) => setField<String>('date_label', value);

  String? get timeLabel => getField<String>('time_label');
  set timeLabel(String? value) => setField<String>('time_label', value);
}
