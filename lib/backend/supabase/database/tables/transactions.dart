import '../database.dart';

class TransactionsTable extends SupabaseTable<TransactionsRow> {
  @override
  String get tableName => 'transactions';

  @override
  TransactionsRow createRow(Map<String, dynamic> data) => TransactionsRow(data);
}

class TransactionsRow extends SupabaseDataRow {
  TransactionsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => TransactionsTable();

  String? get id => getField<String>('id');
  set id(String? value) => setField<String>('id', value);

  String get walletId => getField<String>('wallet_id')!;
  set walletId(String value) => setField<String>('wallet_id', value);

  String get type => getField<String>('type')!;
  set type(String value) => setField<String>('type', value);

  String get direction => getField<String>('direction')!;
  set direction(String value) => setField<String>('direction', value);

  int get amountPaise => getField<int>('amount_paise')!;
  set amountPaise(int value) => setField<int>('amount_paise', value);

  String? get merchantName => getField<String>('merchant_name');
  set merchantName(String? value) => setField<String>('merchant_name', value);

  String? get category => getField<String>('category');
  set category(String? value) => setField<String>('category', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  String? get referenceId => getField<String>('reference_id');
  set referenceId(String? value) => setField<String>('reference_id', value);

  String? get actorUserId => getField<String>('actor_user_id');
  set actorUserId(String? value) => setField<String>('actor_user_id', value);

  String? get note => getField<String>('note');
  set note(String? value) => setField<String>('note', value);

  String? get relatedRequestId => getField<String>('related_request_id');
  set relatedRequestId(String? value) =>
      setField<String>('related_request_id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);
}
