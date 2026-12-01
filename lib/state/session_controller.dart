import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/api_client.dart';
import '../core/config.dart';
import '../data/models.dart';

enum OtpVia { register, login }

/// Registration draft plus field errors, kept here so the form survives a
/// round-trip to the OTP screen and back.
class RegistrationForm {
  String name = '';
  String email = '';
  String mobile = '';
  String password = '';
  bool agree = false;
  Map<String, String> errors = {};

  int get passwordScore {
    final p = password;
    if (p.isEmpty) return 0;
    var n = 0;
    if (p.length >= 8) n++;
    if (RegExp(r'[a-z]', caseSensitive: false).hasMatch(p) && RegExp(r'\d').hasMatch(p)) n++;
    if (p.length >= 12 || RegExp(r'[^\w\s]').hasMatch(p)) n++;
    return n;
  }

  Map<String, String> validate() {
    final e = <String, String>{};
    if (name.trim().isEmpty) e['name'] = 'Enter your full name.';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[a-z]{2,}$', caseSensitive: false).hasMatch(email.trim())) {
      e['email'] = 'Enter a valid email address.';
    }
    if (!RegExp(r'^\d{10}$').hasMatch(mobile.replaceAll(RegExp(r'\D'), ''))) {
      e['mobile'] = 'Enter a 10-digit mobile number.';
    }
    if (!(password.length >= 8 && RegExp(r'[a-z]', caseSensitive: false).hasMatch(password) && RegExp(r'\d').hasMatch(password))) {
      e['pw'] = 'Use 8 or more characters with at least one letter and one number.';
    }
    if (!agree) e['agree'] = 'Please accept the Terms of Service to continue.';
    return e;
  }
}

/// Authentication, guest browsing and the signed-in profile.
///
/// Talks to `Doctrip-backend`'s real Story 1 auth API (`ApiClient`) — register, login,
/// login-otp and otp-verify all hit the live endpoints; only the resulting session
/// (tokens + patient profile) is cached locally, so signing back in on this device
/// restores the right name without a network round trip.
class SessionController extends ChangeNotifier {
  SessionController(this._prefs, {ApiClient? api}) : _api = api ?? const ApiClient() {
    _load();
  }

  final SharedPreferences _prefs;
  final ApiClient _api;
  static const _kUser = 'session.user';
  static const _kGuest = 'session.guest';
  static const _kAccessToken = 'session.accessToken';
  static const _kRefreshToken = 'session.refreshToken';

  UserProfile? _user;
  bool _guest = false;
  String? _accessToken;
  String? _refreshToken;

  final registration = RegistrationForm();

  /// Set once `/api/auth/register` or `/api/auth/login/otp` has issued a challenge, so
  /// `verifyOtp` knows which patient + purpose (`REGISTER`/`LOGIN`) to verify against.
  String? _pendingPatientId;
  String _pendingPurpose = 'REGISTER';
  OtpVia otpVia = OtpVia.register;
  String otpTarget = '';

  /// Screen to resume once a guest signs in mid-booking.
  String? resumeRoute;

  /// Exposed so other authed API calls (discovery is public; appointment requests are not) can
  /// reuse the same bearer token this controller already manages — no separate token store.
  String? get accessToken => _accessToken;

  UserProfile? get user => _user;
  bool get isAuthed => _user != null;
  bool get isGuest => (AppConfig.guestMode || _guest) && !isAuthed;
  bool get hasSession => isAuthed || isGuest;

  String get displayName => isGuest || _user == null ? 'Guest' : _user!.name;
  String get firstName => displayName.split(' ').first;

  void _load() {
    final raw = _prefs.getString(_kUser);
    if (raw != null) {
      try {
        _user = UserProfile.fromJson(jsonDecode(raw) as Map<String, dynamic>);
      } catch (_) {
        _prefs.remove(_kUser);
      }
    }
    _accessToken = _prefs.getString(_kAccessToken);
    _refreshToken = _prefs.getString(_kRefreshToken);
    _guest = _prefs.getBool(_kGuest) ?? false;
  }

  UserProfile _profileFromPatientJson(Map<String, dynamic> patient) => UserProfile(
    id: patient['id'] as String?,
    name: patient['fullName'] as String? ?? '',
    email: patient['email'] as String? ?? '',
    mobile: patient['mobile'] as String? ?? '',
  );

  Future<void> _signIn(UserProfile profile, {String? accessToken, String? refreshToken}) async {
    _user = profile;
    _guest = false;
    _accessToken = accessToken ?? _accessToken;
    _refreshToken = refreshToken ?? _refreshToken;
    await _prefs.setString(_kUser, jsonEncode(profile.toJson()));
    await _prefs.setBool(_kGuest, false);
    if (_accessToken != null) await _prefs.setString(_kAccessToken, _accessToken!);
    if (_refreshToken != null) await _prefs.setString(_kRefreshToken, _refreshToken!);
    notifyListeners();
  }

  /// `AuthResponse` (`{accessToken, refreshToken, patient}`) — the shape returned by
  /// register-verify, login, login-otp-verify and token-refresh alike.
  Future<void> _signInFromAuthResponse(Map<String, dynamic> res) async {
    final patient = res['patient'] as Map<String, dynamic>;
    await _signIn(
      _profileFromPatientJson(patient),
      accessToken: res['accessToken'] as String?,
      refreshToken: res['refreshToken'] as String?,
    );
  }

