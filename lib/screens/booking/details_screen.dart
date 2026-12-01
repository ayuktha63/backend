import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import '../../state/session_controller.dart';
import '../../widgets/widgets.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  static const _maxBytes = 10 * 1024 * 1024;
  bool _picking = false;

  @override
  void initState() {
    super.initState();
    final draft = context.read<BookingDraft>();
    draft.prefillPatientName(context.read<SessionController>().user?.name ?? '');
  }

  Future<void> _upload(BookingDraft draft) async {
    if (_picking) return;
    setState(() => _picking = true);
    final t = AppLocalizations.of(context)!;
    try {
      final result = await FilePicker.pickFiles(
        dialogTitle: t.uploadReportDialogTitle,
        type: FileType.custom,
        allowedExtensions: const ['pdf', 'jpg', 'jpeg', 'png'],
        allowMultiple: true,
      );
      final rejected = <String>[];
      for (final f in result?.files ?? const <PlatformFile>[]) {
        if (f.size > _maxBytes) {
          rejected.add(f.name);
          continue;
        }
        draft.addFile(DocFile(f.name, Fmt.fileSize(f.size)));
      }
      if (rejected.isNotEmpty && mounted) {
        showToast(context, t.fileSizeOverLimit(rejected.join(', '), rejected.length == 1 ? 'is' : 'are'));
      }
    } on PlatformException catch (e) {
      if (mounted) showToast(context, t.couldntOpenFiles(e.message ?? e.code));
    } finally {
      if (mounted) setState(() => _picking = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final draft = context.watch<BookingDraft>();
    final p = draft.patient;
    final err = draft.patientErrors;
    final t = AppLocalizations.of(context)!;

    return DtScreen(
      top: DtTopBar(
        title: t.detailsAndDocuments,
        subtitle: Text(t.stepOf(3, 4), style: DtText.meta),
      ),
      body: DtScrollBody(
        children: [
          DtNote(icon: PhosphorIconsRegular.lockSimple, child: Text(t.sharedOnlyWith(draft.hospital.name))),
          DtSectionHead(t.patientDetails),
          DtCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                DtFieldLabel(t.fullName),
                DtTextField(
                  value: p.name,
                  placeholder: t.asPrintedOnPassport,
                  invalid: err['name'] != null,
                  textCapitalization: TextCapitalization.words,
                  onChanged: (v) => draft.updatePatient(p.copyWith(name: v), clearError: 'name'),
                ),
                if (err['name'] != null) DtErrorText(err['name']!),
                const SizedBox(height: 14),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 96,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          DtFieldLabel(t.age),
                          DtTextField(
                            value: p.age,
                            placeholder: '54',
                            invalid: err['age'] != null,
                            keyboardType: TextInputType.number,
                            inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(3)],
                            onChanged: (v) => draft.updatePatient(draft.patient.copyWith(age: v), clearError: 'age'),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          DtFieldLabel(t.gender),
                          Row(
                            children: [
                              for (final g in [t.genderMale, t.genderFemale, t.genderOther]) ...[
                                if (g != t.genderMale) const SizedBox(width: 6),
                                Expanded(
                                  child: _GenderButton(
                                    label: g,
                                    selected: p.gender == g,
                                    onTap: () => draft.updatePatient(p.copyWith(gender: g)),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                if (err['age'] != null) DtErrorText(err['age']!),
                const SizedBox(height: 14),
                DtFieldLabel(t.countryOfResidence),
                DtTextField(
                  value: p.country,
                  placeholder: 'United Kingdom',
                  textCapitalization: TextCapitalization.words,
                  autofillHints: const [AutofillHints.countryName],
                  onChanged: (v) => draft.updatePatient(draft.patient.copyWith(country: v)),
                ),
                const SizedBox(height: 14),
                DtFieldLabel(t.passportNumber),
                DtTextField(
                  value: p.passport,
                  placeholder: 'GBR 5512847',
                  textCapitalization: TextCapitalization.characters,
                  onChanged: (v) => draft.updatePatient(draft.patient.copyWith(passport: v)),
                ),
              ],
            ),
          ),
          DtSectionHead(t.additionalDetails),
          DtCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(t.additionalDetailsHint, style: DtText.meta),
                const SizedBox(height: 8),
                DtTextField(
                  value: p.notes,
                  multiline: true,
                  semanticLabel: t.additionalDetails,
                  textCapitalization: TextCapitalization.sentences,
                  placeholder: t.additionalDetailsPlaceholder,
                  onChanged: (v) => draft.updatePatient(draft.patient.copyWith(notes: v)),
                ),
              ],
            ),
          ),
          DtSectionHead(
            t.documents,
            trailing: Text(t.fileCount(draft.files.length), style: DtText.meta),
          ),
          for (var i = 0; i < draft.files.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: DtCard(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                child: Row(
                  children: [
                    const DtGlyph(
                      size: 36,
                      color: DtColors.pri100,
                      child: Icon(PhosphorIconsRegular.fileText, size: 17, color: DtColors.pri),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(draft.files[i].name, style: DtText.h3, maxLines: 1, overflow: TextOverflow.ellipsis),
                          Text(draft.files[i].sizeLabel, style: DtText.meta),
                        ],
                      ),
                    ),
                    DtIconButton(
                      icon: PhosphorIconsRegular.x,
                      size: 32,
                      iconSize: 15,
                      tooltip: t.commonRemove(draft.files[i].name),
                      onPressed: () => draft.removeFileAt(i),
                    ),
                  ],
                ),
              ),
            ),
          DtButton(
            label: t.uploadAReport,
            icon: PhosphorIconsRegular.uploadSimple,
            iconColor: DtColors.pri,
            variant: DtButtonVariant.ghost,
            dashed: true,
            busy: _picking,
            onPressed: () => _upload(draft),
          ),
          DtHint(t.uploadHint),
        ],
      ),
      bottom: DtActionBar(
        children: [
          DtButton(
            label: t.continueToReview,
            onPressed: () {
              FocusScope.of(context).unfocus();
              if (draft.validatePatient()) Nav.go(Routes.summary);
            },
          ),
          DtButton(label: t.commonCancel, variant: DtButtonVariant.quiet, height: 40, fontSize: 13, onPressed: () => Flows.abandonDraft(context)),
        ],
      ),
    );
  }
}

class _GenderButton extends StatelessWidget {
  const _GenderButton({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return DtPressable(
      onTap: onTap,
      selected: selected,
      semanticLabel: label,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 48,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? DtColors.pri : DtColors.sur,
          borderRadius: BorderRadius.circular(13),
          border: Border.all(color: selected ? DtColors.pri : DtColors.line2),
        ),
        child: Text(
          label,
          style: DtText.of(13, weight: FontWeight.w700, color: selected ? Colors.white : DtColors.ink700),
        ),
      ),
    );
  }
}
