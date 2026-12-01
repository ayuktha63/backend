import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/nav.dart';
import '../../app/routes.dart';
import '../../core/theme.dart';
import '../../data/models.dart';
import '../../l10n/app_localizations.dart';
import '../../state/booking_draft.dart';
import '../../state/bookings_controller.dart';
import '../../widgets/widgets.dart';

/// Status label and colours for the real backend lifecycle. The list uses shorter,
/// action-oriented wording.
(String, Color, Color) bookingTone(Booking b, AppLocalizations t, {bool list = false}) => switch (b.status) {
  RequestStatus.confirmed => (t.statusConfirmed, DtColors.ok, DtColors.ok100),
  RequestStatus.cancelled => (t.statusCancelled, DtColors.err, DtColors.err100),
  RequestStatus.escalated => (t.statusEscalated, DtColors.err, DtColors.err100),
  RequestStatus.doctorSelected => list ? (t.statusReadyToConfirm, DtColors.pri, DtColors.pri100) : (t.statusDoctorSecured, DtColors.pri, DtColors.pri100),
  RequestStatus.doctorCoordination => (t.statusInCoordination, DtColors.warn, DtColors.warn100),
  RequestStatus.requested => (t.statusRequested, DtColors.warn, DtColors.warn100),
};

/// Shown when a route is opened for a booking that no longer exists.
class MissingBooking extends StatelessWidget {
  const MissingBooking({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return DtScreen(
      top: DtTopBar(title: title),
      body: DtScrollBody(
        children: [
          DtEmpty(
            icon: Icons.search_off_rounded,
            title: t.bookingNotFound,
            message: t.bookingNotFoundMessage,
            action: DtButton(label: t.goToBookings, expand: false, onPressed: () => Nav.jump(Routes.bookings)),
          ),
        ],
      ),
    );
  }
}

abstract final class BookingActions {
  static Future<void> cancel(BuildContext context, Booking b) async {
    final t = AppLocalizations.of(context)!;
    final ok = await showConfirmSheet(
      context,
      title: t.cancelThisAppointment,
      body: t.cancelThisAppointmentBody(b.hospitalName),
      actionLabel: t.cancelAppointment,
      closeLabel: t.keepAppointment,
      destructive: true,
    );
    if (ok && context.mounted) await context.read<BookingsController>().cancel(b.id);
  }

  static void restart(BuildContext context, Booking b) {
    context.read<BookingDraft>().restartFrom(b);
    Nav.homeThen(Routes.pickDoctor);
  }
}
