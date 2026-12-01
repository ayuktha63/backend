import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// DocTrip mobile design tokens — mirrors the prototype's `:root` variables.
abstract final class DtColors {
  static const ink900 = Color(0xFF0A1626);
  static const ink800 = Color(0xFF152233);
  static const ink700 = Color(0xFF1B2534);
  static const ink600 = Color(0xFF334155);
  static const ink500 = Color(0xFF4E5A6B);
  static const ink400 = Color(0xFF697585);
  static const ink300 = Color(0xFFA7B2C2);

  static const app = Color(0xFFF2F5FA);
  static const sur = Color(0xFFFFFFFF);
  static const sur2 = Color(0xFFFBFCFE);
  static const sur3 = Color(0xFFF5F8FC);
  static const sur4 = Color(0xFFEDF1F7);

  static const line = Color(0xFFE6EBF3);
  static const line2 = Color(0xFFDDE4EE);
  static const line3 = Color(0xFFC9D3E0);

  static const navy = Color(0xFF0A2540);
  static const navy2 = Color(0xFF123252);
  static const navy3 = Color(0xFF1C4266);
  static const onboardingBg = Color(0xFF061B2F);

  static const pri800 = Color(0xFF0A3D82);
  static const pri700 = Color(0xFF0B4EAE);
  static const pri = Color(0xFF0F62D6);
  static const pri400 = Color(0xFF4A8BE5);
  static const pri100 = Color(0xFFE7EFFC);
  static const pri50 = Color(0xFFF3F7FE);
  static const priOff = Color(0xFFA9C3EE);
  static const priBorder = Color(0xFFD6E4F9);

  static const teal = Color(0xFF0D726D);
  static const teal100 = Color(0xFFE3F2F1);
  static const ok = Color(0xFF0E7C4A);
  static const ok100 = Color(0xFFE6F4EC);
  static const warn = Color(0xFFB45309);
  static const warn100 = Color(0xFFFDF3E3);
  static const err = Color(0xFFB42318);
  static const err100 = Color(0xFFFBECEA);
  static const errBorder = Color(0xFFF0D3CF);
  static const warnBorder = Color(0xFFF2DFC2);

  static const star = Color(0xFFE8A317);
}

abstract final class DtRadii {
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 20.0;
  static const xxl = 26.0;
}

abstract final class DtShadows {
  static const xs = [BoxShadow(color: Color(0x0D0A2540), offset: Offset(0, 1), blurRadius: 2)];
  static const sm = [
    BoxShadow(color: Color(0x0D0A2540), offset: Offset(0, 1), blurRadius: 2),
    BoxShadow(color: Color(0x240A2540), offset: Offset(0, 3), blurRadius: 8, spreadRadius: -4),
  ];
  static const md = [
    BoxShadow(color: Color(0x0A0A2540), offset: Offset(0, 1), blurRadius: 2),
    BoxShadow(color: Color(0x570A2540), offset: Offset(0, 12), blurRadius: 26, spreadRadius: -16),
  ];
  static const primaryButton = [BoxShadow(color: Color(0xE60B4EAE), offset: Offset(0, 8), blurRadius: 18, spreadRadius: -10)];
  static const selectedDay = [BoxShadow(color: Color(0x4D1A6DF0), offset: Offset(0, 4), blurRadius: 12)];
  static const tile = [
    BoxShadow(color: Color(0x0D0D1B2A), offset: Offset(0, 1), blurRadius: 2),
    BoxShadow(color: Color(0x330D1B2A), offset: Offset(0, 10), blurRadius: 26, spreadRadius: -16),
  ];
  static const sheet = [BoxShadow(color: Color(0x990A1626), offset: Offset(0, -20), blurRadius: 44, spreadRadius: -22)];
}

const _family = 'PlusJakartaSans';

TextStyle _t(double size, double lineHeight, FontWeight weight, double spacing, Color color) => TextStyle(
  fontFamily: _family,
  fontSize: size,
  height: lineHeight / size,
  fontWeight: weight,
  letterSpacing: spacing,
  color: color,
  leadingDistribution: TextLeadingDistribution.even,
);

