import 'package:flutter/material.dart';

import '../core/theme.dart';
import 'dashed_border.dart';
import 'pressable.dart';

enum DtButtonVariant { primary, ghost, quiet, danger }

/// `.m-btn` and its variants. Full width by default.
class DtButton extends StatelessWidget {
  const DtButton({
    super.key,
    this.label,
    this.child,
    this.onPressed,
    this.variant = DtButtonVariant.primary,
    this.icon,
    this.iconColor,
    this.iconSize = 18,
    this.small = false,
    this.height,
    this.fontSize,
    this.expand = true,
    this.dimmed = false,
    this.background,
    this.foreground,
    this.borderColor,
    this.dashed = false,
    this.busy = false,
    this.padding,
  });

  final String? label;

  /// Custom content, e.g. a label and an amount spread apart.
  final Widget? child;
  final VoidCallback? onPressed;
  final DtButtonVariant variant;
  final IconData? icon;
  final Color? iconColor;
  final double iconSize;
  final bool small;
  final double? height;
  final double? fontSize;
  final bool expand;

  /// Primary button in its "not ready yet" colour; still tappable, like the prototype.
  final bool dimmed;
  final Color? background;
  final Color? foreground;
  final Color? borderColor;
  final bool dashed;
  final bool busy;
  final EdgeInsets? padding;

  @override
  Widget build(BuildContext context) {
    Color bg, fg, border;
    List<BoxShadow>? shadow;
    switch (variant) {
      case DtButtonVariant.primary:
        bg = dimmed ? DtColors.priOff : DtColors.pri;
        fg = Colors.white;
        border = Colors.transparent;
        shadow = dimmed ? null : DtShadows.primaryButton;
      case DtButtonVariant.ghost:
        bg = DtColors.sur;
        fg = DtColors.ink800;
        border = DtColors.line2;
        shadow = DtShadows.xs;
      case DtButtonVariant.quiet:
        bg = Colors.transparent;
        fg = DtColors.ink500;
        border = Colors.transparent;
      case DtButtonVariant.danger:
        bg = DtColors.sur;
        fg = DtColors.err;
        border = DtColors.errBorder;
    }
    bg = background ?? bg;
    fg = foreground ?? fg;
    border = borderColor ?? border;
    if (background != null && background != DtColors.pri) shadow = null;

    final h = height ?? (small ? 38.0 : 50.0);
    final radius = BorderRadius.circular(small ? 11 : 14);
    final style = DtText.button.copyWith(fontSize: fontSize ?? (small ? 13 : 15), color: fg);

    Widget content =
        child ??
        Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (busy)
              SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2.2, color: fg))
            else if (icon != null)
              Icon(icon, size: iconSize, color: iconColor ?? fg),
            if ((busy || icon != null) && label != null) const SizedBox(width: 8),
            if (label != null)
              Flexible(
                child: Text(label!, style: style, maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
          ],
        );
    content = DefaultTextStyle.merge(
      style: style,
      child: IconTheme.merge(
        data: IconThemeData(color: fg),
        child: content,
      ),
    );

    Widget box = AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      height: h,
      width: expand ? double.infinity : null,
      padding: padding ?? EdgeInsets.symmetric(horizontal: small ? 14 : 18),
      // Aligning would make a non-expanding button fill a bounded parent.
      alignment: expand ? Alignment.center : null,
      decoration: BoxDecoration(
        color: bg,
        borderRadius: radius,
        border: dashed ? null : Border.all(color: border),
        boxShadow: shadow,
      ),
      child: content,
    );
    if (dashed) {
      box = CustomPaint(
        foregroundPainter: DashedRRectPainter(color: border, radius: small ? 11 : 14),
        child: box,
      );
    }
    return DtPressable(onTap: busy ? null : onPressed, semanticLabel: label, child: box);
  }
}

/// `.m-icon` — 40px square icon button with an optional unread dot.
class DtIconButton extends StatelessWidget {
  const DtIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    required this.tooltip,
    this.color = DtColors.ink700,
    this.size = 40,
    this.iconSize = 19,
    this.dot = false,
  });

  final IconData icon;
  final VoidCallback? onPressed;
  final String tooltip;
  final Color color;
  final double size;
  final double iconSize;
  final bool dot;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      waitDuration: const Duration(milliseconds: 600),
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(12),
          hoverColor: DtColors.sur4,
          highlightColor: DtColors.line,
          splashFactory: NoSplash.splashFactory,
          child: SizedBox(
            width: size,
            height: size,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(icon, size: iconSize, color: color, semanticLabel: tooltip),
                if (dot)
                  Positioned(
                    top: 8,
                    right: 9,
                    child: Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: DtColors.err,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Inline text link, e.g. "Forgot password?".
class DtLink extends StatelessWidget {
  const DtLink(this.text, {super.key, required this.onTap, this.size = 13, this.color = DtColors.pri, this.underline = false});

  final String text;
  final VoidCallback onTap;
  final double size;
  final Color color;
  final bool underline;

  @override
  Widget build(BuildContext context) {
    return DtPressable(
      onTap: onTap,
      scale: 1,
      semanticLabel: text,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Text(
          text,
          style: DtText.of(
            size,
            weight: FontWeight.w700,
            color: color,
          ).copyWith(decoration: underline ? TextDecoration.underline : null, decorationColor: color),
        ),
      ),
    );
  }
}
