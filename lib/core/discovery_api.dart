import '../data/models.dart';
import 'api_client.dart';

/// Story 2's public discovery API (`/api/public/**`) — treatments, hospitals, doctors and a
/// doctor's real published availability. No auth required; anyone can browse.
class DiscoveryApi {
  const DiscoveryApi({ApiClient? api}) : _api = api ?? const ApiClient();

  final ApiClient _api;

  int? _priceOf(dynamic v) => v == null ? null : (v is num ? v.round() : int.tryParse(v.toString()));

  Treatment _treatment(Map<String, dynamic> j) => Treatment(
    key: '${j['id']}',
    name: j['name'] as String? ?? '',
    department: j['department'] as String? ?? '',
    price: _priceOf(j['price']) ?? 0,
    stay: j['typicalStay'] as String? ?? '',
    blurb: j['description'] as String? ?? '',
    hospitalId: j['hospitalId'] == null ? null : '${j['hospitalId']}',
    hospitalName: j['hospitalName'] as String?,
  );

  Set<String> _accreditations(String? raw) =>
      raw == null || raw.trim().isEmpty ? const {} : raw.split(RegExp(r'[,/]')).map((s) => s.trim()).where((s) => s.isNotEmpty).toSet();

  Hospital _hospital(Map<String, dynamic> j) => Hospital(
    id: '${j['id']}',
    name: j['name'] as String? ?? '',
    type: j['type'] as String? ?? 'Multi-speciality Hospital',
    city: j['city'] as String? ?? '',
    rating: (j['rating'] as num?)?.toDouble() ?? 0,
    reviewCount: (j['reviewCount'] as num?)?.toInt() ?? 0,
    about: j['description'] as String? ?? '',
    accreditations: _accreditations(j['accreditation'] as String?),
    languages: j['languages'] as String? ?? '',
  );

  Doctor _doctor(Map<String, dynamic> j) => Doctor(
    id: '${j['id']}',
    name: j['name'] as String? ?? '',
    about: j['description'] as String? ?? '',
    department: j['department'] as String? ?? '',
    specialty: j['specialty'] as String? ?? '',
    years: (j['experienceYears'] as num?)?.toInt() ?? 0,
    rating: (j['rating'] as num?)?.toDouble() ?? 0,
    reviewCount: (j['reviewCount'] as num?)?.toInt() ?? 0,
    languages: (j['languages'] as String? ?? '').split(',').map((s) => s.trim()).where((s) => s.isNotEmpty).toList(),
    hospitalId: j['hospitalId'] == null ? '' : '${j['hospitalId']}',
    hospitalName: j['hospitalName'] as String? ?? '',
  );

  DoctorSlot _slot(Map<String, dynamic> j) => DoctorSlot(
    id: j['id'] as String,
    date: DateTime.parse(j['slotDate'] as String),
    startTime: j['startTime'] as String,
    endTime: j['endTime'] as String,
    kind: j['kind'] as String?,
  );

  Future<List<Treatment>> treatments() async =>
      (await _api.getJsonList('/api/public/treatment-packages')).cast<Map<String, dynamic>>().map(_treatment).toList();

  Future<Treatment?> treatment(String id) async {
    try {
      return _treatment(await _api.getJson('/api/public/treatment-packages/$id'));
    } on ApiException {
      return null;
    }
  }

  Future<List<Hospital>> hospitals() async =>
      (await _api.getJsonList('/api/public/hospitals')).cast<Map<String, dynamic>>().map(_hospital).toList();

  Future<Hospital?> hospital(String id) async {
    try {
      return _hospital(await _api.getJson('/api/public/hospitals/$id'));
    } on ApiException {
      return null;
    }
  }

  Future<List<Doctor>> doctors({String? name}) async {
    final path = name == null || name.isEmpty ? '/api/public/doctors' : '/api/public/doctors?name=${Uri.encodeQueryComponent(name)}';
    return (await _api.getJsonList(path)).cast<Map<String, dynamic>>().map(_doctor).toList();
  }

  Future<Doctor?> doctor(String id) async {
    try {
      return _doctor(await _api.getJson('/api/public/doctors/$id'));
    } on ApiException {
      return null;
    }
  }

  Future<List<DoctorSlot>> availability(String doctorId) async =>
      (await _api.getJsonList('/api/public/doctors/$doctorId/availability')).cast<Map<String, dynamic>>().map(_slot).toList();
}
