import '../database.dart';

class VPageTransactionHistoryByGuardianTable
    extends SupabaseTable<VPageTransactionHistoryByGuardianRow> {
  @override
  String get tableName => 'v_page_transaction_history_by_guardian';

  @override
  VPageTransactionHistoryByGuardianRow createRow(Map<String, dynamic> data) =>
      VPageTransactionHistoryByGuardianRow(data);
}

class VPageTransactionHistoryByGuardianRow extends SupabaseDataRow {
  VPageTransactionHistoryByGuardianRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VPageTransactionHistoryByGuardianTable();

  String? get guardianId => getField<String>('guardian_id');
  set guardianId(String? value) => setField<String>('guardian_id', value);

  String? get transactionId => getField<String>('transaction_id');
  set transactionId(String? value) => setField<String>('transaction_id', value);

  String? get walletId => getField<String>('wallet_id');
  set walletId(String? value) => setField<String>('wallet_id', value);

  String? get ownerUserId => getField<String>('owner_user_id');
  set ownerUserId(String? value) => setField<String>('owner_user_id', value);

  String? get ownerName => getField<String>('owner_name');
  set ownerName(String? value) => setField<String>('owner_name', value);

  String? get ownerRole => getField<String>('owner_role');
  set ownerRole(String? value) => setField<String>('owner_role', value);

  String? get ownerInitials => getField<String>('owner_initials');
  set ownerInitials(String? value) => setField<String>('owner_initials', value);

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

  String? get displayName => getField<String>('display_name');
  set displayName(String? value) => setField<String>('display_name', value);

  String? get category => getField<String>('category');
  set category(String? value) => setField<String>('category', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  String? get statusColor => getField<String>('status_color');
  set statusColor(String? value) => setField<String>('status_color', value);

  String? get note => getField<String>('note');
  set note(String? value) => setField<String>('note', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  int? get daysAgo => getField<int>('days_ago');
  set daysAgo(int? value) => setField<int>('days_ago', value);

  String? get dateGroupLabel => getField<String>('date_group_label');
  set dateGroupLabel(String? value) =>
      setField<String>('date_group_label', value);

  String? get timeLabel => getField<String>('time_label');
  set timeLabel(String? value) => setField<String>('time_label', value);
}
