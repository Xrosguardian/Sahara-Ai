import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _biometricEnabled =
          prefs.getBool('ff_biometricEnabled') ?? _biometricEnabled;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  /// Stores whether the logged-in user is a guardian or a ward.
  String _userRole = '';
  String get userRole => _userRole;
  set userRole(String value) {
    _userRole = value;
  }

  /// Tracks if the user's ID is not_started, pending, or approved.
  String _kycStatus = '';
  String get kycStatus => _kycStatus;
  set kycStatus(String value) {
    _kycStatus = value;
  }

  /// True if a ward is connected to a guardian, False if not.
  bool _isLinked = false;
  bool get isLinked => _isLinked;
  set isLinked(bool value) {
    _isLinked = value;
  }

  String _authPhoneNumber = '';
  String get authPhoneNumber => _authPhoneNumber;
  set authPhoneNumber(String value) {
    _authPhoneNumber = value;
  }

  String _tempOTP = '';
  String get tempOTP => _tempOTP;
  set tempOTP(String value) {
    _tempOTP = value;
  }

  String _userUid = '';
  String get userUid => _userUid;
  set userUid(String value) {
    _userUid = value;
  }

  bool _biometricEnabled = false;
  bool get biometricEnabled => _biometricEnabled;
  set biometricEnabled(bool value) {
    _biometricEnabled = value;
    prefs.setBool('ff_biometricEnabled', value);
  }

  String _userEmail = '';
  String get userEmail => _userEmail;
  set userEmail(String value) {
    _userEmail = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
