/// Build-time switches carried over from the prototype's component props.
///
/// Override at build time, e.g.
/// `flutter run --dart-define=PHASE2=true --dart-define=DEMO=false`.
abstract final class AppConfig {
  /// Phase 2 features: Compare Hospitals, Travel & Visa tiles, video consultation.
  static const phase2Enabled = bool.fromEnvironment('PHASE2', defaultValue: false);

  /// Forces guest browsing regardless of session.
  static const guestMode = bool.fromEnvironment('GUEST', defaultValue: false);

  /// Shows demo helpers (simulate hold expiry, show payment failure, OTP hint).
  /// The backend is mocked, so these stay on until a real API is wired in.
  static const demoMode = bool.fromEnvironment('DEMO', defaultValue: true);

  /// The hospital holds a confirmed slot this long while the patient pays.
  static const holdDuration = Duration(hours: 4);

  /// Hospitals need a day's notice to prepare.
  static const leadTime = Duration(hours: 24);

  /// How many days ahead the slot picker offers.
  static const bookingWindowDays = 14;

  static const consultationFee = 1000;
}
