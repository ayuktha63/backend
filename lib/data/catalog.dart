import 'package:flutter/widgets.dart';

import '../core/discovery_api.dart';
import '../core/format.dart';
import 'models.dart';

/// Real discovery data (treatments, hospitals, doctors) loaded from `Doctrip-backend`'s
/// `/api/public/**` endpoints. Department iconography has no backend equivalent and stays
/// static — everything else that used to be a hardcoded "seed catalogue" is now fetched once at
/// launch and cached here for the discovery screens to read.
class Catalog extends ChangeNotifier {
  Catalog({DiscoveryApi? api}) : _api = api ?? const DiscoveryApi();

  final DiscoveryApi _api;

  List<Treatment> _treatments = [];
  List<Hospital> _hospitals = [];
  List<Doctor> _doctors = [];
  bool loaded = false;
  bool loading = false;
  String? error;

  List<Treatment> get treatments => _treatments;
  List<Hospital> get hospitals => _hospitals;
  List<Doctor> get doctors => _doctors;

  static const featuredHospitalId = '';

  Future<void> load() async {
    loading = true;
    error = null;
    notifyListeners();
    try {
      final results = await Future.wait([_api.treatments(), _api.hospitals(), _api.doctors()]);
      _treatments = results[0] as List<Treatment>;
      _hospitals = results[1] as List<Hospital>;
      _doctors = results[2] as List<Doctor>;
      loaded = true;
    } catch (e) {
      error = e is Exception ? e.toString() : 'Could not load treatments, hospitals and doctors.';
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> reload() => load();

  Future<List<DoctorSlot>> availability(String doctorId) => _api.availability(doctorId);

  // Department iconography — medical line glyphs on a 24px grid, one stroke weight.
  static const specialties = <Specialty>[
    Specialty(
      'Cardiology',
      Color(0xFFFBECEA),
      Color(0xFFB42318),
      'M12 20.2S3.6 14.7 3.6 9.1a4.7 4.7 0 0 1 8.4-2.9 4.7 4.7 0 0 1 8.4 2.9c0 5.6-8.4 11.1-8.4 11.1z M4.7 10.9h3.2l1.5-2.7 2.2 4.8 1.5-3 1 .9h5.2',
    ),
    Specialty(
      'Oncology',
      Color(0xFFF0EAFB),
      Color(0xFF6D28D9),
      'M12 3.6a8.4 8.4 0 1 0 0 16.8 8.4 8.4 0 0 0 0-16.8z M12 8.9a3.1 3.1 0 1 0 0 6.2 3.1 3.1 0 0 0 0-6.2z M12 1.6v3 M12 19.4v3 M1.6 12h3 M19.4 12h3',
    ),
    Specialty(
      'Orthopedics',
      Color(0xFFE7EFFC),
      Color(0xFF0F62D6),
      'M12 2.8v18.4 M8.8 4.6h6.4 M8.2 8.4h7.6 M8.2 12.2h7.6 M8.8 16h6.4 M9.6 19.4h4.8',
    ),
    Specialty(
      'Neurology',
      Color(0xFFEEF0FE),
      Color(0xFF4F46E5),
      'M12 4.4C10.6 3.2 8 3.4 6.6 5c-.7.8-1 1.7-.8 2.6C3.9 8.2 3.1 10 4 11.4c-1.1 1.1-1 3 .5 3.9-.1 2 1.6 3.7 3.6 3.5H12Z M12 4.4C13.4 3.2 16 3.4 17.4 5c.7.8 1 1.7.8 2.6 1.9.6 2.7 2.4 1.8 3.8 1.1 1.1 1 3-.5 3.9.1 2-1.6 3.7-3.6 3.5H12Z M12 4.4v14.5 M12 18.9v1.9 M8.6 8.1c1.3.3 2 1.5 1.8 2.8 M15.4 8.1c-1.3.3-2 1.5-1.8 2.8 M6.9 13c1.5-.1 2.7.9 2.9 2.3 M17.1 13c-1.5-.1-2.7.9-2.9 2.3',
    ),
    Specialty(
      'IVF & Fertility',
      Color(0xFFFDECF3),
      Color(0xFFDB2777),
      'M14.8 8a5.9 5.9 0 1 0 0 11.8 5.9 5.9 0 0 0 0-11.8z M14.8 11.5a2.4 2.4 0 1 0 0 4.8 2.4 2.4 0 0 0 0-4.8z M7.2 4.6a1.8 1.8 0 1 0 0 3.6 1.8 1.8 0 0 0 0-3.6z M5.5 5.2C4.3 4 3 4.3 2.6 5.3c-.4 1 .5 1.9 1.4 1.5',
    ),
    Specialty(
      'Gastroenterology',
      Color(0xFFFEF3E2),
      Color(0xFFD97706),
      'M11.4 2.8v3.4 M11.4 6.2c-3.3.5-5.6 3.1-5.6 6.4a6 6 0 0 0 6 6c3.2 0 5.6-2.1 6-5.1.3-2.5-.8-4.7-2.9-5.9-.8-.5-1.4-1-1.5-1.4 M9.3 10.6c1.5 1.7 3.4 2.6 5.7 2.6 M9.9 14.4c1.4 1.1 3 1.6 4.9 1.6',
    ),
    Specialty(
      'Cosmetic Surgery',
      Color(0xFFE6F6F6),
      Color(0xFF0D9488),
      'M16.6 20.9v-2.3c0-1.2.5-2.3 1.4-3.1A7.9 7.9 0 0 0 12.4 3.2 7.9 7.9 0 0 0 4.8 9.5l-1.4 3.3a.7.7 0 0 0 .6 1h1.7v2.4a2.4 2.4 0 0 0 2.4 2.4h1.4v2.3 M9.5 9.9h.02 M14.6 9.9h.02',
    ),
    Specialty(
      'Dental Care',
      Color(0xFFE4F2FB),
      Color(0xFF0284C7),
      'M12 3.8c-1.9 0-2.4-.9-4.1-.9-2 0-3.2 1.8-3.2 4.4 0 2.5.9 3.5 1.6 6 .4 2.2.5 4.8 2.1 4.8s1.5-3.4 2.5-5.3c.4-.9 2.2-.9 2.6 0 1 1.9 1 5.3 2.5 5.3s1.7-2.6 2.1-4.8c.7-2.5 1.6-3.5 1.6-6 0-2.6-1.2-4.4-3.2-4.4-1.7 0-2.2.9-4.1.9z',
    ),
    Specialty(
      'Eye Care',
      Color(0xFFE6F4EC),
      Color(0xFF0E7C4A),
      'M2.6 12s3.6-6.6 9.4-6.6S21.4 12 21.4 12s-3.6 6.6-9.4 6.6S2.6 12 2.6 12z M12 9.1a2.9 2.9 0 1 0 0 5.8 2.9 2.9 0 0 0 0-5.8z',
    ),
  ];

  static const fallbackGlyph = Specialty('', Color(0xFFEDF1F7), Color(0xFF4E5A6B), 'M12 3.4v17.2 M3.4 12h17.2');
  static const hospitalGlyph = Specialty(
    '',
    Color(0xFFE7EFFC),
    Color(0xFF0F62D6),
    'M4.4 20.8V7.2a2 2 0 0 1 2-2h11.2a2 2 0 0 1 2 2v13.6 M2.4 20.8h19.2 M12 8.4v5.2M9.4 11h5.2',
  );
  static const doctorGlyph = Specialty(
    '',
    Color(0xFFE3F2F1),
    Color(0xFF0D726D),
    'M12 4.4a3.6 3.6 0 1 0 0 7.2 3.6 3.6 0 0 0 0-7.2z M4.6 20.4a7.4 7.4 0 0 1 14.8 0',
  );

  // ── Lookups (over the cached lists) ─────────────────────────────────────────
  Treatment? treatment(String? key) => key == null ? null : _firstOrNull(_treatments.where((t) => t.key == key));
  Hospital? hospital(String? id) => id == null ? null : _firstOrNull(_hospitals.where((h) => h.id == id));
  Doctor? doctor(String? id) => id == null ? null : _firstOrNull(_doctors.where((d) => d.id == id));
  Doctor? doctorByName(String name) => _firstOrNull(_doctors.where((d) => d.name == name));
  List<Doctor> doctorsAt(String hospitalId) => _doctors.where((d) => d.hospitalId == hospitalId).toList();
  List<Treatment> treatmentsAt(String hospitalId) => _treatments.where((t) => t.hospitalId == hospitalId).toList();

  int priceFromForHospital(String hospitalId) {
    final prices = treatmentsAt(hospitalId).map((t) => t.price).toList();
    return prices.isEmpty ? 0 : prices.reduce((a, b) => a < b ? a : b);
  }

  static Specialty glyphFor(String department) => _firstOrNull(specialties.where((s) => s.name == department)) ?? fallbackGlyph;

  List<Hospital> hospitalsOffering({String? treatmentKey, String? department}) => _hospitals.where((h) {
    if (treatmentKey != null) {
      final t = treatment(treatmentKey);
      if (t?.hospitalId != h.id) return false;
    }
    if (department != null && !doctorsAt(h.id).any((d) => d.department == department)) return false;
    return true;
  }).toList();

  List<SearchHit> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.length < 2) return const [];
    bool hit(String a, String b) => a.toLowerCase().contains(q) || b.toLowerCase().contains(q);
    return [
      for (final t in _treatments)
        if (hit(t.name, t.department)) SearchHit(SearchKind.treatment, t.key, t.name, '${t.department} · from ${Fmt.money(t.price)}', glyphFor(t.department)),
      for (final h in _hospitals)
        if (hit(h.name, '${h.type} ${h.city} hospitals in ${h.city}')) SearchHit(SearchKind.hospital, h.id, h.name, 'Multi-speciality · ${h.city}', hospitalGlyph),
      for (final d in _doctors)
        if (hit(d.name, '${d.role} ${d.department}')) SearchHit(SearchKind.doctor, d.id, d.name, '${d.role} · ${d.hospitalName}', doctorGlyph),
    ];
  }

  static T? _firstOrNull<T>(Iterable<T> items) => items.isEmpty ? null : items.first;
}

enum SearchKind { treatment, hospital, doctor }

class SearchHit {
  const SearchHit(this.kind, this.id, this.name, this.meta, this.glyph);
  final SearchKind kind;
  final String id;
  final String name;
  final String meta;
  final Specialty glyph;
}
