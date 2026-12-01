import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../app/nav.dart';
import '../../app/routes.dart';
import '../../core/format.dart';
import '../../core/icons.dart';
import '../../core/theme.dart';
import '../../data/catalog.dart';
import '../../data/models.dart';
import '../../l10n/app_localizations.dart';
import '../../state/app_controllers.dart';
import '../../state/booking_draft.dart';
import '../../widgets/widgets.dart';

class HospitalDetailScreen extends StatefulWidget {
  const HospitalDetailScreen({super.key, required this.args});

  final HospitalArgs args;

  @override
  State<HospitalDetailScreen> createState() => _HospitalDetailScreenState();
}

class _HospitalDetailScreenState extends State<HospitalDetailScreen> {
  late String _tab = widget.args.tab;
  bool _readMore = false;

  List<(String, IconData)> _tabs(AppLocalizations t) => [
    (t.tabOverview, PhosphorIconsRegular.info),
    (t.tabDoctors, PhosphorIconsRegular.userCircle),
    (t.tabTreatments, PhosphorIconsRegular.firstAidKit),
    (t.tabFacilities, PhosphorIconsRegular.heart),
    (t.tabReviews, PhosphorIconsRegular.chatCircleDots),
  ];

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<Catalog>();
    final h = catalog.hospital(widget.args.id);
    final saved = context.watch<SavedController>();
    final t = AppLocalizations.of(context)!;
    // Tab keys stay in English internally (matched against widget.args.tab and the
    // switch below); only the on-screen label is localized.
    final tabKeys = ['Overview', 'Doctors', 'Treatments', 'Facilities', 'Reviews'];
    final labels = _tabs(t);
    final tabs = [for (var i = 0; i < tabKeys.length; i++) (tabKeys[i], labels[i].$1, labels[i].$2)];

    if (h == null) {
      return DtScreen(
        top: DtTopBar(title: t.hospitalTitle),
        body: DtScrollBody(
          children: [
            if (catalog.loading)
              const Center(child: Padding(padding: EdgeInsets.only(top: 60), child: DtSpinner()))
            else
              DtEmpty(icon: PhosphorIconsRegular.hospital, title: t.hospitalNotFound, message: t.mayHaveBeenRemoved),
          ],
        ),
      );
    }
    final isSaved = saved.isSaved(h.id);

    return DtScreen(
      top: DtTopBar(
        title: t.hospitalTitle,
        actions: [
          DtIconButton(
            icon: isSaved ? PhosphorIconsFill.heart : PhosphorIconsRegular.heart,
            color: isSaved ? DtColors.pri : DtColors.ink700,
            tooltip: isSaved ? t.removeFromSaved : t.saveHospital,
            onPressed: () => saved.toggle(h.id),
          ),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: DtMedia(
              height: 190,
              radius: 0,
              placeholderIcon: PhosphorIconsFill.hospital,
              caption: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    h.name,
                    style: DtText.of(21, weight: FontWeight.w800, color: Colors.white, spacing: -0.5),
                  ),
                  const SizedBox(height: 2),
                  Text(h.type, style: DtText.of(12.5, color: Colors.white.withValues(alpha: .8))),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 14,
                    runSpacing: 4,
                    children: [
                      _heroFact(PhosphorIconsFill.mapPin, Colors.white, h.city),
                      _heroFact(PhosphorIconsFill.star, const Color(0xFFFFC857), h.ratingLabel, suffix: ' ${t.ratingReviews(h.reviewCount)}'),
                      for (final a in h.accreditations) _heroFact(PhosphorIconsFill.sealCheck, const Color(0xFF9FC8FF), a),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SliverPersistentHeader(
            pinned: true,
            delegate: _TabsHeader(tabs: tabs, selected: _tab, onSelect: (key) => setState(() => _tab = key)),
          ),
          SliverPadding(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 48 + MediaQuery.paddingOf(context).bottom * .5),
            sliver: SliverList.list(
              children: switch (_tab) {
                'Doctors' => _doctors(h, catalog),
                'Treatments' => _treatments(h, catalog, t),
                'Facilities' => _facilities(h, t),
                'Reviews' => _reviews(h, t),
                _ => _overview(h, catalog, t),
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _heroFact(IconData icon, Color iconColor, String text, {String? suffix}) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Icon(icon, size: 12, color: iconColor),
      const SizedBox(width: 4),
      Text(
        text,
        style: DtText.of(12, weight: FontWeight.w600, color: Colors.white),
      ),
      if (suffix != null)
        Text(
          suffix,
          style: DtText.of(12, weight: FontWeight.w600, color: Colors.white.withValues(alpha: .72)),
        ),
    ],
  );

  List<Widget> _overview(Hospital h, Catalog catalog, AppLocalizations loc) => [
    Text(loc.aboutHospital, style: DtText.h2),
    const SizedBox(height: 8),
    AnimatedSize(
      duration: const Duration(milliseconds: 200),
      alignment: Alignment.topCenter,
      child: Text(h.about, style: DtText.body, maxLines: _readMore ? null : 3, overflow: _readMore ? null : TextOverflow.ellipsis),
    ),
    Align(
      alignment: Alignment.centerLeft,
      child: DtButton(
        label: _readMore ? loc.readLess : loc.readMore,
        small: true,
        expand: false,
        variant: DtButtonVariant.quiet,
        padding: EdgeInsets.zero,
        onPressed: () => setState(() => _readMore = !_readMore),
      ),
    ),
    const SizedBox(height: 12),
    DtCard(
      color: DtColors.pri50,
      borderColor: DtColors.priBorder,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          DtOver(loc.estimatedTreatmentCost, color: DtColors.pri700),
          const SizedBox(height: 6),
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text(loc.commonFrom, style: DtText.meta),
              const SizedBox(width: 8),
              Text(Fmt.money(catalog.priceFromForHospital(h.id)), style: DtText.display.copyWith(fontSize: 25, height: 30 / 25)),
            ],
          ),
          Text(loc.includingStayCharges, style: DtText.meta),
          const SizedBox(height: 14),
          DtButton(
            label: loc.findADoctor,
            icon: PhosphorIconsRegular.userCircle,
            onPressed: () {
              context.read<BookingDraft>().startAtHospital(h.id);
              Nav.go(Routes.pickDoctor);
            },
          ),
        ],
      ),
    ),
  ];

