import 'package:flutter/foundation.dart';

import '../core/config.dart';
import '../core/format.dart';
import '../data/catalog.dart';
import '../data/models.dart';

typedef NowFn = DateTime Function();

enum DoctorSort { rating, experience }

const _emptyHospital = Hospital(
  id: '',
  name: '',
  type: '',
  city: '',
  rating: 0,
  reviewCount: 0,
  about: '',
  accreditations: {},
  languages: '',
);

/// The booking being assembled: treatment → hospital/department → consultant → the consultant's
/// real published slot → patient details → review. Nothing reaches the hospital until
/// [BookingsController.submit]. Slot picking is real: [chooseDoctor] fetches the doctor's actual
/// `GET /api/public/doctors/{id}/availability` list — there is no generic day/time grid any more.
class BookingDraft extends ChangeNotifier {
  BookingDraft({required this.catalog, NowFn? now}) : _now = now ?? DateTime.now;

  final Catalog catalog;
  final NowFn _now;
  DateTime now() => _now();

  String? hospitalId;
  String? treatmentKey;

  /// Department filter; empty means all departments.
  String department = '';
  String? doctorId;

  /// The chosen doctor's real availability, fetched fresh each time [chooseDoctor] runs.
  List<DoctorSlot> slots = [];
  bool loadingSlots = false;
  String? slotsError;
  DoctorSlot? selectedSlot;

  ConsultType consultType = ConsultType.inPerson;
  DoctorSort sort = DoctorSort.rating;

  PatientDetails patient = const PatientDetails();
  Map<String, String> patientErrors = {};
  final List<DocFile> files = [];
  bool confirmed = false;
  bool priceOpen = false;

  Hospital get hospital => catalog.hospital(hospitalId) ?? (catalog.hospitals.isNotEmpty ? catalog.hospitals.first : _emptyHospital);
  Treatment? get treatment => catalog.treatment(treatmentKey);
  Doctor? get doctor => catalog.doctor(doctorId);
  String get treatmentName => treatment?.name ?? '${department.isEmpty ? 'Specialist' : department} consultation';

  DateTime? get appointment => selectedSlot?.start;
  String get appointmentLabel => appointment == null ? 'Choose a slot' : Fmt.dateTime(appointment!);

  DateTime get today {
    final n = now();
    return DateTime(n.year, n.month, n.day);
  }

  // ── Slot picking ─────────────────────────────────────────────────────────
  /// Picking a consultant fetches their real, hospital-admin-published availability.
  Future<void> chooseDoctor(String id) async {
    final d = catalog.doctor(id);
    if (d == null) return;
    doctorId = id;
    selectedSlot = null;
    slots = [];
    slotsError = null;
    loadingSlots = true;
    notifyListeners();
    try {
      final fetched = await catalog.availability(id);
      slots = fetched;
      selectedSlot = fetched.isEmpty ? null : fetched.first;
    } catch (_) {
      slotsError = 'Could not load this consultant’s open slots. Try again.';
    } finally {
      loadingSlots = false;
      notifyListeners();
    }
  }

  void selectSlot(DoctorSlot s) {
    selectedSlot = s;
    notifyListeners();
  }

  void setConsultType(ConsultType type) {
    consultType = type;
    notifyListeners();
  }

  bool get consultReady => true;

  // ── Context ───────────────────────────────────────────────────────────────
  void pickTreatment(String key) {
    final t = catalog.treatment(key);
    if (t == null) return;
    treatmentKey = key;
    department = t.department;
    if (t.hospitalId != null) hospitalId = t.hospitalId;
    doctorId = null;
    notifyListeners();
  }

  void pickSpecialty(String name) {
    treatmentKey = null;
    department = name;
    doctorId = null;
    notifyListeners();
  }

  /// Begin choosing a consultant at [id], keeping the treatment context only
  /// when that hospital offers it.
  void startAtHospital(String id, {bool clearDoctor = true}) {
    hospitalId = id;
    if (treatmentKey != null && catalog.treatment(treatmentKey)?.hospitalId != id) treatmentKey = null;
    if (department.isNotEmpty && !catalog.doctorsAt(id).any((d) => d.department == department)) department = '';
    if (clearDoctor) doctorId = null;
    notifyListeners();
  }

