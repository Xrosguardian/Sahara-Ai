import '../database.dart';

class GuardianWardLinksTable extends SupabaseTable<GuardianWardLinksRow> {
  @override
  String get tableName => 'guardian_ward_links';

  @override
  GuardianWardLinksRow createRow(Map<String, dynamic> data) =>
      GuardianWardLinksRow(data);
}

class GuardianWardLinksRow extends SupabaseDataRow {
  GuardianWardLinksRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => GuardianWardLinksTable();

  String? get id => getField<String>('id');
  set id(String? value) => setField<String>('id', value);

  String get guardianId => getField<String>('guardian_id')!;
  set guardianId(String value) => setField<String>('guardian_id', value);

  String get wardId => getField<String>('ward_id')!;
  set wardId(String value) => setField<String>('ward_id', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  DateTime? get linkedAt => getField<DateTime>('linked_at');
  set linkedAt(DateTime? value) => setField<DateTime>('linked_at', value);

  DateTime? get revokedAt => getField<DateTime>('revoked_at');
  set revokedAt(DateTime? value) => setField<DateTime>('revoked_at', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);
}
