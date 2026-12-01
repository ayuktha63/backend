import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/flows.dart';
import '../../app/nav.dart';
import '../../app/routes.dart';
import '../../core/config.dart';
import '../../core/icons.dart';
import '../../core/theme.dart';
import '../../data/catalog.dart';
import '../../l10n/app_localizations.dart';
import '../../state/booking_draft.dart';
import '../../state/notifications_controller.dart';
import '../../state/session_controller.dart';
import '../../widgets/widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static String greetingFor(DateTime t, AppLocalizations l) => t.hour < 12
      ? l.greetingMorning
      : t.hour < 17
      ? l.greetingAfternoon
      : l.greetingEvening;

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionController>();
    final unread = context.select<NotificationsController, bool>((n) => n.hasUnread);
    final draft = context.read<BookingDraft>();
    final t = AppLocalizations.of(context)!;

    return DtScreen(
      top: DtTopBar(
        showBack: false,
        center: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(greetingFor(draft.now(), t), style: DtText.meta),
            Text(
              session.isGuest ? t.welcomeGuest : session.displayName,
              style: DtText.h3,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
        actions: [
          DtIconButton(
            icon: PhosphorIconsRegular.bell,
            tooltip: t.notifications,
            dot: unread,
            onPressed: () => Nav.go(Routes.notifications),
          ),
        ],
      ),
      body: DtScrollBody(
        children: [
          DtSearchBox(
            placeholder: t.searchPlaceholderHome,
            onTap: () => Nav.go(Routes.search),
            trailing: DtBadge(t.searchBadge, fg: DtColors.pri700, bg: DtColors.pri100),
          ),
          if (session.isGuest) ...[
            const SizedBox(height: 12),
            DtNote(
              tone: NoteTone.primary,
              icon: PhosphorIconsRegular.userCircle,
              iconSize: 18,
              centered: true,
              child: Row(
                children: [
                  Expanded(child: Text(t.guestBannerText)),
                  const SizedBox(width: 10),
                  DtButton(label: t.logIn, small: true, expand: false, onPressed: () => Nav.go(Routes.auth)),
                ],
              ),
            ),
          ],
          const SizedBox(height: 14),
          DtMedia(
            image: 'assets/images/hero.jpg',
            height: 188,
            semanticLabel: t.findTreatment,
            onTap: () => Nav.go(Routes.treatments),
            caption: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DtOver(t.heroOverline, color: Colors.white.withValues(alpha: .72)),
                const SizedBox(height: 4),
                Text(
                  t.heroTitle,
                  style: DtText.of(19, lineHeight: 25, weight: FontWeight.w800, color: Colors.white, spacing: -0.4),
                ),
                const SizedBox(height: 4),
                Text(
                  t.heroBody,
                  style: DtText.of(12.5, lineHeight: 18, color: Colors.white.withValues(alpha: .78)),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Text(
                      t.findTreatment,
                      style: DtText.of(13, weight: FontWeight.w700, color: Colors.white),
                    ),
                    const SizedBox(width: 6),
                    const Icon(PhosphorIconsRegular.arrowRight, size: 14, color: Colors.white),
                  ],
                ),
              ],
            ),
          ),
          DtSectionHead(t.getStarted),
          _QuickActions(onDesk: (label) => _deskSheet(context, label)),
          const SizedBox(height: 18),
          const _TrustStrip(),
          DtSectionHead(t.recoverInKerala, trailing: DtLink(t.wellnessTourism, size: 12.5, onTap: () => Nav.go(Routes.treatments))),
          DtMedia(
            image: 'assets/images/kerala.jpg',
            height: 150,
            semanticLabel: t.wellnessTourism,
            onTap: () => Nav.go(Routes.treatments),
            caption: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  t.keralaCaptionTitle,
                  style: DtText.of(16, weight: FontWeight.w800, color: Colors.white, spacing: -0.3),
                ),
                const SizedBox(height: 4),
                Text(t.keralaCaptionBody, style: DtText.of(12, color: Colors.white.withValues(alpha: .8))),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 6, 0, 4),
            child: DtHint(t.photoCreditsHome),
          ),
        ],
      ),
      bottom: const DtTabBar(active: DtTab.home),
    );
  }

  static Future<void> _deskSheet(BuildContext context, String label) async {
    final t = AppLocalizations.of(context)!;
    final message = await showConfirmSheet(
      context,
      title: t.deskSheetTitle(label),
      body: t.deskSheetBody,
      actionLabel: t.messageTravelDesk,
      closeLabel: t.commonGotIt,
    );
    if (message) Nav.go(Routes.support);
  }
}

