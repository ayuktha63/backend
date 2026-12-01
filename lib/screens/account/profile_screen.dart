import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../app/nav.dart';
import '../../app/routes.dart';
import '../../core/icons.dart';
import '../../core/theme.dart';
import '../../data/catalog.dart';
import '../../l10n/app_localizations.dart';
import '../../state/app_controllers.dart';
import '../../state/locale_controller.dart';
import '../../state/session_controller.dart';
import '../../widgets/widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _comingSoon(BuildContext context, String label) => showInfoSheet(context, title: label, body: AppLocalizations.of(context)!.comingSoonSheetBody);

  static const _languageNames = {'en': 'English', 'hi': 'हिन्दी', 'ml': 'മലയാളം', 'ar': 'العربية'};

  void _pickLanguage(BuildContext context) {
    final controller = context.read<LocaleController>();
    final t = AppLocalizations.of(context)!;
    showDtSheet(
      context,
      builder: (sheet) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(t.chooseLanguage, style: DtText.h2),
          const SizedBox(height: 14),
          DtListGroup(
            children: [
              for (final locale in supportedLocales)
                DtListItem(
                  onTap: () {
                    controller.setLocale(locale);
                    Navigator.of(sheet).pop();
                  },
                  showChevron: false,
                  trailing: locale.languageCode == controller.locale.languageCode
                      ? const Icon(PhosphorIconsFill.checkCircle, size: 20, color: DtColors.pri)
                      : null,
                  child: Text(_languageNames[locale.languageCode] ?? locale.languageCode, style: DtText.h3),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _editProfile(BuildContext context) async {
    final session = context.read<SessionController>();
    final user = session.user;
    if (user == null) return Nav.go(Routes.auth);
    var name = user.name;
    var email = user.email;
    String? error;
    final t = AppLocalizations.of(context)!;
    await showDtSheet(
      context,
      builder: (sheet) => StatefulBuilder(
        builder: (sheet, setSheet) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(t.personalInformation, style: DtText.h2),
            const SizedBox(height: 18),
            DtFieldLabel(t.fullName),
            DtTextField(value: name, textCapitalization: TextCapitalization.words, onChanged: (v) => name = v),
            const SizedBox(height: 14),
            DtFieldLabel(t.email),
            DtTextField(value: email, keyboardType: TextInputType.emailAddress, onChanged: (v) => email = v, invalid: error != null),
            if (error != null) DtErrorText(error!),
            const SizedBox(height: 14),
            DtFieldLabel(t.mobile),
            Text(t.mobileValue(user.mobile), style: DtText.sub),
            const SizedBox(height: 24),
            DtButton(
              label: t.commonSave,
              onPressed: () async {
                if (name.trim().isEmpty || !RegExp(r'^[^@\s]+@[^@\s]+\.[a-z]{2,}$', caseSensitive: false).hasMatch(email.trim())) {
                  setSheet(() => error = t.enterNameAndValidEmail);
                  return;
                }
                await session.updateProfile(name: name, email: email);
                if (sheet.mounted) Navigator.of(sheet).pop();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _savedHospitals(BuildContext context) {
    final saved = context.read<SavedController>();
    final hospitals = context.read<Catalog>().hospitals.where((h) => saved.isSaved(h.id)).toList();
    final t = AppLocalizations.of(context)!;
    showDtSheet(
      context,
      builder: (sheet) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(t.savedHospitalsTitle, style: DtText.h2),
          const SizedBox(height: 14),
          if (hospitals.isEmpty)
            Text(t.savedHospitalsEmpty, style: DtText.body)
          else
            DtListGroup(
              children: [
                for (final h in hospitals)
                  DtListItem(
                    onTap: () {
                      Navigator.of(sheet).pop();
                      Nav.go(Routes.hospital, HospitalArgs(h.id));
                    },
                    leading: HospitalThumb(name: h.name, width: 40, height: 40, radius: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(h.name, style: DtText.h3),
                        Text(h.city, style: DtText.meta),
                      ],
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionController>();
    final guest = session.isGuest || !session.isAuthed;
    final user = session.user;
    final t = AppLocalizations.of(context)!;

    final sections = <(String, List<(String, IconData, VoidCallback)>)>[
      (
        t.accountSection,
        [
          (t.personalInformation, PhosphorIconsRegular.user, () => guest ? Nav.go(Routes.auth) : _editProfile(context)),
          (t.medicalProfile, PhosphorIconsRegular.firstAidKit, () => _comingSoon(context, t.medicalProfile)),
          (t.savedDocuments, PhosphorIconsRegular.fileText, () => _comingSoon(context, t.savedDocuments)),
          (t.savedHospitalsAndDoctors, PhosphorIconsRegular.heart, () => _savedHospitals(context)),
        ],
      ),
      (
        t.bookingsSection,
        [
          (t.myBookings, PhosphorIconsRegular.calendarBlank, () => Nav.jump(Routes.bookings)),
          (t.paymentHistory, PhosphorIconsRegular.receipt, () => _comingSoon(context, t.paymentHistory)),
          (t.downloadInvoices, PhosphorIconsRegular.downloadSimple, () => _comingSoon(context, t.downloadInvoices)),
        ],
      ),
      (
        t.preferencesSection,
        [
          (t.notifications, PhosphorIconsRegular.bell, () => Nav.go(Routes.notifications)),
          (t.language, PhosphorIconsRegular.translate, () => _pickLanguage(context)),
          (t.currency, PhosphorIconsRegular.currencyInr, () => _comingSoon(context, t.currency)),
        ],
      ),
      (
        t.supportSection,
        [
          (t.helpCentre, PhosphorIconsRegular.question, () => _comingSoon(context, t.helpCentre)),
          (t.contactUs, PhosphorIconsRegular.headset, () => Nav.jump(Routes.support)),
          (t.termsOfService, PhosphorIconsRegular.scroll, () => _comingSoon(context, t.termsOfService)),
          (t.privacyPolicy, PhosphorIconsRegular.lockSimple, () => _comingSoon(context, t.privacyPolicy)),
        ],
      ),
    ];

    return DtScreen(
      top: DtTopBar(title: t.profileTitle, showBack: false),
      body: DtScrollBody(
        children: [
          DtCard(
            child: Row(
              children: [
                SizedBox(
                  width: 66,
                  height: 66,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      if (guest)
                        Container(
                          width: 64,
                          height: 64,
                          decoration: const BoxDecoration(color: DtColors.sur4, shape: BoxShape.circle),
                          child: const Icon(PhosphorIconsRegular.user, size: 28, color: DtColors.ink400),
                        )
                      else
                        DtAvatar(name: user!.name, size: 64),
                      Positioned(
                        right: -2,
                        bottom: -2,
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            color: DtColors.pri,
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Icon(PhosphorIconsFill.camera, size: 11, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(guest ? t.guest : user!.name, style: DtText.h2),
                      Text(guest ? t.notSignedIn : user!.email, style: DtText.meta),
                      const SizedBox(height: 4),
                      DtLink(
                        guest ? t.logInOrSignUp : t.editProfile,
                        size: 12.5,
                        onTap: () => guest ? Nav.go(Routes.auth) : _editProfile(context),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          for (final s in sections) ...[
            Padding(padding: const EdgeInsets.fromLTRB(0, 20, 0, 8), child: DtOver(s.$1)),
            DtListGroup(
              children: [
                for (final r in s.$2)
                  DtListItem(
                    onTap: r.$3,
                    leading: DtGlyph(
                      size: 34,
                      color: DtColors.sur4,
                      child: Icon(r.$2, size: 17, color: DtColors.ink500),
                    ),
                    child: Text(r.$1, style: DtText.h3),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 24),
          DtButton(
            label: guest ? t.logInOrSignUp : t.logOut,
            variant: DtButtonVariant.ghost,
            foreground: guest ? DtColors.pri : DtColors.err,
            onPressed: () async {
              if (guest) return Nav.go(Routes.auth);
              await session.logout();
              Nav.jump(Routes.onboarding);
            },
          ),
          if (!guest)
            DtHint(
              t.deleteAccount,
              align: TextAlign.center,
              top: 14,
              onTap: () async {
                final ok = await showConfirmSheet(
                  context,
                  title: t.deleteAccountTitle,
                  body: t.deleteAccountBody,
                  actionLabel: t.deleteAccount,
                  closeLabel: t.keepMyAccount,
                  destructive: true,
                );
                if (!ok) return;
                await session.deleteAccount();
                Nav.jump(Routes.onboarding);
              },
            ),
        ],
      ),
      bottom: const DtTabBar(active: DtTab.profile),
    );
  }
}
