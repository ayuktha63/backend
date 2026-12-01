import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/nav.dart';
import '../../app/routes.dart';
import '../../core/format.dart';
import '../../core/icons.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../state/bookings_controller.dart';
import '../../widgets/widgets.dart';
import 'booking_ui.dart';

/// A confirmed appointment's read-only detail view.
class BookingDetailScreen extends StatelessWidget {
  const BookingDetailScreen({super.key, required this.bookingId});

  final String? bookingId;

  @override
  Widget build(BuildContext context) {
    final b = context.watch<BookingsController>().byId(bookingId);
    final t = AppLocalizations.of(context)!;
    if (b == null) return MissingBooking(title: t.bookingDetailTitle);

    final sections = [
      (t.sectionTreatment, b.title, b.healthcareRequirement.isEmpty ? t.consultationOf(b.department) : b.healthcareRequirement),
      (t.sectionHospital, b.hospitalName, b.department),
      (t.sectionDoctor, b.doctorName, ''),
      (t.sectionSchedule, Fmt.dateTime(b.appointment), ''),
      (
        t.sectionPatient,
        b.patientAge == null ? t.commonDash : t.ageValue(b.patientAge.toString()),
        b.patientCountry == null || b.patientCountry!.isEmpty ? t.countryNotGiven : b.patientCountry!,
      ),
    ];

    return DtScreen(
      top: DtTopBar(title: t.bookingDetailTitle),
      body: DtScrollBody(
        lastInColumn: true,
        children: [
          DtNote(
            tone: NoteTone.ok,
            icon: PhosphorIconsFill.checkCircle,
            iconSize: 18,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.confirmedBannerTitle, style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(t.confirmedBannerBody),
              ],
            ),
          ),
          const SizedBox(height: 12),
          DtCard(
            padding: EdgeInsets.zero,
            clip: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < sections.length; i++)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      border: i < sections.length - 1 ? const Border(bottom: BorderSide(color: DtColors.line)) : null,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        DtOver(sections[i].$1),
                        const SizedBox(height: 4),
                        Text(sections[i].$2, style: DtText.h3),
                        if (sections[i].$3.isNotEmpty) Text(sections[i].$3, style: DtText.meta),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          DtButton(label: t.viewStatusLog, variant: DtButtonVariant.ghost, onPressed: () => Nav.go(Routes.bookingStatus, b.id)),
        ],
      ),
    );
  }
}