class _QuickActions extends StatelessWidget {
  const _QuickActions({required this.onDesk});

  final ValueChanged<String> onDesk;

  @override
  Widget build(BuildContext context) {
    final draft = context.read<BookingDraft>();
    final t = AppLocalizations.of(context)!;
    final actions = <(String, IconData, bool, VoidCallback)>[
      (t.quickActionFindTreatment, PhosphorIconsRegular.stethoscope, false, () => Nav.go(Routes.treatments)),
      (t.quickActionFindHospital, PhosphorIconsRegular.hospital, false, () => Nav.go(Routes.hospitals, const HospitalsArgs())),
      (
        t.quickActionFindDoctor,
        PhosphorIconsRegular.identificationBadge,
        false,
        () => Nav.go(Routes.hospitals, const HospitalsArgs()),
      ),
      (
        t.quickActionCompareHospitals,
        PhosphorIconsRegular.scales,
        true,
        () => Flows.gate(context, label: t.quickActionCompareHospitals, open: () => Nav.go(Routes.hospitals, const HospitalsArgs())),
      ),
      (
        t.quickActionBookConsultation,
        PhosphorIconsRegular.calendarCheck,
        false,
        () {
          final catalog = context.read<Catalog>();
          if (catalog.hospitals.isEmpty) {
            Nav.go(Routes.hospitals, const HospitalsArgs());
            return;
          }
          draft.startConsultation(catalog.hospitals.first.id);
          Nav.go(Routes.pickDoctor);
        },
      ),
      (t.quickActionTravelStay, PhosphorIconsRegular.airplaneTilt, true, () { onDesk(t.quickActionTravelStay); }),
      (t.quickActionVisaAssistance, PhosphorIconsRegular.identificationCard, true, () { onDesk(t.quickActionVisaAssistance); }),
      (t.quickActionWellnessTourism, PhosphorIconsRegular.leaf, false, () => Nav.go(Routes.treatments)),
    ];

    Widget tile((String, IconData, bool, VoidCallback) a) {
      final soon = a.$3 && !AppConfig.phase2Enabled;
      return DtPressable(
        onTap: a.$4,
        semanticLabel: a.$1,
        child: Container(
          padding: const EdgeInsets.fromLTRB(6, 12, 6, 8),
          decoration: BoxDecoration(
            color: DtColors.sur,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: DtColors.line),
            boxShadow: DtShadows.xs,
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Column(
                children: [
                  DtGlyph(
                    size: 38,
                    color: soon ? DtColors.sur4 : DtColors.pri100,
                    child: Icon(a.$2, size: 19, color: soon ? DtColors.ink500 : DtColors.pri),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    a.$1,
                    textAlign: TextAlign.center,
                    style: DtText.of(10.5, lineHeight: 14, weight: FontWeight.w700, color: soon ? DtColors.ink500 : DtColors.ink700),
                  ),
                ],
              ),
              if (soon)
                Positioned(
                  top: -6,
                  right: -1,
                  child: Text(
                    AppLocalizations.of(context)!.soonBadge,
                    style: DtText.of(8.5, weight: FontWeight.w700, color: DtColors.ink400, spacing: 0.3),
                  ),
                ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: [
        for (var row = 0; row < actions.length; row += 4) ...[
          if (row > 0) const SizedBox(height: 8),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = row; i < row + 4; i++) ...[if (i > row) const SizedBox(width: 8), Expanded(child: tile(actions[i]))],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _TrustStrip extends StatelessWidget {
  const _TrustStrip();

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final items = [
      (PhosphorIconsRegular.sealCheck, t.trustAccredited, t.trustAccreditedSub),
      (PhosphorIconsRegular.currencyInr, t.trustFixedPrices, t.trustFixedPricesSub),
      (PhosphorIconsRegular.headset, t.trustDesk, t.trustDeskSub),
    ];
    return DtCard(
      padding: EdgeInsets.zero,
      clip: true,
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < items.length; i++)
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                  decoration: BoxDecoration(
                    border: i < items.length - 1 ? const Border(right: BorderSide(color: DtColors.line)) : null,
                  ),
                  child: Column(
                    children: [
                      Icon(items[i].$1, size: 19, color: DtColors.pri),
                      const SizedBox(height: 6),
                      Text(
                        items[i].$2,
                        textAlign: TextAlign.center,
                        style: DtText.of(11.5, weight: FontWeight.w700),
                      ),
                      const SizedBox(height: 1),
                      Text(
                        items[i].$3,
                        textAlign: TextAlign.center,
                        style: DtText.of(10.5, lineHeight: 14, color: DtColors.ink400),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
