import 'package:flutter/material.dart';

import '../../app/flows.dart';
import '../../app/nav.dart';
import '../../app/routes.dart';
import '../../core/theme.dart';
import '../../l10n/app_localizations.dart';
import '../../widgets/brand.dart';
import '../../widgets/widgets.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final top = MediaQuery.paddingOf(context).top;
    final bottom = MediaQuery.paddingOf(context).bottom;
    final t = AppLocalizations.of(context)!;
    return DtScreen(
      background: DtColors.onboardingBg,
      overlayStyle: DtTheme.lightStatus,
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/kerala.jpg', fit: BoxFit.cover, semanticLabel: 'Tea plantation hills at sunrise, Kerala'),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0, .30, .74, 1],
                colors: [Color(0x38061B2F), Color(0x6B061B2F), Color(0xED061B2F), DtColors.onboardingBg],
              ),
            ),
          ),
          SafeArea(
            top: false,
            bottom: false,
            child: LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(24, top + 24, 24, bottom + 20),
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight - top - bottom - 44),
                  child: IntrinsicHeight(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            const DtBrandMark(),
                            const SizedBox(width: 10),
                            DtWordmark(color: Colors.white, accent: const Color(0xFF7FB2F5)),
                          ],
                        ),
                        const Spacer(),
                        const SizedBox(height: 40),
                        DtOver(t.onboardingLocation, color: Colors.white.withValues(alpha: .62)),
                        const SizedBox(height: 10),
                        Text.rich(
                          TextSpan(
                            text: t.onboardingTitlePrefix,
                            style: DtText.display.copyWith(color: Colors.white),
                            children: [
                              TextSpan(
                                text: t.onboardingTitleHighlight,
                                style: const TextStyle(color: Color(0xFF9FC8FF)),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          t.onboardingBody,
                          style: DtText.of(14.5, lineHeight: 21, color: Colors.white.withValues(alpha: .76)),
                        ),
                        const SizedBox(height: 18),
                        DtWrap(
                          children: [
                            for (final b in [t.badgeAccredited, t.badgeNoPayment])
                              DtBadge(b, fg: Colors.white, bg: Colors.white.withValues(alpha: .14)),
                          ],
                        ),
                        const SizedBox(height: 24),
                        DtButton(label: t.getStartedOnboarding, onPressed: () => Nav.go(Routes.auth, true)),
                        const SizedBox(height: 10),
                        DtButton(
                          label: t.alreadyHaveAccount,
                          background: Colors.white.withValues(alpha: .12),
                          foreground: Colors.white,
                          borderColor: Colors.white.withValues(alpha: .24),
                          onPressed: () => Nav.go(Routes.auth, false),
                        ),
                        const SizedBox(height: 10),
                        DtButton(
                          label: t.continueAsGuest,
                          variant: DtButtonVariant.quiet,
                          foreground: Colors.white.withValues(alpha: .72),
                          height: 44,
                          fontSize: 14,
                          onPressed: () => Flows.continueAsGuest(context),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
