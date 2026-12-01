import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../app/nav.dart';
import '../../app/routes.dart';
import '../../core/config.dart';
import '../../core/format.dart';
import '../../core/icons.dart';
import '../../core/theme.dart';
import '../../data/catalog.dart';
import '../../l10n/app_localizations.dart';
import '../../state/booking_draft.dart';
import '../../widgets/widgets.dart';

class DoctorProfileScreen extends StatelessWidget {
  const DoctorProfileScreen({super.key, required this.doctorId});

  final String doctorId;

  @override
  Widget build(BuildContext context) {
    final catalog = context.watch<Catalog>();
    final d = catalog.doctor(doctorId);
    final t = AppLocalizations.of(context)!;
    if (d == null) {
      return DtScreen(
        top: DtTopBar(title: t.doctorProfileTitle),
        body: DtScrollBody(
          children: [
            if (catalog.loading)
              const Center(child: Padding(padding: EdgeInsets.only(top: 60), child: DtSpinner()))
            else
              DtEmpty(icon: PhosphorIconsRegular.userCircle, title: t.doctorNotFound, message: t.mayHaveBeenRemoved),
          ],
        ),
      );
    }
    final hospitalName = d.hospitalName;

    return DtScreen(
      top: DtTopBar(
        title: t.doctorProfileTitle,
        actions: [
          DtIconButton(
            icon: PhosphorIconsRegular.shareNetwork,
            tooltip: t.share,
            onPressed: () async {
              await Clipboard.setData(
                ClipboardData(text: '${d.name}, ${d.role} at $hospitalName — book a consultation in the Doctrip app.'),
              );
              if (context.mounted) showToast(context, t.doctorDetailsCopied);
            },
          ),
        ],
      ),
      body: DtScrollBody(
        children: [
          DtCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DtAvatar(name: d.name, size: 68),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(d.name, style: DtText.h2),
                      const SizedBox(height: 1),
                      Text(d.role, style: DtText.sub),
                      Text(hospitalName, style: DtText.meta),
                      const SizedBox(height: 8),
                      DtWrap(
                        children: [
                          DtBadge(d.experience),
                          DtBadge(
                            '${d.ratingLabel} (${d.reviewCount})',
                            icon: PhosphorIconsFill.star,
                            fg: DtColors.warn,
                            bg: DtColors.warn100,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          DtCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(t.aboutDoctor, style: DtText.h3),
                const SizedBox(height: 8),
                Text(d.about, style: DtText.body),
              ],
            ),
          ),
          if (d.specialty.isNotEmpty) ...[
            DtSectionHead(t.specialty),
            DtWrap(children: [DtBadge(d.specialty, height: 30, horizontal: 12, fontSize: 12, bg: DtColors.pri100, fg: DtColors.pri700)]),
          ],
          DtSectionHead(t.languagesSpokenHeading),
          DtWrap(children: [for (final l in d.languages) DtBadge(l, height: 30, horizontal: 12, fontSize: 12)]),
          const SizedBox(height: 18),
          DtCard(
            color: DtColors.pri50,
            borderColor: DtColors.priBorder,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(t.consultationFee, style: DtText.h3)),
                    Text(Fmt.money(AppConfig.consultationFee), style: DtText.h2.copyWith(color: DtColors.pri700)),
                  ],
                ),
                const SizedBox(height: 4),
                Text(t.freeFirstOpinion, style: DtText.meta),
              ],
            ),
          ),
        ],
      ),
      bottom: DtActionBar(
        children: [
          DtButton(
            label: t.bookConsultation,
            icon: PhosphorIconsRegular.calendarBlank,
            onPressed: () {
              context.read<BookingDraft>().bookDoctor(d);
              Nav.go(Routes.pickDoctor);
            },
          ),
        ],
      ),
    );
  }
}
