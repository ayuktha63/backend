import 'package:flutter/foundation.dart';

import '../core/api_client.dart';
import '../core/appointment_api.dart';
import '../data/models.dart';
import 'booking_draft.dart';
import 'session_controller.dart';

/// The real patient appointment-request lifecycle
/// (REQUESTED → DOCTOR_COORDINATION → DOCTOR_SELECTED → CONFIRMED | CANCELLED | ESCALATED),
/// backed entirely by `Doctrip-backend`'s `/api/patient/appointment-requests` — no simulation,
/// no timers, no payment step. Patient Confirmation is the terminal "lock it in" action.
class BookingsController extends ChangeNotifier {
  BookingsController({required this.session, AppointmentApi? api}) : _api = api ?? const AppointmentApi();

  final SessionController session;
  final AppointmentApi _api;

  List<Booking> _bookings = [];
  bool loading = false;
  String? error;

  List<Booking> get all => List.unmodifiable(_bookings);

  Booking? byId(String? id) {
    for (final b in _bookings) {
      if (b.id == id) return b;
    }
    return null;
  }

  String? get _token => session.accessToken;

  List<Booking> inTab(String tab) {
    final list = _bookings.where((b) {
      switch (tab) {
        case 'Completed':
          return b.status == RequestStatus.confirmed;
        case 'Cancelled':
          return b.isCancelled;
        default:
          return b.inProgress || b.awaitingConfirmation;
      }
    }).toList();
    list.sort((a, b) => tab == 'Upcoming' ? a.appointment.compareTo(b.appointment) : b.appointment.compareTo(a.appointment));
    return list;
  }

  /// Loads (or refreshes) "My appointments" from the backend. No-ops without a session.
  Future<void> load() async {
    final token = _token;
    if (token == null) return;
    loading = true;
    error = null;
    notifyListeners();
    try {
      _bookings = await _api.list(bearerToken: token);
    } on ApiException catch (e) {
      error = e.message;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  /// Submits the assembled [draft] as a real appointment request. Throws [ApiException] on
  /// failure so the summary screen can surface the backend's message.
  Future<Booking> submit(BookingDraft draft) async {
    final token = _token;
    if (token == null) throw ApiException(401, 'Please log in to send a booking request.');
    final slot = draft.selectedSlot;
    if (slot == null) throw ApiException(0, 'Choose a slot before sending the request.');
    final submission = AppointmentSubmission(
      discoveryHospitalId: draft.hospital.id,
      department: draft.department.isEmpty ? (draft.doctor?.department ?? '') : draft.department,
      requestedDoctorName: draft.doctor?.name,
      requestedDate: slot.start,
      healthcareRequirement: draft.treatment?.name ?? draft.treatmentName,
      additionalInfo: draft.patient.notes.trim().isEmpty ? null : draft.patient.notes.trim(),
      patientCountry: draft.patient.country.trim().isEmpty ? null : draft.patient.country.trim(),
      patientAge: int.tryParse(draft.patient.age.trim()),
      requiredDocuments: draft.files.map((f) => f.name).toList(),
    );
    final booking = await _api.create(submission, bearerToken: token);
    _bookings = [booking, ..._bookings];
    notifyListeners();
    return booking;
  }

  /// Loads the coordination log for one request on demand (the detail/status screens call this,
  /// not `load()`, since the list endpoint doesn't include it).
  Future<List<BookingLogEntry>> loadLog(String id) async {
    final token = _token;
    if (token == null) return const [];
    final entries = await _api.log(id, bearerToken: token);
    final b = byId(id);
    if (b != null) {
      b.log = entries;
      notifyListeners();
    }
    return entries;
  }

  Future<void> refreshOne(String id) async {
    final token = _token;
    if (token == null) return;
    final fresh = await _api.get(id, bearerToken: token);
    _replace(fresh);
  }

  Future<void> cancel(String id) async {
    final token = _token;
    if (token == null) return;
    final fresh = await _api.cancel(id, bearerToken: token);
    _replace(fresh);
  }

  /// Patient Confirmation — the only "lock it in" action in this system; there is no payment
  /// gateway anywhere. Only valid once a doctor/slot has been secured (DOCTOR_SELECTED).
  Future<void> confirm(String id) async {
    final token = _token;
    if (token == null) return;
    final fresh = await _api.confirm(id, bearerToken: token);
    _replace(fresh);
  }

  void _replace(Booking fresh) {
    final i = _bookings.indexWhere((b) => b.id == fresh.id);
    if (i == -1) {
      _bookings = [fresh, ..._bookings];
    } else {
      _bookings = List.of(_bookings)..[i] = fresh;
    }
    notifyListeners();
  }
}
