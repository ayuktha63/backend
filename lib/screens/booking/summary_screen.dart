import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/flows.dart';
import '../../app/nav.dart';
import '../../app/routes.dart';
import '../../core/api_client.dart';
import '../../core/format.dart';
import '../../core/icons.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../state/booking_draft.dart';
import '../../state/bookings_controller.dart';
import '../../widgets/widgets.dart';

class SummaryScreen extends StatefulWidget {
  const SummaryScreen({super.key});

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  bool _submitting = false;

  Future<void> _confirm(BuildContext context, BookingDraft draft) async {
    final t = AppLocalizations.of(context)!;
    if (!draft.confirmed) {
      showToast(context, t.tickConfirmationToSend);
      return;
    }
    if (draft.selectedSlot == null) {
      showToast(context, t.chooseSlotBeforeSending);
      Nav.backTo(Routes.pickTime);
      return;
    }
    setState(() => _submitting = true);
    try {
      final booking = await context.read<BookingsController>().submit(draft);
      draft.clearAfterSubmit();
      if (context.mounted) Nav.homeThen(Routes.bookingStatus, booking.id);
    } on ApiException catch (e) {
      if (context.mounted) showToast(context, e.message);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final draft = context.watch<BookingDraft>();
    final items = draft.items;
    final total = draft.total;
    final subtotal = (total / 1.05).round();
    final p = draft.patient;
    final t = AppLocalizations.of(context)!;

    Widget editIcon(VoidCallback onTap, {double size = 14}) => Semantics(
      button: true,
      label: t.commonEdit,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Icon(PhosphorIconsRegular.pencilSimple, size: size, color: DtColors.pri),
        ),
      ),
    );

    Widget headRow(String title) => Row(
      children: [
        Expanded(child: Text(title, style: DtText.h3)),
        editIcon(() => Nav.backTo(Routes.details)),
      ],
    );

    return DtScreen(
      top: DtTopBar(
        title: t.bookingSummary,
        subtitle: Text(t.stepOf(4, 4), style: DtText.meta),
      ),
      body: DtScrollBody(
        children: [
          DtCard(
            padding: EdgeInsets.zero,
            clip: true,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final item in items)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(color: DtColors.line)),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  DtOver(item.label == 'Treatment' ? t.sectionTreatment : t.consultationLabel),
                                  const SizedBox(width: 4),
                                  editIcon(
                                    () => item.label == 'Treatment' ? Nav.go(Routes.treatments) : Nav.backTo(Routes.pickDoctor),
                                    size: 13,
                                  ),
                                ],
                              ),
                              Text(item.title, style: DtText.h3),
                              Text(item.subtitle, style: DtText.meta),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(Fmt.money(item.amount), style: DtText.h3),
                        ),
                      ],
                    ),
                  ),
                DtPressable(
                  onTap: draft.togglePrice,
                  scale: 1,
                  semanticLabel: t.priceDetails,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                    child: Row(
                      children: [
                        Expanded(child: Text(t.priceDetails, style: DtText.h3)),
                        Icon(
                          draft.priceOpen ? PhosphorIconsRegular.caretUp : PhosphorIconsRegular.caretDown,
                          size: 15,
                          color: DtColors.ink500,
                        ),
                      ],
                    ),
                  ),
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 180),
                  alignment: Alignment.topCenter,
                  child: draft.priceOpen
                      ? Padding(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                          child: Column(
                            children: [
                              DtKeyValue(
                                t.subtotal,
                                Fmt.money(subtotal),
                                padding: const EdgeInsets.symmetric(vertical: 4),
                                valueStyle: DtText.sub.copyWith(fontWeight: FontWeight.w700),
                              ),
                              DtKeyValue(
                                t.taxesAndFees,
                                Fmt.money(total - subtotal),
                                padding: const EdgeInsets.symmetric(vertical: 4),
                                valueStyle: DtText.sub.copyWith(fontWeight: FontWeight.w700),
                              ),
                            ],
                          ),
                        )
                      : const SizedBox(width: double.infinity),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                  decoration: const BoxDecoration(
                    color: DtColors.pri50,
                    border: Border(top: BorderSide(color: DtColors.line)),
                  ),
                  child: Row(
                    children: [
                      Expanded(child: Text(t.totalAmount, style: DtText.h3)),
                      Text(Fmt.money(total), style: DtText.h1.copyWith(color: DtColors.pri700)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          DtCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                headRow(t.patientDetails),
                const SizedBox(height: 8),
                DtKeyValue(t.fullName, p.name.isEmpty ? t.commonDash : p.name, padding: const EdgeInsets.symmetric(vertical: 6)),
                DtKeyValue(
                  t.ageAndGender,
                  '${p.age.isEmpty ? t.commonDash : p.age} · ${p.gender}',
                  padding: const EdgeInsets.symmetric(vertical: 6),
                ),
                DtKeyValue(t.country, p.country.isEmpty ? t.commonDash : p.country, padding: const EdgeInsets.symmetric(vertical: 6)),
                DtKeyValue(t.passport, p.passport.isEmpty ? t.commonNotProvided : p.passport, padding: const EdgeInsets.symmetric(vertical: 6)),
                const DtSep(margin: EdgeInsets.symmetric(vertical: 12)),
                headRow(t.additionalDetails),
                const SizedBox(height: 6),
                Text(
                  p.notes.trim().isEmpty ? t.notesEmpty : p.notes.trim(),
                  style: DtText.sub.copyWith(color: p.notes.trim().isEmpty ? DtColors.ink400 : DtColors.ink700),
                ),
                const DtSep(margin: EdgeInsets.symmetric(vertical: 12)),
                headRow(t.documents),
                const SizedBox(height: 8),
                if (draft.files.isEmpty)
                  Text(t.noReportsAttached, style: DtText.meta)
                else
                  DtWrap(
                    children: [
                      for (final f in draft.files)
                        DtBadge(
                          '${f.name} · ${f.sizeLabel}',
                          icon: PhosphorIconsRegular.fileText,
                          height: 28,
                          horizontal: 10,
                          bg: DtColors.pri50,
                          fg: DtColors.pri700,
                        ),
                    ],
                  ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          DtNote(
            tone: NoteTone.primary,
            icon: PhosphorIconsRegular.info,
            child: Text(t.nothingChargedYetNote),
          ),
          DtCheckRow(value: draft.confirmed, onChanged: draft.toggleConfirm, label: Text(t.confirmDetailsCorrect)),
        ],
      ),
      bottom: DtActionBar(
        children: [
          Text(
            draft.confirmed ? t.noCardChargedNow : t.tickConfirmationAbove,
            textAlign: TextAlign.center,
            style: DtText.meta,
          ),
          DtButton(
            label: t.confirmBooking,
            icon: PhosphorIconsRegular.calendarCheck,
            dimmed: !draft.confirmed,
            busy: _submitting,
            onPressed: () => _confirm(context, draft),
          ),
          DtButton(label: t.commonCancel, variant: DtButtonVariant.quiet, height: 40, fontSize: 13, onPressed: () => Flows.abandonDraft(context)),
        ],
      ),
    );
  }
}
