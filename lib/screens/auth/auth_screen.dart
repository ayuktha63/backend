import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../app/flows.dart';
import '../../app/nav.dart';
import '../../app/routes.dart';
import '../../core/format.dart';
import '../../core/icons.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../state/booking_draft.dart';
import '../../state/session_controller.dart';
import '../../widgets/widgets.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key, this.signUp = false});

  final bool signUp;

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  late bool _signUp = widget.signUp;
  String _loginId = '';
  String _loginPw = '';
  bool _showPw = false;
  String _loginErr = '';
  bool _busy = false;

  SessionController get _session => context.read<SessionController>();

  Future<void> _login() async {
    setState(() => _busy = true);
    final err = await _session.login(_loginId, _loginPw);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _loginErr = err ?? '';
    });
    if (err == null) Flows.finishAuth(context);
  }

  Future<void> _otpLogin() async {
    if (_loginId.trim().isEmpty) {
      setState(() => _loginErr = AppLocalizations.of(context)!.enterEmailOrMobileForCode);
      return;
    }
    setState(() {
      _loginErr = '';
      _busy = true;
    });
    final err = await _session.startOtpLogin(_loginId);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _loginErr = err ?? '';
    });
    if (err == null) Nav.go(Routes.otp);
  }

  Future<void> _register() async {
    FocusScope.of(context).unfocus();
    setState(() => _busy = true);
    final ok = await _session.submitRegistration();
    if (!mounted) return;
    setState(() => _busy = false);
    if (ok) Nav.go(Routes.otp);
  }

  void _forgotPassword() {
    final t = AppLocalizations.of(context)!;
    showDtSheet(
      context,
      builder: (sheet) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(t.resetPasswordTitle, style: DtText.h2),
          const SizedBox(height: 8),
          Text(t.resetPasswordBody, style: DtText.body),
          const SizedBox(height: 20),
          DtButton(
            label: t.sendMeACode,
            onPressed: () {
              Navigator.of(sheet).pop();
              _otpLogin();
            },
          ),
          const SizedBox(height: 10),
          DtButton(label: t.commonCancel, background: DtColors.sur4, foreground: DtColors.ink700, onPressed: () => Navigator.of(sheet).pop()),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionController>();
    final draft = context.read<BookingDraft>();
    final t = AppLocalizations.of(context)!;
    return DtScreen(
      top: DtTopBar(title: _signUp ? t.createYourAccount : t.welcomeBack),
      body: AutofillGroup(
        child: DtScrollBody(
          lastInColumn: true,
          children: [
            Text(_signUp ? t.oneAccountSubtitle : t.logInToContinueSubtitle, style: DtText.sub),
            const SizedBox(height: 16),
            if (session.resumeRoute != null) ...[
              DtNote(
                tone: NoteTone.primary,
                icon: PhosphorIconsRegular.lockSimple,
                child: Text(
                  t.bookingNeedsAccount(
                    draft.doctor != null && draft.appointment != null
                        ? t.doctorSlotSaved(draft.doctor!.name, Fmt.shortDateTime(draft.appointment!))
                        : t.choicesAreSaved,
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
            DtSegmented<bool>(
              options: [(false, t.signIn), (true, t.signUp)],
              selected: _signUp,
              onChanged: (v) => setState(() {
                _signUp = v;
                _loginErr = '';
                session.registration.errors = {};
              }),
            ),
            const SizedBox(height: 18),
            if (_signUp) _signUpForm(session, t) else _signInForm(t),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Row(
                children: [
                  const Expanded(child: DtSep()),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Text(t.orContinueWith, style: DtText.meta),
                  ),
                  const Expanded(child: DtSep()),
                ],
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: DtButton(
                    label: t.google,
                    icon: PhosphorIconsRegular.googleLogo,
                    variant: DtButtonVariant.ghost,
                    onPressed: () => showToast(context, t.googleUnavailable),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: DtButton(
                    label: t.apple,
                    icon: PhosphorIconsFill.appleLogo,
                    variant: DtButtonVariant.ghost,
                    onPressed: () => showToast(context, t.appleUnavailable),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            DtButton(label: t.continueAsGuest, variant: DtButtonVariant.quiet, onPressed: () => Flows.continueAsGuest(context)),
          ],
        ),
      ),
    );
  }

  Widget _signInForm(AppLocalizations t) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DtFieldLabel(t.emailOrMobile),
        DtTextField(
          value: _loginId,
          placeholder: t.emailOrMobilePlaceholder,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email, AutofillHints.telephoneNumber],
          textInputAction: TextInputAction.next,
          onChanged: (v) => setState(() {
            _loginId = v;
            _loginErr = '';
          }),
        ),
        const SizedBox(height: 14),
        DtFieldLabel(t.password),
        DtTextField(
          value: _loginPw,
          placeholder: t.yourPasswordPlaceholder,
          obscure: !_showPw,
          autofillHints: const [AutofillHints.password],
          textInputAction: TextInputAction.done,
          onSubmitted: (_) => _login(),
          onChanged: (v) => setState(() {
            _loginPw = v;
            _loginErr = '';
          }),
          suffix: DtIconButton(
            icon: _showPw ? PhosphorIconsRegular.eyeSlash : PhosphorIconsRegular.eye,
            tooltip: t.showOrHidePassword,
            onPressed: () => setState(() => _showPw = !_showPw),
          ),
        ),
        if (_loginErr.isNotEmpty) DtErrorText(_loginErr, icon: true),
        Padding(
          padding: const EdgeInsets.fromLTRB(0, 12, 0, 16),
          child: Align(
            alignment: Alignment.centerRight,
            child: DtLink(t.forgotPassword, onTap: _forgotPassword),
          ),
        ),
        DtButton(label: t.logIn, busy: _busy, onPressed: _login),
        const SizedBox(height: 10),
        DtButton(
          label: t.logInWithOtp,
          icon: PhosphorIconsRegular.chatTeardropDots,
          iconColor: DtColors.pri,
          variant: DtButtonVariant.ghost,
          onPressed: _otpLogin,
        ),
      ],
    );
  }

  Widget _signUpForm(SessionController session, AppLocalizations t) {
    final r = session.registration;
    final score = r.passwordScore;
    const colors = [DtColors.line2, DtColors.err, DtColors.warn, DtColors.ok];
    void set(void Function() apply, String key) {
      apply();
      r.errors.remove(key);
      session.touch();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DtFieldLabel(t.fullName),
        DtTextField(
          value: r.name,
          placeholder: 'John Mathew',
          invalid: r.errors['name'] != null,
          textCapitalization: TextCapitalization.words,
          autofillHints: const [AutofillHints.name],
          onChanged: (v) => set(() => r.name = v, 'name'),
        ),
        if (r.errors['name'] != null) DtErrorText(r.errors['name']!),
        const SizedBox(height: 14),
        DtFieldLabel(t.email),
        DtTextField(
          value: r.email,
          placeholder: t.emailOrMobilePlaceholder,
          invalid: r.errors['email'] != null,
          keyboardType: TextInputType.emailAddress,
          autofillHints: const [AutofillHints.email],
          onChanged: (v) => set(() => r.email = v, 'email'),
        ),
        if (r.errors['email'] != null) DtErrorText(r.errors['email']!),
        const SizedBox(height: 14),
        DtFieldLabel(t.mobile),
        Row(
          children: [
            Container(
              height: 48,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: DtColors.sur3,
                borderRadius: BorderRadius.circular(13),
                border: Border.all(color: DtColors.line2),
              ),
              child: Row(
                children: [
                  Text('+91', style: DtText.of(14, weight: FontWeight.w700)),
                  const SizedBox(width: 4),
                  const Icon(PhosphorIconsRegular.caretDown, size: 12, color: DtColors.ink400),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: DtTextField(
                value: r.mobile,
                placeholder: '98765 43210',
                invalid: r.errors['mobile'] != null,
                keyboardType: TextInputType.phone,
                inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[\d ]')), LengthLimitingTextInputFormatter(11)],
                autofillHints: const [AutofillHints.telephoneNumberNational],
                onChanged: (v) => set(() => r.mobile = v, 'mobile'),
              ),
            ),
          ],
        ),
        if (r.errors['mobile'] != null) DtErrorText(r.errors['mobile']!),
        const SizedBox(height: 14),
        DtFieldLabel(t.password),
        DtTextField(
          value: r.password,
          placeholder: 'At least 8 characters',
          obscure: true,
          invalid: r.errors['pw'] != null,
          autofillHints: const [AutofillHints.newPassword],
          onChanged: (v) => set(() => r.password = v, 'pw'),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: SizedBox(
                  height: 4,
                  child: Stack(
                    children: [
                      const Positioned.fill(child: ColoredBox(color: DtColors.sur4)),
                      AnimatedFractionallySizedBox(
                        duration: const Duration(milliseconds: 200),
                        widthFactor: (score / 3).clamp(0, 1),
                        child: ColoredBox(color: colors[score]),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            SizedBox(
              width: 48,
              child: Text(
                ['', t.pwStrengthWeak, t.pwStrengthFair, t.pwStrengthStrong][score],
                style: DtText.meta.copyWith(fontWeight: FontWeight.w700, color: colors[score]),
              ),
            ),
          ],
        ),
        if (r.errors['pw'] != null) DtErrorText(r.errors['pw']!),
        DtCheckRow(
          value: r.agree,
          onChanged: () => set(() => r.agree = !r.agree, 'agree'),
          label: Text.rich(
            TextSpan(
              text: t.agreeToTerms,
              children: [
                TextSpan(
                  text: t.termsOfService,
                  style: DtText.sub.copyWith(color: DtColors.pri, fontWeight: FontWeight.w700),
                ),
                TextSpan(text: ' ${t.and} '),
                TextSpan(
                  text: t.privacyPolicy,
                  style: DtText.sub.copyWith(color: DtColors.pri, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
        ),
        if (r.errors['agree'] != null) DtErrorText(r.errors['agree']!),
        const SizedBox(height: 18),
        DtButton(label: t.createAccount, onPressed: _register),
      ],
    );
  }
}
