import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/format.dart';
import '../core/icons.dart';
import '../core/theme.dart';
import '../data/models.dart';
import 'pressable.dart';

/// `.m-card` — white surface, hairline border, soft shadow. Pressable when [onTap] is set.
class DtCard extends StatelessWidget {
  const DtCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    this.color = DtColors.sur,
    this.borderColor = DtColors.line,
    this.borderWidth = 1,
    this.radius = DtRadii.lg,
    this.onTap,
    this.shadow = DtShadows.sm,
    this.clip = false,
    this.semanticLabel,
  });

  final Widget child;
  final EdgeInsets padding;
  final Color color;
  final Color borderColor;
  final double borderWidth;
  final double radius;
  final VoidCallback? onTap;
  final List<BoxShadow>? shadow;
  final bool clip;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final box = AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      clipBehavior: clip ? Clip.antiAlias : Clip.none,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor, width: borderWidth),
        boxShadow: shadow,
      ),
      // Keep the content from shifting when a selected card's border thickens.
      padding: (padding - EdgeInsets.all(borderWidth - 1)).clamp(EdgeInsets.zero, EdgeInsetsGeometry.infinity),
      child: child,
    );
    if (onTap == null) return box;
    return DtPressable(onTap: onTap, semanticLabel: semanticLabel, child: box);
  }
}

/// `.m-list` + `.m-item` — grouped rows separated by hairlines.
class DtListGroup extends StatelessWidget {
  const DtListGroup({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: DtColors.sur,
        borderRadius: BorderRadius.circular(DtRadii.lg),
        border: Border.all(color: DtColors.line),
        boxShadow: DtShadows.sm,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < children.length; i++) ...[
            if (i > 0) const SizedBox(height: 1, child: ColoredBox(color: DtColors.line)),
            children[i],
          ],
        ],
      ),
    );
  }
}

class DtListItem extends StatelessWidget {
  const DtListItem({
    super.key,
    this.leading,
    required this.child,
    this.trailing,
    this.onTap,
    this.showChevron = true,
    this.padding = const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
  });

