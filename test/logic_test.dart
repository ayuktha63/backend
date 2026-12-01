import 'package:doctrip/core/format.dart';
import 'package:doctrip/data/catalog.dart';
import 'package:doctrip/data/models.dart';
import 'package:doctrip/state/booking_draft.dart';
import 'package:doctrip/state/session_controller.dart';
import 'package:flutter_test/flutter_test.dart';

/// Monday 14 September 2026, 09:41 — the prototype's "today" was also a Monday at 09:41.
final monday = DateTime(2026, 9, 14, 9, 41);

void main() {
  group('Fmt', () {
    test('money uses Indian digit grouping', () {
      expect(Fmt.money(1000), '₹1,000');
      expect(Fmt.money(18000), '₹18,000');
      expect(Fmt.money(120000), '₹1,20,000');
      expect(Fmt.money(12345678), '₹1,23,45,678');
      expect(Fmt.money(999), '₹999');
    });

    test('countdown drops hours when under one hour', () {
      expect(Fmt.countdown(const Duration(hours: 4)), '4:00:00');
      expect(Fmt.countdown(const Duration(minutes: 4, seconds: 9)), '4:09');
      expect(Fmt.countdown(const Duration(seconds: -3)), '0:00');
    });

    test('slot and date labels', () {
      expect(Fmt.slot(9 * 60), '09:00 AM');
      expect(Fmt.slot(14 * 60), '02:00 PM');
      expect(Fmt.slot(12 * 60), '12:00 PM');
      expect(Fmt.dateTime(DateTime(2024, 5, 21, 10)), '21 May 2024, 10:00 AM');
      expect(Fmt.joinAnd(['Mon', 'Tue', 'Fri']), 'Mon, Tue and Fri');
      expect(Fmt.initials('Dr. Ramesh Nair'), 'RN');
    });
  });

  group('RegistrationForm', () {
    test('validates every field', () {
      final r = RegistrationForm();
      expect(r.validate().keys, containsAll(['name', 'email', 'mobile', 'pw', 'agree']));
      r
        ..name = 'Asha'
        ..email = 'asha@example.com'
        ..mobile = '98765 43210'
        ..password = 'kerala2026'
        ..agree = true;
      expect(r.validate(), isEmpty);
    });

    test('password strength', () {
      final r = RegistrationForm();
      expect((r..password = '').passwordScore, 0);
      expect((r..password = 'abcdefgh').passwordScore, 1);
      expect((r..password = 'abcdefg1').passwordScore, 2);
      expect((r..password = 'abcdefg1!').passwordScore, 3);
    });
  });

  group('BookingDraft against an unloaded catalog', () {
    // These exercise the draft's own logic (patient validation, item totals, review-step
    // bookkeeping) without touching the network — the real treatments/hospitals/doctors/slots
    // now come from `Doctrip-backend` via `DiscoveryApi`/`Catalog.load()`, which is covered by
    // manual end-to-end verification against the running backend instead of a unit test.
    BookingDraft draft() => BookingDraft(catalog: Catalog(), now: () => monday);

    test('patient validation', () {
      final d = draft();
      expect(d.validatePatient(), isFalse);
      expect(d.patientErrors.keys, containsAll(['name', 'age']));
      d.updatePatient(const PatientDetails(name: 'John Mathew', age: '54'));
      expect(d.validatePatient(), isTrue);
    });

    test('items always include a consultation line, even with nothing chosen yet', () {
      final d = draft();
      expect(d.items.map((i) => i.label), ['Consultation']);
      expect(d.doctor, isNull);
      expect(d.appointment, isNull);
      expect(d.appointmentLabel, 'Choose a slot');
    });

    test('an unknown treatment key is ignored', () {
      final d = draft()..pickTreatment('does-not-exist');
      expect(d.treatmentKey, isNull);
    });

    test('clearAfterSubmit resets the review step', () {
      final d = draft()
        ..toggleConfirm()
        ..addFile(const DocFile('MRI.pdf', '2.4 MB'));
      expect(d.confirmed, isTrue);
      expect(d.files, hasLength(1));
      d.clearAfterSubmit();
      expect(d.confirmed, isFalse);
      expect(d.files, isEmpty);
    });
  });

  group('DoctorSlot', () {
    test('parses the backend\'s HH:MM:SS slot shape', () {
      final s = DoctorSlot(id: 'a1', date: DateTime(2026, 9, 21), startTime: '09:30:00', endTime: '10:00:00');
      expect(s.start, DateTime(2026, 9, 21, 9, 30));
      expect(s.timeLabel, '09:30 AM');
    });
  });

  group('requestStatusFromJson', () {
    test('maps every backend lifecycle value', () {
      expect(requestStatusFromJson('REQUESTED'), RequestStatus.requested);
      expect(requestStatusFromJson('DOCTOR_COORDINATION'), RequestStatus.doctorCoordination);
      expect(requestStatusFromJson('DOCTOR_SELECTED'), RequestStatus.doctorSelected);
      expect(requestStatusFromJson('CONFIRMED'), RequestStatus.confirmed);
      expect(requestStatusFromJson('CANCELLED'), RequestStatus.cancelled);
      expect(requestStatusFromJson('ESCALATED'), RequestStatus.escalated);
    });
  });
}
