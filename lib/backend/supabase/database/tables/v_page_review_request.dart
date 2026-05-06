import '../database.dart';

class VPageReviewRequestTable extends SupabaseTable<VPageReviewRequestRow> {
  @override
  String get tableName => 'v_page_review_request';

  @override
  VPageReviewRequestRow createRow(Map<String, dynamic> data) =>
      VPageReviewRequestRow(data);
}

class VPageReviewRequestRow extends SupabaseDataRow {
  VPageReviewRequestRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VPageReviewRequestTable();

  String? get requestId => getField<String>('request_id');
  set requestId(String? value) => setField<String>('request_id', value);

  String? get guardianId => getField<String>('guardian_id');
  set guardianId(String? value) => setField<String>('guardian_id', value);

  String? get wardId => getField<String>('ward_id');
  set wardId(String? value) => setField<String>('ward_id', value);

  int? get amountPaise => getField<int>('amount_paise');
  set amountPaise(int? value) => setField<int>('amount_paise', value);

  String? get amountDisplay => getField<String>('amount_display');
  set amountDisplay(String? value) => setField<String>('amount_display', value);

  String? get category => getField<String>('category');
  set category(String? value) => setField<String>('category', value);

  String? get note => getField<String>('note');
  set note(String? value) => setField<String>('note', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  bool? get allowLimitException => getField<bool>('allow_limit_exception');
  set allowLimitException(bool? value) =>
      setField<bool>('allow_limit_exception', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get wardName => getField<String>('ward_name');
  set wardName(String? value) => setField<String>('ward_name', value);

  String? get wardInitials => getField<String>('ward_initials');
  set wardInitials(String? value) => setField<String>('ward_initials', value);

  String? get wardAvatarUrl => getField<String>('ward_avatar_url');
  set wardAvatarUrl(String? value) =>
      setField<String>('ward_avatar_url', value);

  int? get wardBalancePaise => getField<int>('ward_balance_paise');
  set wardBalancePaise(int? value) =>
      setField<int>('ward_balance_paise', value);

  String? get wardBalanceDisplay => getField<String>('ward_balance_display');
  set wardBalanceDisplay(String? value) =>
      setField<String>('ward_balance_display', value);

  double? get categoryMonthSpendPaise =>
      getField<double>('category_month_spend_paise');
  set categoryMonthSpendPaise(double? value) =>
      setField<double>('category_month_spend_paise', value);

  int? get categoryLimitPaise => getField<int>('category_limit_paise');
  set categoryLimitPaise(int? value) =>
      setField<int>('category_limit_paise', value);

  String? get categoryLimitDisplay =>
      getField<String>('category_limit_display');
  set categoryLimitDisplay(String? value) =>
      setField<String>('category_limit_display', value);
}
