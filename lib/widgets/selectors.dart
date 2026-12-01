import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show OverflowBoxFit;

import '../core/format.dart';
import '../core/theme.dart';
import 'pressable.dart';

/// `.m-chip` — pill filter/choice. Pressed chips turn navy.
class DtChip extends StatelessWidget {
  const DtChip({
    super.key,
    required this.label,
    this.selected = false,
    this.onTap,
    this.trailing,
    this.selectedColor = DtColors.navy,
    this.selectedBorder,
    this.selectedText = Colors.white,
  });

  final String label;
  final bool selected;
  final VoidCallback? onTap;
  final Widget? trailing;
  final Color selectedColor;
  final Color? selectedBorder;
  final Color selectedText;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? selectedText : DtColors.ink700;
    return DtPressable(
      onTap: onTap,
      selected: selected,
      semanticLabel: label,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: selected ? selectedColor : DtColors.sur,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: selected ? (selectedBorder ?? selectedColor) : DtColors.line2),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(label, style: DtText.chip.copyWith(color: fg)),
            if (trailing != null) ...[
              const SizedBox(width: 6),
              IconTheme.merge(
                data: IconThemeData(color: selected ? fg : DtColors.ink400, size: 12),
                child: trailing!,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// `.m-chiprow` — a horizontally scrolling row that bleeds to the screen edges.
class DtChipRow extends StatelessWidget {
  const DtChipRow({super.key, required this.children, this.gap = 8, this.bleed = 16});

  final List<Widget> children;
  final double gap;
  final double bleed;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth + bleed * 2;
        return OverflowBox(
          fit: OverflowBoxFit.deferToChild,
          minWidth: width,
          maxWidth: width,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            padding: EdgeInsets.fromLTRB(bleed, 0, bleed, 2),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < children.length; i++) ...[if (i > 0) SizedBox(width: gap), children[i]],
              ],
            ),
          ),
        );
      },
    );
  }
}

/// `.m-seg` — segmented control.
class DtSegmented<T> extends StatelessWidget {
  const DtSegmented({super.key, required this.options, required this.selected, required this.onChanged, this.compact = false});

  final List<(T, String)> options;
  final T selected;
  final ValueChanged<T> onChanged;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(compact ? 2 : 3),
      decoration: BoxDecoration(color: DtColors.sur4, borderRadius: BorderRadius.circular(13)),
      child: Row(
        mainAxisSize: compact ? MainAxisSize.min : MainAxisSize.max,
        children: [
          for (var i = 0; i < options.length; i++) ...[if (i > 0) const SizedBox(width: 4), _seg(options[i].$1, options[i].$2)],
        ],
      ),
    );
  }

  Widget _seg(T value, String label) {
    final on = value == selected;
    final child = DtPressable(
      onTap: () => onChanged(value),
      selected: on,
      semanticLabel: label,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: compact ? 28 : 34,
        padding: EdgeInsets.symmetric(horizontal: compact ? 9 : 10),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: on ? DtColors.sur : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          boxShadow: on ? DtShadows.xs : null,
        ),
        child: Text(
          label,
          maxLines: 1,
          style: DtText.of(compact ? 11 : 13, weight: FontWeight.w700, color: on ? DtColors.pri700 : DtColors.ink600),
        ),
      ),
    );
    return compact ? child : Expanded(child: child);
  }
}

/// `.m-day` — date tile in the slot picker.
class DtDayTile extends StatelessWidget {
  const DtDayTile({super.key, required this.date, required this.selected, required this.enabled, this.onTap});

  final DateTime date;
  final bool selected;
  final bool enabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final on = selected && enabled;
    final bg = !enabled ? DtColors.line : (on ? DtColors.pri : DtColors.sur);
    final border = !enabled ? DtColors.line : (on ? DtColors.pri : DtColors.line2);
    final fg = !enabled ? DtColors.ink300 : (on ? Colors.white : DtColors.ink700);
    final dow = !enabled ? DtColors.ink300 : (on ? Colors.white.withValues(alpha: .8) : DtColors.ink500);
    return DtPressable(
      onTap: enabled ? onTap : null,
      selected: on,
      semanticLabel: '${Fmt.weekday(date)} ${date.day} ${Fmt.months[date.month - 1]}${enabled ? '' : ', unavailable'}',
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 50,
        height: 62,
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: border),
          boxShadow: on ? DtShadows.selectedDay : (enabled ? DtShadows.tile : null),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              Fmt.weekday(date).toUpperCase(),
              style: DtText.of(10, weight: FontWeight.w700, color: dow, spacing: 0.6),
            ),
            const SizedBox(height: 2),
            Text(
              '${date.day}',
              style: DtText.of(17, weight: FontWeight.w800, color: fg, spacing: -0.3, lineHeight: 22),
            ),
          ],
        ),
      ),
    );
  }
}

/// `.m-time` — time pill.
class DtTimeChip extends StatelessWidget {
  const DtTimeChip({super.key, required this.label, required this.selected, required this.enabled, this.onTap});

  final String label;
  final bool selected;
  final bool enabled;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final on = selected && enabled;
    final bg = !enabled ? DtColors.line : (on ? DtColors.pri : DtColors.sur);
    final border = !enabled ? DtColors.line : (on ? DtColors.pri : DtColors.line2);
    final fg = !enabled ? DtColors.ink300 : (on ? Colors.white : DtColors.ink700);
    return DtPressable(
      onTap: enabled ? onTap : null,
      selected: on,
      semanticLabel: enabled ? label : '$label, unavailable',
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        height: 40,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: border),
        ),
        child: Align(
          widthFactor: 1,
          child: Text(
            label,
            style: DtText.of(13.5, weight: FontWeight.w700, color: fg),
          ),
        ),
      ),
    );
  }
}

/// Wrap with the design's standard 8px gaps.
class DtWrap extends StatelessWidget {
  const DtWrap({super.key, required this.children, this.spacing = 8, this.runSpacing = 8});

  final List<Widget> children;
  final double spacing;
  final double runSpacing;

  @override
  Widget build(BuildContext context) => Wrap(spacing: spacing, runSpacing: runSpacing, children: children);
}