  final Widget? leading;
  final Widget child;
  final Widget? trailing;
  final VoidCallback? onTap;
  final bool showChevron;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) {
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        onTap: onTap,
        highlightColor: DtColors.pri50,
        splashFactory: NoSplash.splashFactory,
        child: Padding(
          padding: padding,
          child: Row(
            children: [
              if (leading != null) ...[leading!, const SizedBox(width: 12)],
              Expanded(child: child),
              if (trailing != null) ...[const SizedBox(width: 12), trailing!],
              if (showChevron) ...[
                const SizedBox(width: 12),
                // Phosphor's caret glyph isn't auto-mirrored like Directionality-aware
                // Material icons, so flip it by hand in RTL (Arabic) locales.
                Transform.flip(
                  flipX: Directionality.of(context) == TextDirection.rtl,
                  child: const Icon(PhosphorIconsRegular.caretRight, size: 15, color: DtColors.ink300),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

enum NoteTone { neutral, primary, warn, error, ok }

/// `.m-note` — inline callout.
class DtNote extends StatelessWidget {
  const DtNote({
    super.key,
    this.icon,
    this.iconSize = 16,
    required this.child,
    this.tone = NoteTone.neutral,
    this.centered = false,
    this.iconColor,
  });

  final IconData? icon;
  final double iconSize;
  final Widget child;
  final NoteTone tone;
  final bool centered;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    final (bg, border, fg) = switch (tone) {
      NoteTone.neutral => (DtColors.sur3, DtColors.line, DtColors.ink600),
      NoteTone.primary => (DtColors.pri50, DtColors.priBorder, DtColors.pri800),
      NoteTone.warn => (DtColors.warn100, DtColors.warnBorder, const Color(0xFF8A4108)),
      NoteTone.error => (DtColors.err100, DtColors.errBorder, const Color(0xFF8C1B12)),
      NoteTone.ok => (DtColors.ok100, const Color(0xFFC9E5D5), const Color(0xFF0A5E38)),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: border),
      ),
      child: DefaultTextStyle.merge(
        style: DtText.of(12.5, lineHeight: 18, color: fg),
        child: Row(
          crossAxisAlignment: centered ? CrossAxisAlignment.center : CrossAxisAlignment.start,
          children: [
            if (icon != null) ...[
              Padding(
                padding: EdgeInsets.only(top: centered ? 0 : 1),
                child: Icon(icon, size: iconSize, color: iconColor ?? fg),
              ),
              const SizedBox(width: 10),
            ],
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}

/// `.m-badge` — small pill label.
class DtBadge extends StatelessWidget {
  const DtBadge(
    this.text, {
    super.key,
    this.fg = DtColors.ink600,
    this.bg = DtColors.sur4,
    this.dot = false,
    this.icon,
    this.height = 22,
    this.fontSize = 11,
    this.horizontal = 9,
  });

  final String text;
  final Color fg;
  final Color bg;
  final bool dot;
  final IconData? icon;
  final double height;
  final double fontSize;
  final double horizontal;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      padding: EdgeInsets.symmetric(horizontal: horizontal),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dot) ...[
            Container(
              width: 5,
              height: 5,
              decoration: BoxDecoration(color: fg, shape: BoxShape.circle),
            ),
            const SizedBox(width: 4),
          ],
          if (icon != null) ...[Icon(icon, size: fontSize + 1, color: fg), const SizedBox(width: 4)],
          Flexible(
            child: Text(
              text,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: DtText.badge.copyWith(color: fg, fontSize: fontSize),
            ),
          ),
        ],
      ),
    );
  }
}

/// `.m-glyph` — tinted rounded plate holding an icon.
class DtGlyph extends StatelessWidget {
  const DtGlyph({super.key, required this.size, required this.color, required this.child, this.radius = 13});

  final double size;
  final Color color;
  final Widget child;
  final double radius;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    alignment: Alignment.center,
    decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(radius)),
    child: child,
  );
}

/// Stroked 24px line glyph used for specialties, hospitals and doctors.
class SpecialtyIcon extends StatelessWidget {
  const SpecialtyIcon(this.glyph, {super.key, this.size = 23});

  final Specialty glyph;
  final double size;

  static final _cache = <String, String>{};

  @override
  Widget build(BuildContext context) {
    final hex = glyph.accent.toARGB32().toRadixString(16).padLeft(8, '0').substring(2);
    final svg = _cache.putIfAbsent(
      '$hex|${glyph.path}',
      () =>
          '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="#$hex" stroke-width="1.7" '
          'stroke-linecap="round" stroke-linejoin="round"><path d="${glyph.path}"/></svg>',
    );
    return SvgPicture.string(svg, width: size, height: size);
  }
}

/// `.m-empty` — centred empty state.
class DtEmpty extends StatelessWidget {
  const DtEmpty({super.key, required this.icon, this.title, this.message, this.action});

  final IconData icon;
  final String? title;
  final String? message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 44),
      child: Column(
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(color: DtColors.sur4, borderRadius: BorderRadius.circular(18)),
            child: Icon(icon, size: 25, color: DtColors.ink400),
          ),
          const SizedBox(height: 14),
          if (title != null) Text(title!, style: DtText.h3, textAlign: TextAlign.center),
          if (message != null) ...[SizedBox(height: title != null ? 5 : 0), Text(message!, style: DtText.sub, textAlign: TextAlign.center)],
          if (action != null) ...[const SizedBox(height: 16), action!],
        ],
      ),
    );
  }
}

/// `.m-media` — photo (or navy gradient) with a darkening scrim and white caption.
class DtMedia extends StatelessWidget {
  const DtMedia({
    super.key,
    this.image,
    this.height = 150,
    this.radius = 20,
    this.caption,
    this.onTap,
    this.placeholderIcon,
    this.semanticLabel,
  });

