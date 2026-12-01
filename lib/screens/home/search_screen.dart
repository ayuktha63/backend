import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/nav.dart';
import '../../app/routes.dart';
import '../../core/icons.dart';
import '../../core/theme.dart';
import '../../data/catalog.dart';
import '../../l10n/app_localizations.dart';
import '../../state/app_controllers.dart';
import '../../state/booking_draft.dart';
import '../../widgets/widgets.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _q = '';
  final Set<SearchKind> _expanded = {};

  List<String> _popular(AppLocalizations t) => [t.popularHeartBypass, t.popularIvf, t.popularHospitalsKochi, t.popularAyurveda];

  void _open(SearchHit hit) {
    context.read<RecentSearches>().add(_q.trim().length >= 2 ? _q : hit.name);
    switch (hit.kind) {
      case SearchKind.treatment:
        context.read<BookingDraft>().pickTreatment(hit.id);
        Nav.go(Routes.hospitals, HospitalsArgs(treatmentKey: hit.id));
      case SearchKind.hospital:
        Nav.go(Routes.hospital, HospitalArgs(hit.id));
      case SearchKind.doctor:
        Nav.go(Routes.doctor, hit.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    final recents = context.watch<RecentSearches>();
    final active = _q.trim().length >= 2;
    final hits = context.watch<Catalog>().search(_q);
    final t = AppLocalizations.of(context)!;

    return DtScreen(
      top: DtTopBar(
        center: DtSearchBox(
          value: _q,
          height: 42,
          radius: 12,
          iconSize: 17,
          autofocus: true,
          placeholder: t.searchPlaceholder,
          onChanged: (v) => setState(() => _q = v),
          onSubmitted: (v) => context.read<RecentSearches>().add(v),
        ),
        actions: [
          DtButton(
            label: t.commonCancel,
            small: true,
            expand: false,
            variant: DtButtonVariant.quiet,
            onPressed: () => _q.isEmpty ? Nav.back() : setState(() => _q = ''),
          ),
        ],
      ),
      body: DtScrollBody(lastInColumn: true, children: active ? _results(hits, t) : _suggestions(recents, t)),
    );
  }

  List<Widget> _suggestions(RecentSearches recents, AppLocalizations t) => [
    if (recents.items.isNotEmpty) ...[
      DtOver(t.recentSearches),
      const SizedBox(height: 10),
      DtWrap(
        children: [
          for (final r in recents.items)
            DtChip(
              label: r,
              onTap: () => setState(() => _q = r),
              trailing: Semantics(
                button: true,
                label: t.commonRemove(r),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => recents.remove(r),
                  child: const Padding(padding: EdgeInsets.all(4), child: Icon(PhosphorIconsRegular.x)),
                ),
              ),
            ),
        ],
      ),
      const SizedBox(height: 24),
    ],
    DtOver(t.popularSearches),
    const SizedBox(height: 10),
    DtListGroup(
      children: [
        for (final p in _popular(t))
          DtListItem(
            onTap: () => setState(() => _q = p),
            showChevron: false,
            leading: const DtGlyph(
              size: 34,
              color: DtColors.sur4,
              child: Icon(PhosphorIconsRegular.trendUp, size: 16, color: DtColors.ink500),
            ),
            trailing: const Icon(PhosphorIconsRegular.arrowUpRight, size: 15, color: DtColors.ink300),
            child: Text(p, style: DtText.h3),
          ),
      ],
    ),
  ];

  List<Widget> _results(List<SearchHit> hits, AppLocalizations t) {
    if (hits.isEmpty) {
      return [
        DtEmpty(
          icon: PhosphorIconsRegular.magnifyingGlass,
          message: t.noSearchMatches(_q.trim()),
        ),
      ];
    }
    final groups = [(SearchKind.treatment, t.groupTreatments), (SearchKind.hospital, t.groupHospitals), (SearchKind.doctor, t.groupDoctors)];
    return [
      for (final g in groups)
        if (hits.any((h) => h.kind == g.$1)) _group(g.$1, g.$2, hits.where((h) => h.kind == g.$1).toList(), t),
    ];
  }

  Widget _group(SearchKind kind, String title, List<SearchHit> items, AppLocalizations t) {
    final expanded = _expanded.contains(kind);
    final shown = expanded ? items : items.take(3).toList();
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              children: [
                Expanded(child: DtOver('$title · ${items.length}')),
                if (items.length > 3)
                  DtLink(
                    expanded ? t.showLess : t.seeAll,
                    size: 12,
                    onTap: () => setState(() => expanded ? _expanded.remove(kind) : _expanded.add(kind)),
                  ),
              ],
            ),
          ),
          DtListGroup(
            children: [
              for (final h in shown)
                DtListItem(
                  onTap: () => _open(h),
                  leading: DtGlyph(size: 36, color: h.glyph.tint, child: SpecialtyIcon(h.glyph, size: 19)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(h.name, style: DtText.h3),
                      Text(h.meta, style: DtText.meta, maxLines: 1, overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
