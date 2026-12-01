import 'package:flutter/widgets.dart';

class Treatment {
  const Treatment({
    required this.key,
    required this.name,
    required this.department,
    required this.price,
    required this.stay,
    required this.blurb,
    this.hospitalId,
    this.hospitalName,
    this.image,
  });

  /// Backend `TreatmentPackage.id`, stringified.
  final String key;
  final String name;
  final String department;
  final int price;
  final String stay;
  final String blurb;
  final String? hospitalId;
  final String? hospitalName;

  /// No photo endpoint exists on the backend yet — always null; screens fall back to the
  /// department glyph.
  final String? image;
}

class Specialty {
  const Specialty(this.name, this.tint, this.accent, this.path);

  final String name;
  final Color tint;
  final Color accent;

  /// SVG path data on a 24px grid, stroked at 1.7.
  final String path;
}

class Doctor {
  const Doctor({
    required this.id,
    required this.name,
    required this.about,
    required this.department,
    required this.specialty,
    required this.years,
    required this.rating,
    required this.reviewCount,
    required this.languages,
    required this.hospitalId,
    required this.hospitalName,
  });

  /// Backend `Doctor.id` (public-discovery doctor), stringified.
  final String id;
  final String name;
  final String about;
  final String department;

  /// May be empty — the backend's `specialty` field is optional.
  final String specialty;
  final int years;
  final double rating;
  final int reviewCount;
  final List<String> languages;
  final String hospitalId;
  final String hospitalName;

  String get role => specialty.isNotEmpty ? specialty : department;
  String get experience => '$years+ yrs experience';
  String get experienceShort => '$years+ yrs';
  String get ratingLabel => rating.toStringAsFixed(1);
}

/// A doctor's real, hospital-admin-published open slot (`GET
/// /api/public/doctors/{id}/availability`) — replaces the old fake `weekdays`/`slots` grid.
class DoctorSlot {
  const DoctorSlot({required this.id, required this.date, required this.startTime, required this.endTime, this.kind});

  final String id;

  /// Calendar day, midnight-local.
  final DateTime date;

  /// Raw "HH:MM:SS" from the backend.
  final String startTime;
  final String endTime;
  final String? kind;

  /// The slot's start as a real `DateTime`, for display and for submitting `requestedDate`/`requestedTime`.
  DateTime get start {
    final parts = startTime.split(':');
    return DateTime(date.year, date.month, date.day, int.parse(parts[0]), int.parse(parts[1]));
  }

  String get timeLabel {
    final h24 = start.hour, m = start.minute;
    final h12 = h24 % 12 == 0 ? 12 : h24 % 12;
    return '${h12.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')} ${h24 < 12 ? 'AM' : 'PM'}';
  }
}

class Hospital {
  const Hospital({
    required this.id,
    required this.name,
    required this.type,
    required this.city,
    required this.rating,
    required this.reviewCount,
    required this.about,
    required this.accreditations,
    required this.languages,
  });

  /// Backend `DiscoveryHospital.id`, stringified.
  final String id;
  final String name;
  final String type;
  final String city;
  final double rating;
  final int reviewCount;
  final String about;
  final Set<String> accreditations;
  final String languages;

  String get ratingLabel => rating.toStringAsFixed(1);
}

class PatientDetails {
  const PatientDetails({this.name = '', this.age = '', this.gender = 'Male', this.country = '', this.passport = '', this.notes = ''});

  final String name;
  final String age;
  final String gender;
  final String country;
  final String passport;
  final String notes;

  PatientDetails copyWith({String? name, String? age, String? gender, String? country, String? passport, String? notes}) => PatientDetails(
    name: name ?? this.name,
    age: age ?? this.age,
    gender: gender ?? this.gender,
    country: country ?? this.country,
    passport: passport ?? this.passport,
    notes: notes ?? this.notes,
  );
}

class DocFile {
  const DocFile(this.name, this.sizeLabel);
  final String name;
  final String sizeLabel;
}

enum ConsultType { inPerson, video }

/// The real backend lifecycle (`entity.AppointmentRequestStatus`) — no payment step anywhere in
/// this system. Patient Confirmation (`POST .../confirm`) is the terminal "lock it in" action.
enum RequestStatus { requested, doctorCoordination, doctorSelected, confirmed, cancelled, escalated }

