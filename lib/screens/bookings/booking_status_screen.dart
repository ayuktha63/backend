import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/nav.dart';
import '../../app/routes.dart';
import '../../core/format.dart';
import '../../core/icons.dart';
import '../../core/theme.dart';
import '../../data/models.dart';
import '../../l10n/app_localizations.dart';
import '../../state/bookings_controller.dart';
import '../../widgets/widgets.dart';
import 'booking_ui.dart';

class BookingStatusScreen extends StatefulWidget {
  const BookingStatusScreen({super.key, required this.bookingId});

  final String? bookingId;

  @override
  State<BookingStatusScreen> createState() => _BookingStatusScreenState();
}

class _BookingStatusScreenState extends State<BookingStatusScreen> {
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    final id = widget.bookingId;
    if (id != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) context.read<BookingsController>().loadLog(id);
      });
    }
  }

  Future<void> _confirm(Booking b) async {
    setState(() => _busy = true);
    try {
      await context.read<BookingsController>().confirm(b.id);
    } catch (_) {
      if (mounted) showToast(context, AppLocalizations.of(context)!.couldNotConfirmAppointment);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bookings = context.watch<BookingsController>();
    final b = bookings.byId(widget.bookingId);
    final t = AppLocalizations.of(context)!;
    if (b == null) return MissingBooking(title: t.bookingStatusTitle);

    final tone = bookingTone(b, t);
    final canConfirm = b.awaitingConfirmation;
    final canCancel = !b.isCancelled && !b.isConfirmed;

    return DtScreen(
      top: DtTopBar(title: t.bookingStatusTitle),
      body: DtScrollBody(
        lastInColumn: true,
        children: [
          DtCard(
            padding: EdgeInsets.zero,
            clip: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: const BoxDecoration(
                    border: Border(bottom: BorderSide(color: DtColors.line)),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            DtOver(t.bookingReference),
                            const SizedBox(height: 2),
                            Text(b.requestCode, style: DtText.h3.copyWith(fontFeatures: const [FontFeature.tabularFigures()])),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      DtBadge(tone.$1, fg: tone.$2, bg: tone.$3, dot: true, height: 26),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
                  child: Column(
                    children: [
                      DtKeyValue(t.sectionTreatment, b.title),
                      DtKeyValue(t.sectionHospital, b.hospitalName),
                      DtKeyValue(t.sectionDoctor, b.doctorName),
                      DtKeyValue(t.sectionSchedule, Fmt.dateTime(b.appointment)),
                      if (b.adminSlaBreached) DtKeyValue(t.noteSlaBreached, t.noteSlaBreachedValue),
                    ],
                  ),
                ),
              ],
            ),
          ),
          DtSectionHead(t.statusUpdates),
          DtCard(
            child: b.log.isEmpty
                ? Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(t.noUpdatesYet, style: DtText.meta),
                  )
                : Column(
                    children: [
                      for (var i = 0; i < b.log.length; i++) _logItem(b.log[i], last: i == b.log.length - 1),
                    ],
                  ),
          ),
          if (b.status == RequestStatus.cancelled) ...[
            const SizedBox(height: 12),
            _OutcomeCard(
              icon: PhosphorIconsRegular.x,
              color: DtColors.err,
              tint: DtColors.err100,
              border: DtColors.errBorder,
              background: const Color(0xFFFFFBFB),
              title: t.appointmentCancelledTitle,
              body: t.appointmentCancelledBody,
              onRestart: () => BookingActions.restart(context, b),
            ),
          ],
          if (b.status == RequestStatus.escalated) ...[
            const SizedBox(height: 12),
            _OutcomeCard(
              icon: PhosphorIconsRegular.warningCircle,
              color: DtColors.warn,
              tint: DtColors.warn100,
              border: DtColors.warnBorder,
              background: const Color(0xFFFFFDF8),
              title: t.escalatedTitle,
              body: t.escalatedBody,
              onRestart: () => BookingActions.restart(context, b),
            ),
          ],
          if (canCancel && !canConfirm && b.status != RequestStatus.escalated) ...[
            const SizedBox(height: 14),
            DtButton(
              label: t.cancelBookingRequest,
              variant: DtButtonVariant.danger,
              onPressed: () => BookingActions.cancel(context, b),
            ),
          ],
          if (b.isConfirmed) ...[
            const SizedBox(height: 14),
            DtButton(label: t.viewBooking, variant: DtButtonVariant.ghost, onPressed: () => Nav.go(Routes.bookingDetail, b.id)),
          ],
        ],
      ),
      bottom: canConfirm
          ? DtActionBar(
              children: [
                DtButton(label: t.confirmAppointment, busy: _busy, onPressed: () => _confirm(b)),
                DtButton(
                  label: t.commonCancel,
                  variant: DtButtonVariant.danger,
                  height: 44,
                  fontSize: 13.5,
                  onPressed: () => BookingActions.cancel(context, b),
                ),
              ],
            )
          : null,
    );
  }

  Widget _logItem(BookingLogEntry e, {required bool last}) {
    return DtTimelineItem(
      dot: const CircleAvatar(radius: 15, backgroundColor: DtColors.pri100, child: Icon(PhosphorIconsFill.checkCircle, size: 15, color: DtColors.pri)),
      title: e.title,
      time: e.time,
      body: e.body,
      showLine: !last,
      last: last,
    );
  }
}

class _OutcomeCard extends StatelessWidget {
  const _OutcomeCard({
    required this.icon,
    required this.color,
    required this.tint,
    required this.border,
    required this.background,
    required this.title,
    required this.body,
    required this.onRestart,
  });

  final IconData icon;
  final Color color;
  final Color tint;
  final Color border;
  final Color background;
  final String title;
  final String body;
  final VoidCallback onRestart;

  @override
  Widget build(BuildContext context) {
    return DtCard(
      color: background,
      borderColor: border,
      child: Column(
        children: [
          const SizedBox(height: 4),
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(color: tint, shape: BoxShape.circle),
            child: Icon(icon, size: 24, color: color),
          ),
          const SizedBox(height: 14),
          Text(title, style: DtText.h2, textAlign: TextAlign.center),
          const SizedBox(height: 6),
          Text(body, style: DtText.sub, textAlign: TextAlign.center),
          const SizedBox(height: 16),
          DtButton(label: AppLocalizations.of(context)!.startNewBooking, onPressed: onRestart),
        ],
      ),
    );
  }
}