  List<Widget> _doctors(Hospital h, Catalog catalog) => [
    DtListGroup(
      children: [
        for (final d in catalog.doctorsAt(h.id))
          DtListItem(
            onTap: () => Nav.go(Routes.doctor, d.id),
            leading: DtAvatar(name: d.name),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(d.name, style: DtText.h3),
                Text('${d.role} · ${d.department}', style: DtText.meta),
                const SizedBox(height: 4),
                DoctorStats(d),
              ],
            ),
          ),
      ],
    ),
  ];

  List<Widget> _treatments(Hospital h, Catalog catalog, AppLocalizations loc) => [
    DtListGroup(
      children: [
        for (final t in catalog.treatmentsAt(h.id))
          DtListItem(
            onTap: () {
              context.read<BookingDraft>()
                ..pickTreatment(t.key)
                ..startAtHospital(h.id);
              Nav.go(Routes.pickDoctor);
            },
            trailing: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(loc.commonFrom, style: DtText.meta),
                Text(Fmt.money(t.price), style: DtText.of(14, weight: FontWeight.w800)),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.name, style: DtText.h3),
                Text(t.department, style: DtText.meta),
              ],
            ),
          ),
      ],
    ),
  ];

  List<Widget> _facilities(Hospital h, AppLocalizations loc) => [
    DtMedia(
      height: 150,
      radius: 16,
      placeholderIcon: PhosphorIconsFill.mapTrifold,
      semanticLabel: 'Get directions to ${h.name}',
      onTap: () async {
        final uri = Uri.https('www.google.com', '/maps/search/', {'api': '1', 'query': '${h.name} ${h.city}'});
        final ok = await launchUrl(uri, mode: LaunchMode.externalApplication);
        if (!ok && mounted) showToast(context, loc.couldntOpenMaps);
      },
      caption: Row(
        children: [
          const Icon(PhosphorIconsFill.mapPin, size: 14, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            loc.getDirections,
            style: DtText.of(13, weight: FontWeight.w700, color: Colors.white),
          ),
        ],
      ),
    ),
    const SizedBox(height: 14),
    if (h.languages.isNotEmpty)
      DtCard(
        child: Row(
          children: [
            const Icon(PhosphorIconsRegular.translate, size: 16, color: DtColors.pri),
            const SizedBox(width: 10),
            Expanded(child: Text(loc.languagesSpoken(h.languages), style: DtText.of(12.5, lineHeight: 17))),
          ],
        ),
      )
    else
      DtEmpty(icon: PhosphorIconsRegular.heart, message: loc.facilitiesEmpty),
  ];

  List<Widget> _reviews(Hospital h, AppLocalizations loc) => [
    DtCard(
      child: Row(
        children: [
          const Icon(PhosphorIconsFill.star, size: 16, color: DtColors.star),
          const SizedBox(width: 8),
          Text(loc.reviewsRating(h.ratingLabel), style: DtText.h3),
          const SizedBox(width: 6),
          Text(loc.ratingReviews(h.reviewCount), style: DtText.meta),
        ],
      ),
    ),
    const SizedBox(height: 12),
    DtEmpty(icon: PhosphorIconsRegular.chatCircleDots, message: loc.reviewsEmpty),
  ];
}

class _TabsHeader extends SliverPersistentHeaderDelegate {
  _TabsHeader({required this.tabs, required this.selected, required this.onSelect});

  /// (key, localized label, icon) — `key` drives selection and the content switch;
  /// the label is what's shown and is the only part that changes with locale.
  final List<(String, String, IconData)> tabs;
  final String selected;
  final ValueChanged<String> onSelect;

  @override
  double get minExtent => 44;

  @override
  double get maxExtent => 44;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: .94),
            border: const Border(bottom: BorderSide(color: DtColors.line)),
          ),
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              for (final t in tabs)
                DtPressable(
                  onTap: () => onSelect(t.$1),
                  scale: 1,
                  selected: t.$1 == selected,
                  semanticLabel: t.$2,
                  child: Stack(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
                        child: Row(
                          children: [
                            Icon(t.$3, size: 15, color: t.$1 == selected ? DtColors.pri : DtColors.ink500),
                            const SizedBox(width: 6),
                            Text(
                              t.$2,
                              style: DtText.of(
                                12.5,
                                weight: t.$1 == selected ? FontWeight.w600 : FontWeight.w400,
                                color: t.$1 == selected ? DtColors.pri : DtColors.ink500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        left: 12,
                        right: 12,
                        bottom: 0,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 150),
                          height: 2,
                          decoration: BoxDecoration(
                            color: t.$1 == selected ? DtColors.pri : Colors.transparent,
                            borderRadius: const BorderRadius.vertical(top: Radius.circular(2)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  bool shouldRebuild(_TabsHeader old) => old.selected != selected;
}