RequestStatus requestStatusFromJson(String v) => switch (v) {
  'REQUESTED' => RequestStatus.requested,
  'DOCTOR_COORDINATION' => RequestStatus.doctorCoordination,
  'DOCTOR_SELECTED' => RequestStatus.doctorSelected,
  'CONFIRMED' => RequestStatus.confirmed,
  'CANCELLED' => RequestStatus.cancelled,
  'ESCALATED' => RequestStatus.escalated,
  _ => RequestStatus.requested,
};

/// One entry in `GET /api/patient/appointment-requests/{id}/log` — already human-readable text
/// from the backend (`CoordinationLogEntryResponse`), so there's no icon/tone data to render.
class BookingLogEntry {
  const BookingLogEntry(this.title, this.body, this.time);
  final String title;
  final String body;

  /// Backend-formatted time label, not a `DateTime` — the DTO sends it as a display string.
  final String time;
}

/// A patient appointment request (`AppointmentRequestDetailResponse`/`AppointmentRequestSummaryResponse`).
/// Nothing here is simulated — every field comes from the real backend, loaded or refreshed by
/// `BookingsController`.
class Booking {
  Booking({
    required this.id,
    required this.requestCode,
    required this.hospitalId,
    required this.hospitalName,
    required this.department,
    this.requestedDoctorName,
    required this.requestedDate,
    required this.healthcareRequirement,
    this.additionalInfo,
    this.patientCountry,
    this.patientAge,
    required this.status,
    this.securedDoctorName,
    this.securedDate,
    this.adminSlaBreached = false,
    List<BookingLogEntry>? log,
  }) : log = log ?? [];

  final String id;
  final String requestCode;
  final String? hospitalId;
  final String hospitalName;
  final String department;
  final String? requestedDoctorName;
  final DateTime requestedDate;
  final String healthcareRequirement;
  final String? additionalInfo;
  final String? patientCountry;
  final int? patientAge;
  RequestStatus status;
  String? securedDoctorName;
  DateTime? securedDate;
  bool adminSlaBreached;
  List<BookingLogEntry> log;

  String get title => department.isEmpty ? 'Consultation' : '$department consultation';
  String get doctorName => securedDoctorName ?? requestedDoctorName ?? 'Consultant to be assigned';

  /// The date/time actually confirmed with a doctor once one is secured; otherwise what the
  /// patient originally asked for.
  DateTime get appointment => securedDate ?? requestedDate;

  bool get isCancelled => status == RequestStatus.cancelled || status == RequestStatus.escalated;
  bool get awaitingConfirmation => status == RequestStatus.doctorSelected;
  bool get isConfirmed => status == RequestStatus.confirmed;
  bool get inProgress => status == RequestStatus.requested || status == RequestStatus.doctorCoordination;
}

/// Draft-only line item (treatment + consultation fee) shown while a booking is being
/// assembled — the submitted request itself carries no price (the backend doesn't price
/// appointment requests).
class BookingItem {
  const BookingItem({required this.label, required this.title, required this.subtitle, required this.amount});
  final String label;
  final String title;
  final String subtitle;
  final int amount;
}

class AppNotification {
  AppNotification({
    required this.icon,
    required this.color,
    required this.tint,
    required this.title,
    required this.body,
    required this.time,
    this.unread = true,
    this.bookingId,
  });

  final IconData icon;
  final Color color;
  final Color tint;
  final String title;
  final String body;
  final DateTime time;
  bool unread;
  final String? bookingId;
}

class ChatMessage {
  const ChatMessage({required this.fromAgent, required this.text, required this.time});
  final bool fromAgent;
  final String text;
  final DateTime time;
}

class UserProfile {
  const UserProfile({required this.name, required this.email, required this.mobile, this.id});

  /// The backend's patient id (`PatientResponse.id`) — null for profiles that predate real auth
  /// (e.g. anything still in `shared_preferences` from a build without a backend).
  final String? id;
  final String name;
  final String email;
  final String mobile;

  Map<String, String> toJson() => {'name': name, 'email': email, 'mobile': mobile, if (id != null) 'id': id!};
  factory UserProfile.fromJson(Map<String, dynamic> json) => UserProfile(
    id: json['id'] as String?,
    name: json['name'] as String? ?? '',
    email: json['email'] as String? ?? '',
    mobile: json['mobile'] as String? ?? '',
  );

  UserProfile copyWith({String? name, String? email, String? mobile}) =>
      UserProfile(id: id, name: name ?? this.name, email: email ?? this.email, mobile: mobile ?? this.mobile);
}
