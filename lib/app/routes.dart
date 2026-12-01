abstract final class Routes {
  static const onboarding = '/welcome';
  static const auth = '/auth';
  static const otp = '/auth/otp';
  static const home = '/home';
  static const search = '/search';
  static const notifications = '/notifications';
  static const treatments = '/treatments';
  static const hospitals = '/hospitals';
  static const hospital = '/hospital';
  static const doctor = '/doctor';
  static const pickDoctor = '/book/doctor';
  static const pickTime = '/book/time';
  static const details = '/book/details';
  static const summary = '/book/summary';
  static const bookingStatus = '/booking/status';
  static const bookings = '/bookings';
  static const bookingDetail = '/booking';
  static const support = '/support';
  static const profile = '/profile';
}

/// Hospitals list, optionally narrowed to a treatment or specialty.
class HospitalsArgs {
  const HospitalsArgs({this.treatmentKey, this.department});
  final String? treatmentKey;
  final String? department;

  @override
  bool operator ==(Object other) => other is HospitalsArgs && other.treatmentKey == treatmentKey && other.department == department;

  @override
  int get hashCode => Object.hash(treatmentKey, department);
}

class HospitalArgs {
  const HospitalArgs(this.id, {this.tab = 'Overview'});
  final String id;
  final String tab;

  @override
  bool operator ==(Object other) => other is HospitalArgs && other.id == id && other.tab == tab;

  @override
  int get hashCode => Object.hash(id, tab);
}
