import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/flows.dart';
import '../../app/nav.dart';
import '../../app/routes.dart';
import '../../core/config.dart';
import '../../core/format.dart';
import '../../core/icons.dart';
import '../../core/theme.dart';
import '../../data/models.dart';
import '../../l10n/app_localizations.dart';
import '../../state/booking_draft.dart';
import '../../widgets/widgets.dart';

class PickTimeScreen extends StatelessWidget {
  const PickTimeScreen({super.key});

  void _continue(BuildContext context, BookingDraft draft) {
    final t = AppLocalizations.of(context)!;
    if (draft.doctor == null) {
      showToast(context, t.chooseConsultantFirst);
      return;
    }
    if (draft.selectedSlot == null) {
      showToast(context, t.chooseSlotToContinue);
      return;
    }
    if (!draft.consultReady) {
      showToast(context, t.videoNotAvailableChooseInPerson);
      return;
    }
    Flows.requireAccount(context, Routes.details);
  }

  @override
  Widget build(BuildContext context) {
    final draft = context.watch<BookingDraft>();
    final d = draft.doctor;
    final t = AppLocalizations.of(context)!;

    // Group the doctor's real published slots by calendar day.
    final byDay = <DateTime, List<DoctorSlot>>{};
    for (final s in draft.slots) {
      final key = DateTime(s.date.year, s.date.month, s.date.day);
      byDay.putIfAbsent(key, () => []).add(s);
    }
    final days = byDay.keys.toList()..sort();

    return DtScreen(
      top: DtTopBar(
        title: t.pickATime,
        subtitle: Text(t.stepOfN(2, 4, draft.treatmentName), style: DtText.meta, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
      body: DtScrollBody(
        children: [
          DtCard(
            child: Row(
              children: [
                DtAvatar(name: d?.name ?? '?', size: 46),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(d?.name ?? t.consultantToBeAssigned, style: DtText.h3),
                      Text(d?.role ?? t.consultantToBeAssigned, style: DtText.meta),
                      Text(draft.hospital.name, style: DtText.meta),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                DtButton(
                  label: t.commonChange,
                  small: true,
                  expand: false,
                  variant: DtButtonVariant.ghost,
                  onPressed: () => Nav.backTo(Routes.pickDoctor),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          if (draft.loadingSlots) ...[
            const SizedBox(height: 24),
            const Center(child: DtSpinner()),
            const SizedBox(height: 24),
          ] else if (draft.slotsError != null) ...[
            DtEmpty(
              icon: PhosphorIconsRegular.warningCircle,
              title: t.couldNotLoadSlots,
              message: draft.slotsError!,
              action: DtButton(
                label: t.commonTryAgain,
                variant: DtButtonVariant.ghost,
                onPressed: () => d == null ? null : draft.chooseDoctor(d.id),
              ),
            ),
          ] else if (draft.slots.isEmpty) ...[
            DtEmpty(
              icon: PhosphorIconsRegular.calendarX,
              title: t.noOpenSlots,
              message: t.noOpenSlotsMessage(d?.name ?? t.thisConsultant),
              action: DtButton(label: t.chooseAnotherConsultant, variant: DtButtonVariant.ghost, onPressed: () => Nav.backTo(Routes.pickDoctor)),
            ),
          ] else ...[
            DtNote(
              icon: PhosphorIconsRegular.info,
              iconColor: DtColors.ink500,
              child: Text(t.realPublishedSlots),
            ),
            for (final day in days) ...[
              DtSectionHead(Fmt.date(day)),
              DtWrap(
                children: [
                  for (final s in byDay[day]!)
                    DtTimeChip(
                      label: s.timeLabel,
                      selected: draft.selectedSlot?.id == s.id,
                      enabled: true,
                      onTap: () => draft.selectSlot(s),
                    ),
                ],
              ),
            ],
          ],
          DtSectionHead(t.consultationType),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: _TypeCard(
                    title: t.inPerson,
                    sub: t.atHospital,
                    icon: PhosphorIconsRegular.hospital,
                    selected: draft.consultType == ConsultType.inPerson,
                    onTap: () => draft.setConsultType(ConsultType.inPerson),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _TypeCard(
                    title: t.videoConsultation,
                    sub: t.online,
                    icon: PhosphorIconsRegular.videoCamera,
                    selected: draft.consultType == ConsultType.video,
                    disabled: !AppConfig.phase2Enabled,
                    onTap: AppConfig.phase2Enabled
                        ? () => draft.setConsultType(ConsultType.video)
                        : () => showInfoSheet(
                            context,
                            title: t.videoComingSoonTitle,
                            body: t.videoComingSoonBody,
                          ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottom: DtActionBar(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(2, 0, 2, 2),
            child: Row(
              children: [
                Text(t.selected, style: DtText.meta),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(draft.appointmentLabel, textAlign: TextAlign.right, style: DtText.h3),
                ),
              ],
            ),
          ),
          DtButton(
            label: t.commonContinue,
            dimmed: d == null || draft.selectedSlot == null || !draft.consultReady,
            onPressed: () => _continue(context, draft),
          ),
          DtButton(label: t.commonCancel, variant: DtButtonVariant.quiet, height: 40, fontSize: 13, onPressed: () => Flows.abandonDraft(context)),
        ],
      ),
    );
  }
}

class _TypeCard extends StatelessWidget {
  const _TypeCard({
    required this.title,
    required this.sub,
    required this.icon,
    required this.selected,
    required this.onTap,
    this.disabled = false,
  });

  final String title;
  final String sub;
  final IconData icon;
  final bool selected;
  final bool disabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final on = selected && !disabled;
    return Opacity(
      opacity: disabled ? .5 : 1,
      child: DtPressable(
        onTap: onTap,
        selected: on,
        semanticLabel: title,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          padding: EdgeInsets.all(on ? 13 : 14),
          decoration: BoxDecoration(
            color: on ? DtColors.pri100 : DtColors.sur,
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: on ? DtColors.pri : DtColors.line2, width: on ? 2 : 1),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, size: 21, color: DtColors.pri),
                  const SizedBox(height: 8),
                  Text(title, style: DtText.of(13.5, weight: FontWeight.w700)),
                  Text(sub, style: DtText.meta),
                  if (disabled) ...[const SizedBox(height: 8), DtBadge(AppLocalizations.of(context)!.comingSoon)],
                ],
              ),
              Positioned(
                top: -2,
                right: -2,
                child: Container(
                  width: 10,
                  height: 10,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: on ? DtColors.pri : Colors.transparent),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