  /// A plain consultation with no treatment or department preselected.
  void startConsultation(String id) {
    hospitalId = id;
    treatmentKey = null;
    department = '';
    doctorId = null;
    notifyListeners();
  }

  /// Arriving from a doctor's profile keeps them as the preference.
  void bookDoctor(Doctor d) {
    hospitalId = d.hospitalId;
    department = d.department;
    if (treatment != null && treatment!.department != d.department) treatmentKey = null;
    chooseDoctor(d.id);
  }

  void setDepartment(String dept) {
    department = dept;
    if (dept.isNotEmpty && doctor != null && doctor!.department != dept) doctorId = null;
    notifyListeners();
  }

  void setSort(DoctorSort s) {
    sort = s;
    notifyListeners();
  }

  List<String> get hospitalDepartments {
    final seen = <String>[];
    for (final d in catalog.doctorsAt(hospitalId ?? '')) {
      if (!seen.contains(d.department)) seen.add(d.department);
    }
    return seen;
  }

  List<Doctor> get listedDoctors {
    final list = catalog.doctorsAt(hospitalId ?? '').where((d) => department.isEmpty || d.department == department).toList();
    list.sort((a, b) => sort == DoctorSort.experience ? b.years.compareTo(a.years) : b.rating.compareTo(a.rating));
    return list;
  }

  // ── Patient + documents ─────────────────────────────────────────────────
  void updatePatient(PatientDetails p, {String? clearError}) {
    patient = p;
    if (clearError != null && patientErrors.containsKey(clearError)) {
      patientErrors = Map.of(patientErrors)..remove(clearError);
    }
    notifyListeners();
  }

  void prefillPatientName(String name) {
    if (patient.name.isEmpty && name.isNotEmpty) patient = patient.copyWith(name: name);
  }

  bool validatePatient() {
    final e = <String, String>{};
    if (patient.name.trim().isEmpty) e['name'] = 'Enter the patient name as printed on the passport.';
    final age = int.tryParse(patient.age.trim());
    if (age == null || age <= 0 || age > 120) e['age'] = 'Enter the age in years.';
    patientErrors = e;
    notifyListeners();
    return e.isEmpty;
  }

  void addFile(DocFile f) {
    files.add(f);
    notifyListeners();
  }

  void removeFileAt(int i) {
    if (i < 0 || i >= files.length) return;
    files.removeAt(i);
    notifyListeners();
  }

  // ── Review ────────────────────────────────────────────────────────────────
  void toggleConfirm() {
    confirmed = !confirmed;
    notifyListeners();
  }

  void togglePrice() {
    priceOpen = !priceOpen;
    notifyListeners();
  }

  List<BookingItem> get items => [
    if (treatment != null)
      BookingItem(
        label: 'Treatment',
        title: treatment!.name,
        subtitle: '${hospital.name}, ${hospital.city.split(',').first}',
        amount: treatment!.price,
      ),
    BookingItem(
      label: 'Consultation',
      title: doctor?.name ?? 'Consultant to be assigned',
      subtitle: appointmentLabel,
      amount: AppConfig.consultationFee,
    ),
  ];

  int get total => items.fold(0, (a, i) => a + i.amount);

  /// After a request is sent, the next booking starts from a clean review step.
  void clearAfterSubmit() {
    confirmed = false;
    priceOpen = false;
    files.clear();
    patient = patient.copyWith(notes: '');
    doctorId = null;
    selectedSlot = null;
    slots = [];
    notifyListeners();
  }

  /// "Start a new booking" from a cancelled request: same hospital/department, fresh slot.
  void restartFrom(Booking b) {
    if (b.hospitalId != null) hospitalId = b.hospitalId;
    department = b.department;
    treatmentKey = null;
    confirmed = false;
    final name = b.requestedDoctorName;
    final d = name == null ? null : catalog.doctorByName(name);
    if (d != null) {
      chooseDoctor(d.id);
    } else {
      doctorId = null;
      notifyListeners();
    }
  }

  /// Guest abandons the draft.
  void discard() {
    confirmed = false;
    priceOpen = false;
    files.clear();
    patientErrors = {};
    notifyListeners();
  }
}
