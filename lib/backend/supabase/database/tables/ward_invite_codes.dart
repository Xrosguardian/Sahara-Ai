import '../database.dart';

class WardInviteCodesTable extends SupabaseTable<WardInviteCodesRow> {
  @override
  String get tableName => 'ward_invite_codes';

  @override
  WardInviteCodesRow createRow(Map<String, dynamic> data) =>
      WardInviteCodesRow(data);
}

class WardInviteCodesRow extends SupabaseDataRow {
  WardInviteCodesRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => WardInviteCodesTable();

  String? get id => getField<String>('id');
  set id(String? value) => setField<String>('id', value);

  String get guardianId => getField<String>('guardian_id')!;
  set guardianId(String value) => setField<String>('guardian_id', value);

  String get code => getField<String>('code')!;
  set code(String value) => setField<String>('code', value);

  DateTime? get expiresAt => getField<DateTime>('expires_at');
  set expiresAt(DateTime? value) => setField<DateTime>('expires_at', value);

  DateTime? get usedAt => getField<DateTime>('used_at');
  set usedAt(DateTime? value) => setField<DateTime>('used_at', value);

  String? get usedByWardId => getField<String>('used_by_ward_id');
  set usedByWardId(String? value) => setField<String>('used_by_ward_id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);
}
