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
import '../../state/booking_draft.dart';
import '../../state/bookings_controller.dart';
import '../../state/notifications_controller.dart';
import '../../widgets/widgets.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  String _dayLabel(DateTime t, DateTime now, AppLocalizations l) {
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(t.year, t.month, t.day);
    if (day == today) return l.today;
    if (today.difference(day).inDays == 1) return l.yesterday;
    return Fmt.date(t);
  }

  void _open(BuildContext context, AppNotification n) {
    context.read<NotificationsController>().markRead(n);
    final booking = context.read<BookingsController>().byId(n.bookingId);
    if (booking != null) {
      Flows.openBooking(booking);
    } else if (n.title.contains('replied')) {
      Nav.go(Routes.support);
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<NotificationsController>();
    final now = context.read<BookingDraft>().now();
    final items = controller.items;
    final t = AppLocalizations.of(context)!;
    String? lastDay;

    return DtScreen(
      top: DtTopBar(
        title: t.notificationsTitle,
        actions: [
          DtButton(
            label: t.markAllRead,
            small: true,
            expand: false,
            variant: DtButtonVariant.quiet,
            onPressed: controller.hasUnread ? controller.markAllRead : null,
          ),
        ],
      ),
      body: DtScrollBody(
        lastInColumn: true,
        children: [
          if (items.isEmpty)
            DtEmpty(
              icon: PhosphorIconsRegular.bell,
              title: t.notificationsEmptyTitle,
              message: t.notificationsEmptyMessage,
            ),
          for (final n in items) ...[
            if (_dayLabel(n.time, now, t) != lastDay)
              Padding(padding: const EdgeInsets.fromLTRB(0, 10, 0, 8), child: DtOver(lastDay = _dayLabel(n.time, now, t))),
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: DtCard(
                onTap: () => _open(context, n),
                color: n.unread ? DtColors.sur : DtColors.sur2,
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DtGlyph(
                      size: 36,
                      color: n.tint,
                      child: Icon(n.icon, size: 18, color: n.color),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(n.title, style: DtText.h3),
                          const SizedBox(height: 2),
                          Text(n.body, style: DtText.sub),
                          const SizedBox(height: 4),
                          Text(Fmt.relative(n.time, now), style: DtText.meta),
                        ],
                      ),
                    ),
                    if (n.unread)
                      Container(
                        width: 8,
                        height: 8,
                        margin: const EdgeInsets.only(top: 6, left: 8),
                        decoration: const BoxDecoration(color: DtColors.pri, shape: BoxShape.circle),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
