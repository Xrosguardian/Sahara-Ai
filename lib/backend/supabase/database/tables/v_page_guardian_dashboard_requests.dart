import '../database.dart';

class VPageGuardianDashboardRequestsTable
    extends SupabaseTable<VPageGuardianDashboardRequestsRow> {
  @override
  String get tableName => 'v_page_guardian_dashboard_requests';

  @override
  VPageGuardianDashboardRequestsRow createRow(Map<String, dynamic> data) =>
      VPageGuardianDashboardRequestsRow(data);
}

class VPageGuardianDashboardRequestsRow extends SupabaseDataRow {
  VPageGuardianDashboardRequestsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VPageGuardianDashboardRequestsTable();

  String? get requestId => getField<String>('request_id');
  set requestId(String? value) => setField<String>('request_id', value);

  String? get guardianId => getField<String>('guardian_id');
  set guardianId(String? value) => setField<String>('guardian_id', value);

  String? get wardId => getField<String>('ward_id');
  set wardId(String? value) => setField<String>('ward_id', value);

  String? get wardName => getField<String>('ward_name');
  set wardName(String? value) => setField<String>('ward_name', value);

  String? get wardInitials => getField<String>('ward_initials');
  set wardInitials(String? value) => setField<String>('ward_initials', value);

  String? get wardAvatarUrl => getField<String>('ward_avatar_url');
  set wardAvatarUrl(String? value) =>
      setField<String>('ward_avatar_url', value);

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

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get timeLabel => getField<String>('time_label');
  set timeLabel(String? value) => setField<String>('time_label', value);

  String? get urgencyBadge => getField<String>('urgency_badge');
  set urgencyBadge(String? value) => setField<String>('urgency_badge', value);
}
