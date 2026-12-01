import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../app/flows.dart';
import '../../core/config.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../state/session_controller.dart';
import '../../widgets/widgets.dart';

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final _controller = TextEditingController();
  final _focus = FocusNode();
  String _err = '';
  int _resend = 30;
  bool _busy = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startCountdown();
    _controller.addListener(() => setState(() {}));
    _focus.addListener(() => setState(() {}));
  }

  void _startCountdown() {
    _timer?.cancel();
    setState(() => _resend = 30);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) return;
      if (_resend <= 1) t.cancel();
      setState(() => _resend = _resend > 0 ? _resend - 1 : 0);
    });
  }

  Future<void> _resendCode() async {
    final session = context.read<SessionController>();
    final err = await session.resendOtp();
    if (!mounted) return;
    if (err != null) {
      setState(() => _err = err);
    } else {
      _startCountdown();
      showToast(context, AppLocalizations.of(context)!.newCodeSentTo(session.otpTarget));
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _verify() async {
    if (_busy) return;
    setState(() => _busy = true);
    final err = await context.read<SessionController>().verifyOtp(_controller.text);
    if (!mounted) return;
    setState(() {
      _busy = false;
      _err = err ?? '';
    });
    if (err == null) Flows.finishAuth(context);
  }

  @override
  Widget build(BuildContext context) {
    final session = context.watch<SessionController>();
    final code = _controller.text;
    final t = AppLocalizations.of(context)!;
    return DtScreen(
      top: DtTopBar(title: session.otpVia == OtpVia.login ? t.enterLoginCode : t.verifyMobile),
      body: DtScrollBody(
        lastInColumn: true,
        children: [
          Text.rich(
            TextSpan(
              text: t.codeSentTo,
              style: DtText.sub,
              children: [
                TextSpan(
                  text: session.otpTarget,
                  style: DtText.sub.copyWith(color: DtColors.ink900, fontWeight: FontWeight.w700),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          GestureDetector(
            onTap: () => _focus.requestFocus(),
            child: Stack(
              children: [
                Row(
                  children: [
                    for (var i = 0; i < 6; i++) ...[
                      if (i > 0) const SizedBox(width: 8),
                      Expanded(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 120),
                          height: 58,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: i < code.length ? DtColors.pri50 : Colors.white,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              width: 1.5,
                              color: code.length == i && _focus.hasFocus
                                  ? DtColors.pri
                                  : i < code.length
                                  ? DtColors.priOff
                                  : DtColors.line2,
                            ),
                          ),
                          child: Text(i < code.length ? code[i] : '', style: DtText.of(22, weight: FontWeight.w800)),
                        ),
                      ),
                    ],
                  ],
                ),
                Positioned.fill(
                  child: Opacity(
                    opacity: 0,
                    child: TextField(
                      controller: _controller,
                      focusNode: _focus,
                      autofocus: true,
                      showCursor: false,
                      enableInteractiveSelection: false,
                      keyboardType: TextInputType.number,
                      autofillHints: const [AutofillHints.oneTimeCode],
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(6)],
                      decoration: const InputDecoration(border: InputBorder.none, counterText: ''),
                      onChanged: (v) {
                        if (_err.isNotEmpty) setState(() => _err = '');
                        if (v.length == 6) _verify();
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (_err.isNotEmpty) DtErrorText(_err, icon: true),
          const SizedBox(height: 16),
          Center(
            child: _resend > 0
                ? Text(t.resendCodeIn(_resend), style: DtText.meta)
                : DtLink(t.resendCode, size: 12, onTap: _resendCode),
          ),
          const SizedBox(height: 18),
          DtButton(label: t.verifyAndContinue, busy: _busy, onPressed: _verify),
          if (AppConfig.demoMode)
            DtHint(
              t.devBuildOtpHint,
              align: TextAlign.center,
              top: 14,
            ),
        ],
      ),
    );
  }
}
