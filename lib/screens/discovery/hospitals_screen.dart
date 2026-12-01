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
import '../../state/app_controllers.dart';
import '../../widgets/widgets.dart';

class HospitalsScreen extends StatefulWidget {
  const HospitalsScreen({super.key, required this.args});

  final HospitalsArgs args;

  @override
  State<HospitalsScreen> createState() => _HospitalsScreenState();
}

class _HospitalsScreenState extends State<HospitalsScreen> {
  late String? _treatmentKey = widget.args.treatmentKey;
  late String? _department = widget.args.department;
  double _minRating = 0;
  final Set<String> _accreditations = {};

  List<Hospital> _results(BuildContext context) => context
      .watch<Catalog>()
      .hospitalsOffering(treatmentKey: _treatmentKey, department: _department)
      .where((h) => h.rating >= _minRating)
      .where((h) => _accreditations.every(h.accreditations.contains))
      .toList();

  void _clearFilters() => setState(() {
    _minRating = 0;
    _accreditations.clear();
  });

  void _openFilters() {
    final t = AppLocalizations.of(context)!;
    showDtSheet(
      context,
      builder: (sheet) => StatefulBuilder(
        builder: (sheet, setSheet) {
          void update(VoidCallback fn) {
            setState(fn);
            setSheet(() {});
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(t.filtersTitle, style: DtText.h2),
              const SizedBox(height: 18),
              DtOver(t.rating),
              const SizedBox(height: 8),
              DtWrap(
                children: [
                  for (final r in [(0.0, t.anyRating), (4.0, '4.0+'), (4.5, '4.5+')])
                    DtChip(label: r.$2, selected: _minRating == r.$1, onTap: () => update(() => _minRating = r.$1)),
                ],
              ),
              const SizedBox(height: 18),
              DtOver(t.accreditation),
              const SizedBox(height: 8),
              DtWrap(
                children: [
                  for (final a in const ['NABH', 'JCI'])
                    DtChip(
                      label: a,
                      selected: _accreditations.contains(a),
                      onTap: () => update(() => _accreditations.contains(a) ? _accreditations.remove(a) : _accreditations.add(a)),
                    ),
                ],
              ),
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(
                    child: DtButton(
                      label: t.commonClearAll,
                      variant: DtButtonVariant.ghost,
                      onPressed: () {
                        _clearFilters();
                        Navigator.of(sheet).pop();
                      },
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: DtButton(label: t.commonShowResults(_results(context).length), onPressed: () => Navigator.of(sheet).pop()),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final saved = context.watch<SavedController>();
    final catalog = context.watch<Catalog>();
    final results = _results(context);
    final contextLabel = _treatmentKey != null ? catalog.treatment(_treatmentKey)?.name : _department;
    final t = AppLocalizations.of(context)!;

    Widget removable(String label, VoidCallback onRemove) =>
        DtChip(label: label, selected: true, onTap: onRemove, trailing: const Icon(PhosphorIconsRegular.x));

    return DtScreen(
      top: DtTopBar(
        center: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(t.hospitalsTitle, style: DtText.topTitle),
            Row(
              children: [
                const Icon(PhosphorIconsFill.mapPin, size: 11, color: DtColors.pri),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    t.hospitalsLocation(results.length),
                    style: DtText.meta,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          DtIconButton(icon: PhosphorIconsRegular.magnifyingGlass, tooltip: t.commonSearch, onPressed: () => Nav.go(Routes.search)),
          DtIconButton(
            icon: PhosphorIconsRegular.funnel,
            tooltip: t.commonFilters,
            dot: _minRating > 0 || _accreditations.isNotEmpty,
            onPressed: _openFilters,
          ),
        ],
      ),
      body: DtScrollBody(
        children: [
          if (contextLabel != null || _minRating > 0 || _accreditations.isNotEmpty) ...[
            DtChipRow(
              children: [
                if (contextLabel != null)
                  removable(
                    contextLabel,
                    () => setState(() {
                      _treatmentKey = null;
                      _department = null;
                    }),
                  ),
                if (_minRating > 0) removable('${_minRating.toStringAsFixed(1)}+ ${t.rating.toLowerCase()}', () => setState(() => _minRating = 0)),
                for (final a in _accreditations) removable(a, () => setState(() => _accreditations.remove(a))),
              ],
            ),
            const SizedBox(height: 12),
          ],
          for (final h in results)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: DtCard(
                padding: const EdgeInsets.all(10),
                onTap: () => Nav.go(Routes.hospital, HospitalArgs(h.id)),
                semanticLabel: h.name,
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 100),
                        child: HospitalThumb(name: h.name),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(h.name, style: DtText.h3),
                                      const SizedBox(height: 1),
                                      Text(h.type, style: DtText.meta),
                                      Text(h.city, style: DtText.meta),
                                    ],
                                  ),
                                ),
                                Transform.translate(
                                  offset: const Offset(4, -4),
                                  child: DtIconButton(
                                    icon: saved.isSaved(h.id) ? PhosphorIconsFill.heart : PhosphorIconsRegular.heart,
                                    color: saved.isSaved(h.id) ? DtColors.pri : DtColors.ink400,
                                    size: 32,
                                    iconSize: 17,
                                    tooltip: saved.isSaved(h.id) ? t.removeFromSaved : t.saveHospital,
                                    onPressed: () => saved.toggle(h.id),
                                  ),
                                ),
                              ],
                            ),
                            const Spacer(),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Expanded(
                                  child: DtRating(rating: h.ratingLabel, reviews: t.ratingReviews(h.reviewCount)),
                                ),
                                const SizedBox(width: 8),
                                Text.rich(
                                  TextSpan(
                                    text: '${t.commonFrom} ',
                                    style: DtText.meta,
                                    children: [
                                      TextSpan(
                                        text: Fmt.money(catalog.priceFromForHospital(h.id)),
                                        style: DtText.of(14, weight: FontWeight.w800),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          if (results.isEmpty)
            DtEmpty(
              icon: PhosphorIconsRegular.hospital,
              title: t.noHospitalsMatch,
              message: t.noHospitalsMatchMessage,
              action: DtButton(label: t.commonClearFilters, variant: DtButtonVariant.ghost, expand: false, onPressed: _clearFilters),
            )
          else
            Padding(
              padding: const EdgeInsets.fromLTRB(0, 6, 0, 4),
              child: Text(
                results.length == 1 ? t.showingOnlyMatch : t.showingAllHospitals(results.length),
                textAlign: TextAlign.center,
                style: DtText.meta,
              ),
            ),
        ],
      ),
      bottom: const DtTabBar(active: DtTab.home),
    );
  }
}
