import '../database.dart';

class VPageTransactionDetailTable
    extends SupabaseTable<VPageTransactionDetailRow> {
  @override
  String get tableName => 'v_page_transaction_detail';

  @override
  VPageTransactionDetailRow createRow(Map<String, dynamic> data) =>
      VPageTransactionDetailRow(data);
}

class VPageTransactionDetailRow extends SupabaseDataRow {
  VPageTransactionDetailRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VPageTransactionDetailTable();

  String? get transactionId => getField<String>('transaction_id');
  set transactionId(String? value) => setField<String>('transaction_id', value);

  String? get walletId => getField<String>('wallet_id');
  set walletId(String? value) => setField<String>('wallet_id', value);

  String? get ownerUserId => getField<String>('owner_user_id');
  set ownerUserId(String? value) => setField<String>('owner_user_id', value);

  String? get ownerName => getField<String>('owner_name');
  set ownerName(String? value) => setField<String>('owner_name', value);

  String? get ownerAvatarUrl => getField<String>('owner_avatar_url');
  set ownerAvatarUrl(String? value) =>
      setField<String>('owner_avatar_url', value);

  String? get transactionType => getField<String>('transaction_type');
  set transactionType(String? value) =>
      setField<String>('transaction_type', value);

  String? get direction => getField<String>('direction');
  set direction(String? value) => setField<String>('direction', value);

  int? get amountPaise => getField<int>('amount_paise');
  set amountPaise(int? value) => setField<int>('amount_paise', value);

  String? get amountDisplay => getField<String>('amount_display');
  set amountDisplay(String? value) => setField<String>('amount_display', value);

  String? get merchantName => getField<String>('merchant_name');
  set merchantName(String? value) => setField<String>('merchant_name', value);

  String? get category => getField<String>('category');
  set category(String? value) => setField<String>('category', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  String? get statusColor => getField<String>('status_color');
  set statusColor(String? value) => setField<String>('status_color', value);

  String? get referenceId => getField<String>('reference_id');
  set referenceId(String? value) => setField<String>('reference_id', value);

  String? get note => getField<String>('note');
  set note(String? value) => setField<String>('note', value);

  String? get actorName => getField<String>('actor_name');
  set actorName(String? value) => setField<String>('actor_name', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get createdAtDisplay => getField<String>('created_at_display');
  set createdAtDisplay(String? value) =>
      setField<String>('created_at_display', value);
}
