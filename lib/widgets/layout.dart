import 'dart:math' as math;
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../app/nav.dart';
import '../app/routes.dart';
import '../core/icons.dart';
import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import 'buttons.dart';
import 'pressable.dart';

/// `.m-screen`: app background, optional top bar, a flexible body and an
/// optional bottom bar (action bar or tab bar).
class DtScreen extends StatelessWidget {
  const DtScreen({
    super.key,
    this.top,
    required this.body,
    this.bottom,
    this.background = DtColors.app,
    this.overlayStyle = DtTheme.darkStatus,
  });

  final Widget? top;
  final Widget body;
  final Widget? bottom;
  final Color background;
  final SystemUiOverlayStyle overlayStyle;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: Scaffold(
        backgroundColor: background,
        body: Column(
          children: [
            ?top,
            Expanded(child: body),
            ?bottom,
          ],
        ),
      ),
    );
  }
}

/// Scrolling page content with the standard 16px gutter. When nothing sits
/// below it, it clears the home indicator like `.m-scroll:last-child`.
class DtScrollBody extends StatelessWidget {
  const DtScrollBody({super.key, required this.children, this.padding, this.lastInColumn = false, this.controller});

  final List<Widget> children;
  final EdgeInsets? padding;
  final bool lastInColumn;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    final base = padding ?? const EdgeInsets.all(16);
    final bottomSafe = MediaQuery.paddingOf(context).bottom;
    return ListView(
      controller: controller,
      padding: base.copyWith(bottom: lastInColumn ? math.max(base.bottom, 48 + bottomSafe * 0.5) : base.bottom),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      children: children,
    );
  }
}

/// Translucent frosted bar with a hairline — `.m-frost`.
class _Frost extends StatelessWidget {
  const _Frost({required this.child, required this.opacity, required this.border});

  final Widget child;
  final double opacity;
  final Border border;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: opacity),
            border: border,
          ),
          child: child,
        ),
      ),
    );
  }
}

/// `.m-top` app bar. Pass [title]/[subtitle] or a custom [center].
class DtTopBar extends StatelessWidget {
  const DtTopBar({super.key, this.title, this.subtitle, this.center, this.showBack = true, this.onBack, this.actions = const []});

  final String? title;
  final Widget? subtitle;
  final Widget? center;
  final bool showBack;
  final VoidCallback? onBack;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final topInset = MediaQuery.paddingOf(context).top;
    return _Frost(
      opacity: .88,
      border: const Border(bottom: BorderSide(color: DtColors.line)),
      child: Padding(
        padding: EdgeInsets.fromLTRB(showBack ? 6 : 16, topInset + 6, 8, 4),
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Row(
            children: [
              if (showBack)
                Transform.flip(
                  flipX: Directionality.of(context) == TextDirection.rtl,
                  child: DtIconButton(icon: PhosphorIconsRegular.arrowLeft, tooltip: AppLocalizations.of(context)!.commonBack, onPressed: onBack ?? Nav.back),
                ),
              if (showBack) const SizedBox(width: 10),
              Expanded(
                child:
                    center ??
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (title != null) Text(title!, style: DtText.topTitle, maxLines: 1, overflow: TextOverflow.ellipsis),
                        ?subtitle,
                      ],
                    ),
              ),
              if (actions.isNotEmpty) const SizedBox(width: 10),
              ...actions,
            ],
          ),
        ),
      ),
    );
  }
}

/// `.m-actions` — sticky action area pinned to the bottom.
class DtActionBar extends StatelessWidget {
  const DtActionBar({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;
    return _Frost(
      opacity: .94,
      border: const Border(top: BorderSide(color: DtColors.line)),
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 12, 16, math.max(bottom + 4, 16)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < children.length; i++) ...[if (i > 0) const SizedBox(height: 8), children[i]],
          ],
        ),
      ),
    );
  }
}

enum DtTab { home, bookings, messages, support, profile }

/// Bottom tab bar. Messages and Support both open the support chat, as in the design.
class DtTabBar extends StatelessWidget {
  const DtTabBar({super.key, required this.active});

  final DtTab active;

  List<(DtTab, String, IconData, IconData, String)> _items(AppLocalizations t) => [
    (DtTab.home, t.tabHome, PhosphorIconsRegular.house, PhosphorIconsFill.house, Routes.home),
    (DtTab.bookings, t.tabBookings, PhosphorIconsRegular.calendarBlank, PhosphorIconsFill.calendarBlank, Routes.bookings),
    (DtTab.messages, t.tabMessages, PhosphorIconsRegular.chatCircleDots, PhosphorIconsFill.chatCircleDots, Routes.support),
    (DtTab.support, t.tabSupport, PhosphorIconsRegular.headset, PhosphorIconsFill.headset, Routes.support),
    (DtTab.profile, t.tabProfile, PhosphorIconsRegular.user, PhosphorIconsFill.user, Routes.profile),
  ];

  @override
  Widget build(BuildContext context) {
    final bottom = MediaQuery.paddingOf(context).bottom;
    return _Frost(
      opacity: .94,
      border: const Border(top: BorderSide(color: DtColors.line)),
      child: Padding(
        padding: EdgeInsets.fromLTRB(8, 6, 8, math.max(bottom, 10)),
        child: Row(
          children: [
            for (final item in _items(AppLocalizations.of(context)!))
              Expanded(
                child: _TabItem(
                  label: item.$2,
                  icon: item.$1 == active ? item.$4 : item.$3,
                  active: item.$1 == active,
                  onTap: () {
                    // Messages and Support share a screen, so compare routes, not tabs.
                    if (item.$1 == active || routeTracker.currentName == item.$5) return;
                    Nav.jump(item.$5);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _TabItem extends StatelessWidget {
  const _TabItem({required this.label, required this.icon, required this.active, required this.onTap});

  final String label;
  final IconData icon;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = active ? DtColors.pri : DtColors.ink500;
    return DtPressable(
      onTap: onTap,
      selected: active,
      semanticLabel: label,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(2, 8, 2, 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 21, color: color),
            const SizedBox(height: 4),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.fade,
              softWrap: false,
              style: DtText.of(10, weight: active ? FontWeight.w600 : FontWeight.w400, color: color, spacing: -0.1),
            ),
          ],
        ),
      ),
    );
  }
}

/// `.m-sec-head` — section title with an optional trailing element.
class DtSectionHead extends StatelessWidget {
  const DtSectionHead(this.title, {super.key, this.trailing, this.margin = const EdgeInsets.fromLTRB(0, 24, 0, 10), this.style});

  final String title;
  final Widget? trailing;
  final EdgeInsets margin;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: margin,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(child: Text(title, style: style ?? DtText.h2)),
          if (trailing != null) ...[const SizedBox(width: 12), trailing!],
        ],
      ),
    );
  }
}

class DtSep extends StatelessWidget {
  const DtSep({super.key, this.margin = EdgeInsets.zero});

  final EdgeInsets margin;

  @override
  Widget build(BuildContext context) => Padding(
    padding: margin,
    child: const SizedBox(height: 1, child: ColoredBox(color: DtColors.line)),
  );
}

/// Uppercase overline label — `.m-over`.
class DtOver extends StatelessWidget {
  const DtOver(this.text, {super.key, this.color});

  final String text;
  final Color? color;

  @override
  Widget build(BuildContext context) => Text(text.toUpperCase(), style: color == null ? DtText.over : DtText.over.copyWith(color: color));
}
