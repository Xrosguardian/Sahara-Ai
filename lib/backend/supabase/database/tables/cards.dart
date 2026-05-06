import '../database.dart';

class CardsTable extends SupabaseTable<CardsRow> {
  @override
  String get tableName => 'cards';

  @override
  CardsRow createRow(Map<String, dynamic> data) => CardsRow(data);
}

class CardsRow extends SupabaseDataRow {
  CardsRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => CardsTable();

  String? get id => getField<String>('id');
  set id(String? value) => setField<String>('id', value);

  String get walletId => getField<String>('wallet_id')!;
  set walletId(String value) => setField<String>('wallet_id', value);

  String get last4 => getField<String>('last4')!;
  set last4(String value) => setField<String>('last4', value);

  String get cardHolderName => getField<String>('card_holder_name')!;
  set cardHolderName(String value) =>
      setField<String>('card_holder_name', value);

  bool? get isFrozen => getField<bool>('is_frozen');
  set isFrozen(bool? value) => setField<bool>('is_frozen', value);

  bool? get onlinePayments => getField<bool>('online_payments');
  set onlinePayments(bool? value) => setField<bool>('online_payments', value);

  bool? get internationalSpend => getField<bool>('international_spend');
  set internationalSpend(bool? value) =>
      setField<bool>('international_spend', value);

  bool? get atmWithdrawals => getField<bool>('atm_withdrawals');
  set atmWithdrawals(bool? value) => setField<bool>('atm_withdrawals', value);

  DateTime get expiresAt => getField<DateTime>('expires_at')!;
  set expiresAt(DateTime value) => setField<DateTime>('expires_at', value);

  DateTime? get createdAt => getField<DateTime>('created_at');
  set createdAt(DateTime? value) => setField<DateTime>('created_at', value);

  DateTime? get updatedAt => getField<DateTime>('updated_at');
  set updatedAt(DateTime? value) => setField<DateTime>('updated_at', value);
}