/// Type scale. CSS weights 650/750 render as the next static face up (700/800),
/// exactly as the browser resolved them in the prototype.
abstract final class DtText {
  static final display = _t(28, 34, FontWeight.w800, -0.8, DtColors.ink900);
  static final h1 = _t(22, 28, FontWeight.w800, -0.55, DtColors.ink900);
  static final h2 = _t(17, 23, FontWeight.w700, -0.3, DtColors.ink900);
  static final h3 = _t(14.5, 20, FontWeight.w700, -0.1, DtColors.ink900);
  static final body = _t(13.5, 20, FontWeight.w400, 0, DtColors.ink600);
  static final sub = _t(13, 19, FontWeight.w400, 0, DtColors.ink500);
  static final meta = _t(12, 17, FontWeight.w400, 0, DtColors.ink400);
  static final over = _t(10, 13, FontWeight.w700, 1.0, DtColors.ink400);
  static final label = _t(12.5, 16, FontWeight.w700, 0, DtColors.ink700);
  static final hint = _t(11.5, 16, FontWeight.w400, 0, DtColors.ink400);
  static final topTitle = _t(16, 21, FontWeight.w700, -0.3, DtColors.ink900);
  static final button = _t(15, 20, FontWeight.w700, -0.2, DtColors.ink800);
  static final input = _t(14.5, 20, FontWeight.w400, 0, DtColors.ink900);
  static final chip = _t(13, 17, FontWeight.w700, 0, DtColors.ink700);
  static final badge = _t(11, 14, FontWeight.w700, 0, DtColors.ink600);
  static final error = _t(12, 16, FontWeight.w600, 0, DtColors.err);
  static final base = _t(14, 20, FontWeight.w400, 0, DtColors.ink900);

  /// Plain style with only a size/weight/colour — for one-off inline styles.
  static TextStyle of(
    double size, {
    FontWeight weight = FontWeight.w400,
    Color color = DtColors.ink900,
    double? lineHeight,
    double spacing = 0,
  }) => _t(size, lineHeight ?? size * 1.35, weight, spacing, color);
}

abstract final class DtTheme {
  static ThemeData build() {
    final base = ThemeData(
      useMaterial3: true,
      fontFamily: _family,
      scaffoldBackgroundColor: DtColors.app,
      colorScheme: ColorScheme.fromSeed(seedColor: DtColors.pri, primary: DtColors.pri, surface: DtColors.sur, error: DtColors.err),
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      hoverColor: Colors.transparent,
    );
    return base.copyWith(
      textTheme: base.textTheme.apply(fontFamily: _family, bodyColor: DtColors.ink900, displayColor: DtColors.ink900),
      textSelectionTheme: const TextSelectionThemeData(
        cursorColor: DtColors.pri,
        selectionColor: Color(0x330F62D6),
        selectionHandleColor: DtColors.pri,
      ),
      snackBarTheme: SnackBarThemeData(
        behavior: SnackBarBehavior.floating,
        backgroundColor: DtColors.ink900,
        contentTextStyle: DtText.of(13.5, weight: FontWeight.w600, color: Colors.white),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      // iOS and macOS keep Flutter's default Cupertino transition (and swipe-back);
      // everything else gets the prototype's fade-up.
      pageTransitionsTheme: PageTransitionsTheme(
        builders: {
          ...const PageTransitionsTheme().builders,
          TargetPlatform.android: const DtFadeUpTransitionsBuilder(),
          TargetPlatform.windows: const DtFadeUpTransitionsBuilder(),
          TargetPlatform.linux: const DtFadeUpTransitionsBuilder(),
          TargetPlatform.fuchsia: const DtFadeUpTransitionsBuilder(),
        },
      ),
    );
  }

  static const darkStatus = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
    statusBarBrightness: Brightness.light,
    systemNavigationBarColor: Colors.white,
    systemNavigationBarIconBrightness: Brightness.dark,
  );
  static const lightStatus = SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    statusBarBrightness: Brightness.dark,
    systemNavigationBarColor: DtColors.onboardingBg,
    systemNavigationBarIconBrightness: Brightness.light,
  );
}

/// The prototype's `dtin` screen entrance: fade in while rising 8px, 240ms.
class DtFadeUpTransitionsBuilder extends PageTransitionsBuilder {
  const DtFadeUpTransitionsBuilder();

  @override
  Duration get transitionDuration => const Duration(milliseconds: 240);

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    final curved = CurvedAnimation(parent: animation, curve: const Cubic(.2, .7, .3, 1));
    return FadeTransition(
      opacity: curved,
      child: AnimatedBuilder(
        animation: curved,
        builder: (context, child) => Transform.translate(offset: Offset(0, 8 * (1 - curved.value)), child: child),
        child: child,
      ),
    );
  }
}
