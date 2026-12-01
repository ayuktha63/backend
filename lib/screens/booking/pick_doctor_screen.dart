import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/flows.dart';
import '../../app/nav.dart';
import '../../app/routes.dart';
import '../../core/format.dart';
import '../../core/icons.dart';
import '../../core/theme.dart';
import '../../data/catalog.dart';
import '../../data/models.dart';
import '../../l10n/app_localizations.dart';
import '../../state/booking_draft.dart';
import '../../widgets/widgets.dart';

class PickDoctorScreen extends StatelessWidget {
  const PickDoctorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final draft = context.watch<BookingDraft>();
    final catalog = context.watch<Catalog>();
    final hospital = draft.hospital;
    final tr = draft.treatment;
    final listed = draft.listedDoctors;
    final all = catalog.doctorsAt(hospital.id);
    final loc = AppLocalizations.of(context)!;
    final contextSub = tr != null
        ? '${tr.department} · ${loc.commonFrom.toLowerCase()} ${Fmt.money(tr.price)}'
        : draft.department.isNotEmpty
        ? loc.departmentConsultation(draft.department)
        : loc.anySpecialtyConsultation;

    return DtScreen(
      top: DtTopBar(
        title: loc.chooseADoctor,
        subtitle: Text(loc.stepOfN(1, 4, hospital.name), style: DtText.meta),
      ),
      body: DtScrollBody(
        children: [
          DtCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const DtGlyph(
                  size: 40,
                  color: DtColors.pri100,
                  child: Icon(PhosphorIconsRegular.stethoscope, size: 20, color: DtColors.pri),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DtOver(loc.bookingAtHospital(hospital.name)),
                      const SizedBox(height: 4),
                      Text(draft.treatmentName, style: DtText.h3),
                      Text(contextSub, style: DtText.meta),
                    ],
                  ),
                ),
                const SizedBox(width: 12),
                DtButton(
                  label: loc.commonChange,
                  small: true,
                  expand: false,
                  variant: DtButtonVariant.ghost,
                  onPressed: () => Nav.go(Routes.treatments),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          DtNote(
            tone: NoteTone.primary,
            icon: PhosphorIconsRegular.info,
            child: Text(loc.onlyMatchingConsultants),
          ),
          const SizedBox(height: 14),
          DtChipRow(
            children: [
              DtChip(label: loc.allWithCount(all.length), selected: draft.department.isEmpty, onTap: () => draft.setDepartment('')),
              for (final dep in draft.hospitalDepartments)
                DtChip(
                  label: '$dep (${all.where((d) => d.department == dep).length})',
                  selected: draft.department == dep,
                  onTap: () => draft.setDepartment(dep),
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(0, 14, 0, 10),
            child: Row(
              children: [
                Expanded(
                  child: DtOver(draft.department.isNotEmpty ? loc.consultantsInDepartment(listed.length, draft.department) : loc.consultantsCount(listed.length)),
                ),
                DtSegmented<DoctorSort>(
                  compact: true,
                  options: [(DoctorSort.rating, loc.sortTopRated), (DoctorSort.experience, loc.sortMostExperienced)],
                  selected: draft.sort,
                  onChanged: draft.setSort,
                ),
              ],
            ),
          ),
          for (final d in listed)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: _DoctorOption(doctor: d, selected: draft.doctorId == d.id, onTap: () => draft.chooseDoctor(d.id)),
            ),
          if (listed.isEmpty)
            DtEmpty(
              icon: PhosphorIconsRegular.userCircle,
              title: loc.noConsultantsInSpecialty(draft.department.isEmpty ? loc.thisSpecialty : draft.department),
              message: loc.noConsultantsListedMessage(hospital.name),
              action: DtButton(label: loc.showAllDepartments, variant: DtButtonVariant.ghost, onPressed: () => draft.setDepartment('')),
            ),
        ],
      ),
      bottom: DtActionBar(
        children: [
          Text(
            draft.doctor != null ? loc.nextPickSlot(draft.doctor!.name) : loc.selectConsultantToContinue,
            textAlign: TextAlign.center,
            style: DtText.meta,
          ),
          DtButton(
            label: loc.commonContinue,
            dimmed: draft.doctor == null,
            onPressed: () {
              if (draft.doctor == null) return showToast(context, loc.selectConsultantToContinue);
              Nav.go(Routes.pickTime);
            },
          ),
          DtButton(label: loc.commonCancel, variant: DtButtonVariant.quiet, height: 40, fontSize: 13, onPressed: () => Flows.abandonDraft(context)),
        ],
      ),
    );
  }
}

class _DoctorOption extends StatelessWidget {
  const _DoctorOption({required this.doctor, required this.selected, required this.onTap});

  final Doctor doctor;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      child: DtCard(
        onTap: onTap,
        semanticLabel: doctor.name,
        color: selected ? DtColors.pri50 : DtColors.sur,
        borderColor: selected ? DtColors.pri : DtColors.line,
        borderWidth: selected ? 2 : 1,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        child: Row(
          children: [
            DtAvatar(name: doctor.name, size: 50),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(doctor.name, style: DtText.h3),
                  Text('${doctor.role} · ${doctor.department}', style: DtText.meta),
                  const SizedBox(height: 4),
                  DoctorStats(doctor),
                ],
              ),
            ),
            const SizedBox(width: 12),
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: selected ? DtColors.pri : Colors.white,
                border: Border.all(color: selected ? DtColors.pri : DtColors.line2, width: 1.5),
              ),
              child: AnimatedOpacity(
                duration: const Duration(milliseconds: 150),
                opacity: selected ? 1 : 0,
                child: const Icon(Icons.check_rounded, size: 13, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