  final String? image;
  final double height;
  final double radius;
  final Widget? caption;
  final VoidCallback? onTap;
  final IconData? placeholderIcon;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final media = ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        height: height,
        width: double.infinity,
        child: Stack(
          fit: StackFit.expand,
          children: [
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(begin: Alignment(-0.5, -1), end: Alignment(0.5, 1), colors: [DtColors.navy3, DtColors.navy]),
              ),
            ),
            if (image != null)
              Image.asset(image!, fit: BoxFit.cover, semanticLabel: semanticLabel)
            else if (placeholderIcon != null)
              Align(
                alignment: const Alignment(0.7, -0.45),
                child: Icon(placeholderIcon, size: 64, color: Colors.white.withValues(alpha: .12)),
              ),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: [0, .44, 1],
                  colors: [Color(0x0F0A2540), Color(0x80092039), Color(0xED081E36)],
                ),
              ),
            ),
            if (caption != null)
              Positioned(
                left: 16,
                right: 16,
                bottom: 14,
                child: DefaultTextStyle.merge(
                  style: const TextStyle(color: Colors.white),
                  child: caption!,
                ),
              ),
          ],
        ),
      ),
    );
    if (onTap == null) return media;
    return DtPressable(onTap: onTap, semanticLabel: semanticLabel, child: media);
  }
}

/// Doctor or patient avatar: navy gradient with initials (photos are not part of the catalogue).
class DtAvatar extends StatelessWidget {
  const DtAvatar({super.key, required this.name, this.size = 46});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(begin: Alignment(-0.35, -1), end: Alignment(0.35, 1), colors: [DtColors.navy3, DtColors.navy]),
      ),
      child: Text(
        Fmt.initials(name),
        style: DtText.of(size * 0.34, weight: FontWeight.w700, color: Colors.white, spacing: 0.2),
      ),
    );
  }
}

/// Hospital thumbnail: gradient plate with a building mark.
class HospitalThumb extends StatelessWidget {
  const HospitalThumb({super.key, required this.name, this.width = 96, this.height, this.radius = 12});

  final String name;
  final double width;
  final double? height;
  final double radius;

  static const _palettes = [
    [Color(0xFF1C4266), Color(0xFF0A2540)],
    [Color(0xFF0D726D), Color(0xFF0A3D4A)],
    [Color(0xFF0B4EAE), Color(0xFF0A2540)],
    [Color(0xFF4A5F7A), Color(0xFF1B2534)],
  ];

  @override
  Widget build(BuildContext context) {
    final colors = _palettes[name.codeUnits.fold<int>(0, (a, b) => a + b) % _palettes.length];
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: colors),
      ),
      child: Stack(
        children: [
          Positioned(right: -8, bottom: -10, child: Icon(PhosphorIconsFill.hospital, size: 64, color: Colors.white.withValues(alpha: .12))),
          Center(child: Icon(PhosphorIconsRegular.hospital, size: 26, color: Colors.white.withValues(alpha: .9))),
        ],
      ),
    );
  }
}

/// Rating: ★ 4.8 (512 reviews)
class DtRating extends StatelessWidget {
  const DtRating({super.key, required this.rating, this.reviews, this.size = 13});

  final String rating;
  final String? reviews;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(PhosphorIconsFill.star, size: size, color: DtColors.star),
        const SizedBox(width: 4),
        Text(rating, style: DtText.of(size, weight: FontWeight.w700)),
        if (reviews != null) ...[
          const SizedBox(width: 4),
          Flexible(
            child: Text(reviews!, style: DtText.meta, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
        ],
      ],
    );
  }
}

/// Key/value row used in receipts and summaries.
class DtKeyValue extends StatelessWidget {
  const DtKeyValue(this.k, this.v, {super.key, this.padding = const EdgeInsets.symmetric(vertical: 8), this.valueStyle});

  final String k;
  final String v;
  final EdgeInsets padding;
  final TextStyle? valueStyle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(k, style: DtText.sub),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              v,
              textAlign: TextAlign.right,
              style: valueStyle ?? DtText.sub.copyWith(fontWeight: FontWeight.w700, color: DtColors.ink900),
            ),
          ),
        ],
      ),
    );
  }
}

/// "18+ yrs  ★ 4.7" line under a doctor's name.
class DoctorStats extends StatelessWidget {
  const DoctorStats(this.doctor, {super.key});

  final Doctor doctor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          doctor.experienceShort,
          style: DtText.of(11.5, weight: FontWeight.w700, color: DtColors.ink500),
        ),
        const SizedBox(width: 10),
        const Icon(PhosphorIconsFill.star, size: 11, color: DtColors.star),
        const SizedBox(width: 4),
        Text(
          doctor.ratingLabel,
          style: DtText.of(11.5, weight: FontWeight.w700, color: DtColors.star),
        ),
      ],
    );
  }
}
