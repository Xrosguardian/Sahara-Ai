import '../database.dart';

class VPageUserProfileTable extends SupabaseTable<VPageUserProfileRow> {
  @override
  String get tableName => 'v_page_user_profile';

  @override
  VPageUserProfileRow createRow(Map<String, dynamic> data) =>
      VPageUserProfileRow(data);
}

class VPageUserProfileRow extends SupabaseDataRow {
  VPageUserProfileRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VPageUserProfileTable();

  String? get id => getField<String>('id');
  set id(String? value) => setField<String>('id', value);

  String? get role => getField<String>('role');
  set role(String? value) => setField<String>('role', value);

  String? get fullName => getField<String>('full_name');
  set fullName(String? value) => setField<String>('full_name', value);

  String? get phone => getField<String>('phone');
  set phone(String? value) => setField<String>('phone', value);

  String? get avatarUrl => getField<String>('avatar_url');
  set avatarUrl(String? value) => setField<String>('avatar_url', value);

  String? get kycStatus => getField<String>('kyc_status');
  set kycStatus(String? value) => setField<String>('kyc_status', value);

  bool? get isActive => getField<bool>('is_active');
  set isActive(bool? value) => setField<bool>('is_active', value);

  int? get balancePaise => getField<int>('balance_paise');
  set balancePaise(int? value) => setField<int>('balance_paise', value);

  String? get linkedGuardianName => getField<String>('linked_guardian_name');
  set linkedGuardianName(String? value) =>
      setField<String>('linked_guardian_name', value);

  String? get linkedGuardianId => getField<String>('linked_guardian_id');
  set linkedGuardianId(String? value) =>
      setField<String>('linked_guardian_id', value);

  int? get activeWardCount => getField<int>('active_ward_count');
  set activeWardCount(int? value) => setField<int>('active_ward_count', value);
}