  Future<void> continueAsGuest() async {
    _user = null;
    _guest = true;
    resumeRoute = null;
    await _prefs.remove(_kUser);
    await _prefs.setBool(_kGuest, true);
    notifyListeners();
  }

  /// Returns an error message, or null when signed in.
  Future<String?> login(String id, String password) async {
    final loginId = id.trim();
    if (loginId.isEmpty || password.isEmpty) return 'Email or password is incorrect.';
    try {
      final res = await _api.postJson('/api/auth/login', {'loginId': loginId, 'password': password});
      await _signInFromAuthResponse(res);
      return null;
    } on ApiException catch (e) {
      return e.message;
    }
  }

  /// Validates sign-up client-side, then registers against the backend (issuing the OTP
  /// challenge server-side). Returns true when the OTP step should open.
  Future<bool> submitRegistration() async {
    final errors = registration.validate();
    registration.errors = errors;
    if (errors.isNotEmpty) {
      notifyListeners();
      return false;
    }
    try {
      final res = await _api.postJson('/api/auth/register', {
        'fullName': registration.name.trim(),
        'email': registration.email.trim(),
        'mobile': registration.mobile.replaceAll(RegExp(r'\D'), ''),
        'password': registration.password,
        'agreeToTerms': registration.agree,
      });
      _pendingPatientId = res['patientId'] as String?;
      _pendingPurpose = 'REGISTER';
      otpVia = OtpVia.register;
      otpTarget = res['otpTarget'] as String? ?? registration.email.trim();
      notifyListeners();
      return true;
    } on ApiException catch (e) {
      // The backend doesn't report which field a conflict/validation error belongs to
      // (`{status, error, message, ...}`, no per-field breakdown), so it's surfaced under
      // the email field, matching where a duplicate-account conflict is most likely to be.
      registration.errors = {'email': e.message};
      notifyListeners();
      return false;
    }
  }

  /// Returns an error message, or null once the OTP challenge was issued and the OTP
  /// screen should open.
  Future<String?> startOtpLogin(String loginId) async {
    final trimmed = loginId.trim();
    if (trimmed.isEmpty) return 'Enter your email or mobile to get a code.';
    try {
      final res = await _api.postJson('/api/auth/login/otp', {'loginId': trimmed});
      _pendingPatientId = res['patientId'] as String?;
      _pendingPurpose = 'LOGIN';
      otpVia = OtpVia.login;
      otpTarget = res['otpTarget'] as String? ?? trimmed;
      notifyListeners();
      return null;
    } on ApiException catch (e) {
      return e.message;
    }
  }

  /// Returns an error message, or null once verified and signed in.
  Future<String?> verifyOtp(String code) async {
    if (!RegExp(r'^\d{6}$').hasMatch(code)) return 'Enter the 6-digit code we sent you.';
    final patientId = _pendingPatientId;
    if (patientId == null) return 'This code has expired. Please start again.';
    try {
      final res = await _api.postJson('/api/auth/otp/verify', {
        'patientId': patientId,
        'purpose': _pendingPurpose,
        'otp': code,
      });
      await _signInFromAuthResponse(res);
      _pendingPatientId = null;
      registration
        ..name = ''
        ..email = ''
        ..mobile = ''
        ..password = ''
        ..agree = false
        ..errors = {};
      return null;
    } on ApiException catch (e) {
      return e.message;
    }
  }

  /// Returns an error message, or null once a fresh code was sent.
  Future<String?> resendOtp() async {
    final patientId = _pendingPatientId;
    if (patientId == null) return 'This code has expired. Please start again.';
    try {
      await _api.postNoContent('/api/auth/otp/resend', {'patientId': patientId, 'purpose': _pendingPurpose});
      return null;
    } on ApiException catch (e) {
      return e.message;
    }
  }

  Future<void> updateProfile({required String name, required String email}) async {
    if (_user == null) return;
    await _signIn(_user!.copyWith(name: name.trim(), email: email.trim()));
  }

  Future<void> logout() async {
    final token = _accessToken;
    if (token != null) {
      // Best-effort: denylists the access token + revokes refresh tokens server-side
      // (see Doctrip-backend's RevokedToken/RefreshToken handling). A local logout should
      // still succeed even if this call fails (already-expired token, offline, etc.).
      try {
        await _api.postNoContent('/api/auth/logout', const {}, bearerToken: token);
      } catch (_) {}
    }
    _user = null;
    _guest = false;
    _accessToken = null;
    _refreshToken = null;
    resumeRoute = null;
    await _prefs.remove(_kUser);
    await _prefs.remove(_kAccessToken);
    await _prefs.remove(_kRefreshToken);
    await _prefs.setBool(_kGuest, false);
    notifyListeners();
  }

  /// No account-deletion endpoint exists on the backend yet — this only clears the local
  /// session, same as `logout()`, until one is added.
  Future<void> deleteAccount() async {
    await logout();
  }

  void touch() => notifyListeners();
}
