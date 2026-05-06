import '../database.dart';

class VPageCardManagementTable extends SupabaseTable<VPageCardManagementRow> {
  @override
  String get tableName => 'v_page_card_management';

  @override
  VPageCardManagementRow createRow(Map<String, dynamic> data) =>
      VPageCardManagementRow(data);
}

class VPageCardManagementRow extends SupabaseDataRow {
  VPageCardManagementRow(Map<String, dynamic> data) : super(data);

  @override
  SupabaseTable get table => VPageCardManagementTable();

  String? get cardId => getField<String>('card_id');
  set cardId(String? value) => setField<String>('card_id', value);

  String? get walletId => getField<String>('wallet_id');
  set walletId(String? value) => setField<String>('wallet_id', value);

  String? get userId => getField<String>('user_id');
  set userId(String? value) => setField<String>('user_id', value);

  String? get cardHolderName => getField<String>('card_holder_name');
  set cardHolderName(String? value) =>
      setField<String>('card_holder_name', value);

  String? get last4 => getField<String>('last4');
  set last4(String? value) => setField<String>('last4', value);

  String? get maskedCardNumber => getField<String>('masked_card_number');
  set maskedCardNumber(String? value) =>
      setField<String>('masked_card_number', value);

  bool? get isFrozen => getField<bool>('is_frozen');
  set isFrozen(bool? value) => setField<bool>('is_frozen', value);

  bool? get onlinePayments => getField<bool>('online_payments');
  set onlinePayments(bool? value) => setField<bool>('online_payments', value);

  bool? get internationalSpend => getField<bool>('international_spend');
  set internationalSpend(bool? value) =>
      setField<bool>('international_spend', value);

  bool? get atmWithdrawals => getField<bool>('atm_withdrawals');
  set atmWithdrawals(bool? value) => setField<bool>('atm_withdrawals', value);

  String? get expiryDisplay => getField<String>('expiry_display');
  set expiryDisplay(String? value) => setField<String>('expiry_display', value);

  int? get balancePaise => getField<int>('balance_paise');
  set balancePaise(int? value) => setField<int>('balance_paise', value);

  String? get balanceDisplay => getField<String>('balance_display');
  set balanceDisplay(String? value) =>
      setField<String>('balance_display', value);
}
