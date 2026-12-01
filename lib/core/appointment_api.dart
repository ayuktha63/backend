import '../data/models.dart';
import 'api_client.dart';

/// One submission of the booking flow — everything `AppointmentRequestCreateRequest` needs.
class AppointmentSubmission {
  const AppointmentSubmission({
    required this.discoveryHospitalId,
    required this.department,
    this.requestedDoctorName,
    required this.requestedDate,
    required this.healthcareRequirement,
    this.additionalInfo,
    this.patientCountry,
    this.patientAge,
    this.requiredDocuments = const [],
  });

  final String discoveryHospitalId;
  final String department;
  final String? requestedDoctorName;

  /// The picked real slot's start — its date and time-of-day become `requestedDate`/`requestedTime`.
  final DateTime requestedDate;
  final String healthcareRequirement;
  final String? additionalInfo;
  final String? patientCountry;
  final int? patientAge;
  final List<String> requiredDocuments;

  Map<String, dynamic> toJson() => {
    'discoveryHospitalId': int.parse(discoveryHospitalId),
    'department': department,
    if (requestedDoctorName != null) 'requestedDoctorName': requestedDoctorName,
    'requestedDate':
        '${requestedDate.year.toString().padLeft(4, '0')}-${requestedDate.month.toString().padLeft(2, '0')}-${requestedDate.day.toString().padLeft(2, '0')}',
    'requestedTime':
        '${requestedDate.hour.toString().padLeft(2, '0')}:${requestedDate.minute.toString().padLeft(2, '0')}:00',
    'healthcareRequirement': healthcareRequirement,
    if (additionalInfo != null && additionalInfo!.isNotEmpty) 'additionalInfo': additionalInfo,
    if (patientCountry != null && patientCountry!.isNotEmpty) 'patientCountry': patientCountry,
    if (patientAge != null) 'patientAge': patientAge,
    if (requiredDocuments.isNotEmpty) 'requiredDocuments': requiredDocuments,
  };
}

/// `/api/patient/appointment-requests` — the real, unified lifecycle
/// (REQUESTED → DOCTOR_COORDINATION → DOCTOR_SELECTED → CONFIRMED | CANCELLED | ESCALATED),
/// the same one `Doctrip-frontend`'s `patient-appointments.service.ts` already talks to.
class AppointmentApi {
  const AppointmentApi({ApiClient? api}) : _api = api ?? const ApiClient();

  final ApiClient _api;

  DateTime _dateTime(String? date, String? time) {
    if (date == null) return DateTime.now();
    final d = DateTime.parse(date);
    if (time == null) return d;
    final parts = time.split(':');
    return DateTime(d.year, d.month, d.day, int.parse(parts[0]), int.parse(parts[1]));
  }

  Booking _fromDetail(Map<String, dynamic> j) => Booking(
    id: j['id'] as String,
    requestCode: j['requestCode'] as String? ?? '',
    hospitalId: j['hospitalId'] as String?,
    hospitalName: j['hospitalName'] as String? ?? '',
    department: j['department'] as String? ?? '',
    requestedDoctorName: j['requestedDoctorName'] as String?,
    requestedDate: _dateTime(j['requestedDate'] as String?, j['requestedTime'] as String?),
    healthcareRequirement: j['healthcareRequirement'] as String? ?? '',
    additionalInfo: j['additionalInfo'] as String?,
    patientCountry: j['patientCountry'] as String?,
    patientAge: (j['patientAge'] as num?)?.toInt(),
    status: requestStatusFromJson(j['status'] as String? ?? 'REQUESTED'),
    securedDoctorName: j['securedDoctorName'] as String?,
    securedDate: j['securedDate'] == null ? null : _dateTime(j['securedDate'] as String?, j['securedTime'] as String?),
    adminSlaBreached: j['adminSlaBreached'] as bool? ?? false,
  );

  Booking _fromSummary(Map<String, dynamic> j) => Booking(
    id: j['id'] as String,
    requestCode: j['requestCode'] as String? ?? '',
    hospitalId: null,
    hospitalName: j['hospitalName'] as String? ?? '',
    department: j['department'] as String? ?? '',
    requestedDoctorName: j['requestedDoctorName'] as String?,
    requestedDate: _dateTime(j['requestedDate'] as String?, j['requestedTime'] as String?),
    healthcareRequirement: '',
    patientCountry: j['patientCountry'] as String?,
    status: requestStatusFromJson(j['status'] as String? ?? 'REQUESTED'),
    securedDoctorName: j['securedDoctorName'] as String?,
    securedDate: j['securedDate'] == null ? null : _dateTime(j['securedDate'] as String?, j['securedTime'] as String?),
    adminSlaBreached: j['adminSlaBreached'] as bool? ?? false,
  );

  Future<Booking> create(AppointmentSubmission submission, {required String bearerToken}) async =>
      _fromDetail(await _api.postJson('/api/patient/appointment-requests', submission.toJson(), bearerToken: bearerToken));

  Future<List<Booking>> list({required String bearerToken}) async => (await _api.getJsonList(
    '/api/patient/appointment-requests',
    bearerToken: bearerToken,
  )).cast<Map<String, dynamic>>().map(_fromSummary).toList();

  Future<Booking> get(String id, {required String bearerToken}) async =>
      _fromDetail(await _api.getJson('/api/patient/appointment-requests/$id', bearerToken: bearerToken));

  Future<List<BookingLogEntry>> log(String id, {required String bearerToken}) async =>
      (await _api.getJsonList('/api/patient/appointment-requests/$id/log', bearerToken: bearerToken))
          .cast<Map<String, dynamic>>()
          .map((j) => BookingLogEntry(j['title'] as String? ?? '', j['body'] as String? ?? '', j['time'] as String? ?? ''))
          .toList();

  Future<Booking> cancel(String id, {required String bearerToken}) async =>
      _fromDetail(await _api.postJson('/api/patient/appointment-requests/$id/cancel', const {}, bearerToken: bearerToken));

  Future<Booking> confirm(String id, {required String bearerToken}) async =>
      _fromDetail(await _api.postJson('/api/patient/appointment-requests/$id/confirm', const {}, bearerToken: bearerToken));
}
