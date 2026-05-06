import '../database.dart';

class VPageNotificationHubTable extends SupabaseTable<VPageNotificationHubRow> {
  @override
  String get tableName => 'v_page_notification_hub';

  @override
  VPageNotificationHubRow createRow(Map<String, dynamic> data) =>
      VPageNotificationHubRow(data);
}

class VPageNotificationHubRow extends SupabaseDataRow {
  VPageNotificationHubRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VPageNotificationHubTable();

  String? get notificationId => getField<String>('notification_id');
  set notificationId(String? value) =>
      setField<String>('notification_id', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get type => getField<String>('type');
  set type(String? value) => setField<String>('type', value);

  String? get title => getField<String>('title');
  set title(String? value) => setField<String>('title', value);

  String? get body => getField<String>('body');
  set body(String? value) => setField<String>('body', value);

  bool? get isRead => getField<bool>('is_read');
  set isRead(bool? value) => setField<bool>('is_read', value);

  String? get iconName => getField<String>('icon_name');
  set iconName(String? value) => setField<String>('icon_name', value);

  String? get iconColor => getField<String>('icon_color');
  set iconColor(String? value) => setField<String>('icon_color', value);

  String? get actionType => getField<String>('action_type');
  set actionType(String? value) => setField<String>('action_type', value);

  String? get actionReferenceId => getField<String>('action_reference_id');
  set actionReferenceId(String? value) =>
      setField<String>('action_reference_id', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  String? get timeLabel => getField<String>('time_label');
  set timeLabel(String? value) => setField<String>('time_label', value);

  String? get dateGroupLabel => getField<String>('date_group_label');
  set dateGroupLabel(String? value) =>
      setField<String>('date_group_label', value);
}
