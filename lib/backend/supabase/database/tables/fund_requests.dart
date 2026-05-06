import '../database.dart';

class FundRequestsTable extends SupabaseTable<FundRequestsRow> {
  @override
  String get tableName => 'fund_requests';

  @override
  FundRequestsRow createRow(Map<String, dynamic> data) => FundRequestsRow(data);
}

class FundRequestsRow extends SupabaseDataRow {
  FundRequestsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => FundRequestsTable();

  String? get id => getField<String>('id');
  set id(String? value) => setField<String>('id', value);

  String get wardId => getField<String>('ward_id')!;
  set wardId(String value) => setField<String>('ward_id', value);

  String get guardianId => getField<String>('guardian_id')!;
  set guardianId(String value) => setField<String>('guardian_id', value);

  int get amountPaise => getField<int>('amount_paise')!;
  set amountPaise(int value) => setField<int>('amount_paise', value);

  String get category => getField<String>('category')!;
  set category(String value) => setField<String>('category', value);

  String? get note => getField<String>('note');
  set note(String? value) => setField<String>('note', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  bool? get allowLimitException => getField<bool>('allow_limit_exception');
  set allowLimitException(bool? value) =>
      setField<bool>('allow_limit_exception', value);

  DateTime? get reviewedAt => getField<DateTime>('reviewed_at');
  set reviewedAt(DateTime? value) => setField<DateTime>('reviewed_at', value);

  String? get reviewerId => getField<String>('reviewer_id');
  set reviewerId(String? value) => setField<String>('reviewer_id', value);

  String? get fulfillmentTransactionId =>
      getField<String>('fulfillment_transaction_id');
  set fulfillmentTransactionId(String? value) =>
      setField<String>('fulfillment_transaction_id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);
}
