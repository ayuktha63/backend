import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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

class TreatmentsScreen extends StatefulWidget {
  const TreatmentsScreen({super.key});

  @override
  State<TreatmentsScreen> createState() => _TreatmentsScreenState();
}

class _TreatmentsScreenState extends State<TreatmentsScreen> {
  String _q = '';

  void _pickSpecialty(String name) {
    context.read<BookingDraft>().pickSpecialty(name);
    Nav.go(Routes.hospitals, HospitalsArgs(department: name));
  }

  void _pickTreatment(Treatment t) {
    context.read<BookingDraft>().pickTreatment(t.key);
    Nav.go(Routes.hospitals, HospitalsArgs(treatmentKey: t.key));
  }

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<Catalog>();
    final loading = catalog.loading && !catalog.loaded;
    final q = _q.trim().toLowerCase();
    final specialties = Catalog.specialties.where((s) => q.isEmpty || s.name.toLowerCase().contains(q)).toList();
    final treatments = catalog.treatments.where((t) => q.isEmpty || '${t.name} ${t.department}'.toLowerCase().contains(q)).toList();
    final total = Catalog.specialties.length;
    final t = AppLocalizations.of(context)!;

    return DtScreen(
      top: DtTopBar(title: t.findTreatmentTitle),
      body: DtScrollBody(
        lastInColumn: true,
        children: [
          Text(t.whatCareNeeded, style: DtText.h1),
          const SizedBox(height: 6),
          Text(t.browseBySpecialtySub, style: DtText.sub),
          const SizedBox(height: 16),
          DtSearchBox(
            value: _q,
            iconSize: 18,
            placeholder: t.searchSpecialtiesTreatments,
            onChanged: (v) => setState(() => _q = v),
            trailing: _q.trim().isEmpty
                ? null
                : DtIconButton(
                    icon: PhosphorIconsRegular.x,
                    iconSize: 15,
                    size: 34,
                    tooltip: t.clearSearch,
                    onPressed: () => setState(() => _q = ''),
                  ),
          ),
          if (catalog.error != null) ...[
            const SizedBox(height: 24),
            DtEmpty(icon: PhosphorIconsRegular.warningCircle, title: t.couldNotLoadTreatments, message: catalog.error!),
          ] else if (loading)
            ..._skeleton()
          else ...[
            DtSectionHead(
              t.browseBySpecialty,
              trailing: Text(specialties.length == total ? t.specialtiesCount(total) : t.specialtiesOfTotal(specialties.length, total), style: DtText.meta),
            ),
            _grid([
              for (final s in specialties)
                DtPressable(
                  onTap: () => _pickSpecialty(s.name),
                  semanticLabel: s.name,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
                    decoration: BoxDecoration(
                      color: DtColors.sur,
                      borderRadius: BorderRadius.circular(15),
                      border: Border.all(color: DtColors.line),
                      boxShadow: DtShadows.xs,
                    ),
                    child: Column(
                      children: [
                        DtGlyph(size: 42, color: s.tint, child: SpecialtyIcon(s)),
                        const SizedBox(height: 8),
                        Text(
                          s.name,
                          textAlign: TextAlign.center,
                          style: DtText.of(11, lineHeight: 14, weight: FontWeight.w700),
                        ),
                      ],
                    ),
                  ),
                ),
            ]),
            if (specialties.isEmpty) ...[const SizedBox(height: 12), Text(t.noSpecialtyMatches, style: DtText.sub)],
            const SizedBox(height: 12),
            DtButton(
              variant: DtButtonVariant.ghost,
              height: 44,
              fontSize: 13.5,
              onPressed: () => showInfoSheet(
                context,
                title: t.allSpecialties,
                body: t.allSpecialtiesBody,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(t.allSpecialties, style: DtText.button.copyWith(fontSize: 13.5)),
                  const SizedBox(width: 8),
                  const Icon(PhosphorIconsRegular.caretRight, size: 14, color: DtColors.ink800),
                ],
              ),
            ),
            DtSectionHead(t.treatmentPackages, trailing: Text(t.fixedPriceStayIncluded, style: DtText.meta)),
            for (final tr in treatments)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: DtCard(
                  padding: const EdgeInsets.all(10),
                  onTap: () => _pickTreatment(tr),
                  semanticLabel: tr.name,
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: SizedBox(
                          width: 82,
                          height: 82,
                          child: tr.image != null
                              ? Image.asset(tr.image!, fit: BoxFit.cover)
                              : ColoredBox(
                                  color: Catalog.glyphFor(tr.department).tint,
                                  child: Center(child: SpecialtyIcon(Catalog.glyphFor(tr.department), size: 34)),
                                ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(tr.name, style: DtText.h3),
                            const SizedBox(height: 2),
                            Text('${tr.department} · ${tr.stay}', style: DtText.meta),
                            const SizedBox(height: 8),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                Text(t.commonFrom.toLowerCase(), style: DtText.meta),
                                const SizedBox(width: 4),
                                Text(Fmt.money(tr.price), style: DtText.of(15, weight: FontWeight.w800, spacing: -0.3)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      const DtGlyph(
                        size: 32,
                        color: DtColors.pri100,
                        child: Icon(PhosphorIconsRegular.arrowRight, size: 15, color: DtColors.pri),
                      ),
                    ],
                  ),
                ),
              ),
            if (treatments.isEmpty)
              DtEmpty(
                icon: PhosphorIconsRegular.magnifyingGlass,
                message: t.noTreatmentMatches(_q.trim()),
              ),
            DtHint(t.photoCreditsTreatments, top: 4),
          ],
        ],
      ),
    );
  }

  List<Widget> _skeleton() => [
    const Padding(
      padding: EdgeInsets.fromLTRB(0, 24, 0, 12),
      child: FractionallySizedBox(alignment: Alignment.centerLeft, widthFactor: .42, child: DtSkeleton(height: 14)),
    ),
    _grid(List.generate(6, (_) => const DtSkeleton(height: 92, radius: 15))),
    const Padding(
      padding: EdgeInsets.fromLTRB(0, 24, 0, 12),
      child: FractionallySizedBox(alignment: Alignment.centerLeft, widthFactor: .36, child: DtSkeleton(height: 14)),
    ),
    for (var i = 0; i < 3; i++) const Padding(padding: EdgeInsets.only(bottom: 10), child: DtSkeleton(height: 92, radius: 16)),
  ];

  Widget _grid(List<Widget> tiles) {
    return Column(
      children: [
        for (var row = 0; row < tiles.length; row += 3) ...[
          if (row > 0) const SizedBox(height: 10),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = row; i < row + 3; i++) ...[
                  if (i > row) const SizedBox(width: 10),
                  Expanded(child: i < tiles.length ? tiles[i] : const SizedBox()),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}
