import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../core/config.dart';
import '../data/models.dart';
import '../l10n/app_localizations.dart';
import '../state/booking_draft.dart';
import '../state/session_controller.dart';
import '../widgets/sheets.dart';
import 'nav.dart';
import 'routes.dart';

/// Cross-screen journeys that touch more than one controller.
abstract final class Flows {
  /// Guests browse freely; an account is only needed once they commit to a
  /// booking. The draft is kept and resumed after they sign in.
  static void requireAccount(BuildContext context, String route) {
    final session = context.read<SessionController>();
    if (session.isGuest) {
      session.resumeRoute = route;
      Nav.go(Routes.auth);
      return;
    }
    Nav.go(route);
  }

  static void finishAuth(BuildContext context) {
    final session = context.read<SessionController>();
    final resume = session.resumeRoute;
    session.resumeRoute = null;
    final name = session.user?.name ?? '';
    context.read<BookingDraft>().prefillPatientName(name);
    if (resume == null) {
      Nav.jump(Routes.home);
    } else if (routeTracker.contains(Routes.pickTime)) {
      navigatorKey.currentState!.popUntil(ModalRoute.withName(Routes.pickTime));
      Nav.go(resume);
    } else {
      Nav.rebuild([(Routes.home, null), (Routes.pickDoctor, null), (Routes.pickTime, null), (resume, null)]);
    }
  }

  static Future<void> continueAsGuest(BuildContext context) async {
    await context.read<SessionController>().continueAsGuest();
    Nav.jump(Routes.home);
  }

  /// Phase 2 features stay visible but explain themselves until enabled.
  static void gate(BuildContext context, {required String label, required VoidCallback open}) {
    if (AppConfig.phase2Enabled) return open();
    final t = AppLocalizations.of(context)!;
    showInfoSheet(
      context,
      title: t.featureComingSoonTitle(label),
      body: t.featureComingSoonBody(label),
    );
  }

  /// Confirmed bookings open their detail view; everything else opens the live status.
  static void openBooking(Booking b) {
    if (b.isConfirmed) {
      Nav.go(Routes.bookingDetail, b.id);
    } else {
      Nav.go(Routes.bookingStatus, b.id);
    }
  }

  static Future<void> abandonDraft(BuildContext context) async {
    final t = AppLocalizations.of(context)!;
    final ok = await showConfirmSheet(
      context,
      title: t.discardBookingTitle,
      body: t.discardBookingBody,
      actionLabel: t.discardIt,
      closeLabel: t.keepEditing,
    );
    if (!ok || !context.mounted) return;
    context.read<BookingDraft>().discard();
    Nav.jump(Routes.home);
  }
}
