import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/flows.dart';
import '../../app/nav.dart';
import '../../app/routes.dart';
import '../../core/format.dart';
import '../../core/icons.dart';
import '../../core/theme.dart';
import '../../data/models.dart';
import '../../l10n/app_localizations.dart';
import '../../state/bookings_controller.dart';
import '../../state/session_controller.dart';
import '../../widgets/widgets.dart';
import 'booking_ui.dart';

class BookingsScreen extends StatefulWidget {
  const BookingsScreen({super.key});

  @override
  State<BookingsScreen> createState() => _BookingsScreenState();
}

class _BookingsScreenState extends State<BookingsScreen> {
  String _tab = 'Upcoming';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<BookingsController>().load();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bookings = context.watch<BookingsController>();
    final guest = context.watch<SessionController>().isGuest;
    final list = guest ? const <Booking>[] : bookings.inTab(_tab);
    final top = MediaQuery.paddingOf(context).top;
    final t = AppLocalizations.of(context)!;

    return DtScreen(
      top: Container(
        decoration: const BoxDecoration(
          color: Color(0xE0FFFFFF),
          border: Border(bottom: BorderSide(color: DtColors.line)),
        ),
        padding: EdgeInsets.fromLTRB(16, math.max(top + 10, 20), 16, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(t.myBookings, style: DtText.h2),
            const SizedBox(height: 10),
            DtSegmented<String>(
              options: [('Upcoming', t.tabUpcoming), ('Completed', t.tabCompleted), ('Cancelled', t.tabCancelled)],
              selected: _tab,
              onChanged: (v) => setState(() => _tab = v),
            ),
          ],
        ),
      ),
      body: DtScrollBody(
        children: [
          if (!guest && bookings.loading && list.isEmpty) const Padding(padding: EdgeInsets.only(top: 40), child: Center(child: DtSpinner())),
          if (!guest && bookings.error != null)
            DtEmpty(icon: PhosphorIconsRegular.warningCircle, title: t.couldNotLoadBookings, message: bookings.error!),
          for (final b in list)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _BookingCard(booking: b),
            ),
          if (guest)
            DtEmpty(
              icon: PhosphorIconsRegular.lockSimple,
              title: t.logInToSeeBookings,
              message: t.bookingsLinkedToAccount,
              action: DtButton(label: t.logIn, expand: false, onPressed: () => Nav.go(Routes.auth)),
            )
          else if (list.isEmpty && !bookings.loading && bookings.error == null)
            DtEmpty(
              icon: PhosphorIconsRegular.calendarX,
              title: t.nothingHereYet,
              message: t.noBookingsInList,
              action: DtButton(label: t.exploreTreatments, expand: false, onPressed: () => Nav.go(Routes.treatments)),
            ),
        ],
      ),
      bottom: const DtTabBar(active: DtTab.bookings),
    );
  }
}

class _BookingCard extends StatelessWidget {
  const _BookingCard({required this.booking});

  final Booking booking;

  @override
  Widget build(BuildContext context) {
    final b = booking;
    final t = AppLocalizations.of(context)!;
    final tone = bookingTone(b, t, list: true);
    return DtCard(
      onTap: () => Flows.openBooking(b),
      semanticLabel: '${b.title}, ${tone.$1}',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: Text(b.title, style: DtText.h3)),
              const SizedBox(width: 10),
              DtBadge(tone.$1, fg: tone.$2, bg: tone.$3, dot: true),
            ],
          ),
          const SizedBox(height: 4),
          Text('${b.hospitalName} · ${b.doctorName}', style: DtText.meta),
          const SizedBox(height: 10),
          Row(
            children: [
              const Icon(PhosphorIconsRegular.calendarBlank, size: 15, color: DtColors.ink500),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  Fmt.dateTime(b.appointment),
                  style: DtText.sub.copyWith(fontWeight: FontWeight.w700, color: DtColors.ink900),
                ),
              ),
            ],
          ),
          Container(
            margin: const EdgeInsets.only(top: 12),
            padding: const EdgeInsets.only(top: 12),
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: DtColors.line)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(b.requestCode, style: DtText.meta.copyWith(fontFeatures: const [FontFeature.tabularFigures()])),
                ),
                const Icon(PhosphorIconsRegular.caretRight, size: 14, color: DtColors.ink300),
              ],
            ),
          ),
          if (b.awaitingConfirmation) ...[
            const SizedBox(height: 12),
            DtButton(label: t.confirmAppointment, height: 42, fontSize: 14, onPressed: () => Nav.go(Routes.bookingStatus, b.id)),
          ],
        ],
      ),
    );
  }
}
