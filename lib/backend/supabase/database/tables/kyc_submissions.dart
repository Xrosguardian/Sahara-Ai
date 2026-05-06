import '../database.dart';

class KycSubmissionsTable extends SupabaseTable<KycSubmissionsRow> {
  @override
  String get tableName => 'kyc_submissions';

  @override
  KycSubmissionsRow createRow(Map<String, dynamic> data) =>
      KycSubmissionsRow(data);
}

class KycSubmissionsRow extends SupabaseDataRow {
  KycSubmissionsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => KycSubmissionsTable();

  String? get id => getField<String>('id');
  set id(String? value) => setField<String>('id', value);

  String get userId => getField<String>('user_id')!;
  set userId(String value) => setField<String>('user_id', value);

  String? get status => getField<String>('status');
  set status(String? value) => setField<String>('status', value);

  String? get fullLegalName => getField<String>('full_legal_name');
  set fullLegalName(String? value) =>
      setField<String>('full_legal_name', value);

  String? get cnicNumber => getField<String>('cnic_number');
  set cnicNumber(String? value) => setField<String>('cnic_number', value);

  DateTime? get dateOfBirth => getField<DateTime>('date_of_birth');
  set dateOfBirth(DateTime? value) =>
      setField<DateTime>('date_of_birth', value);

  String? get cnicFrontUrl => getField<String>('cnic_front_url');
  set cnicFrontUrl(String? value) => setField<String>('cnic_front_url', value);

  String? get cnicBackUrl => getField<String>('cnic_back_url');
  set cnicBackUrl(String? value) => setField<String>('cnic_back_url', value);

  String? get selfieUrl => getField<String>('selfie_url');
  set selfieUrl(String? value) => setField<String>('selfie_url', value);

  String? get disabilityCertUrl => getField<String>('disability_cert_url');
  set disabilityCertUrl(String? value) =>
      setField<String>('disability_cert_url', value);

  String? get rejectionReason => getField<String>('rejection_reason');
  set rejectionReason(String? value) =>
      setField<String>('rejection_reason', value);

  DateTime? get submittedAt => getField<DateTime>('submitted_at');
  set submittedAt(DateTime? value) => setField<DateTime>('submitted_at', value);

  DateTime? get reviewedAt => getField<DateTime>('reviewed_at');
  set reviewedAt(DateTime? value) => setField<DateTime>('reviewed_at', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);
}
