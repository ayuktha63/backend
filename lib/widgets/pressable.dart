import 'package:flutter/material.dart';

/// Tap target that dips to 98.5% while pressed — the prototype's `.m-press`.
class DtPressable extends StatefulWidget {
  const DtPressable({
    super.key,
    required this.child,
    this.onTap,
    this.scale = 0.985,
    this.semanticLabel,
    this.selected,
    this.enabled = true,
  });

  final Widget child;
  final VoidCallback? onTap;
  final double scale;
  final String? semanticLabel;
  final bool? selected;
  final bool enabled;

  @override
  State<DtPressable> createState() => _DtPressableState();
}

class _DtPressableState extends State<DtPressable> {
  bool _down = false;

  void _set(bool v) {
    if (_down != v && mounted) setState(() => _down = v);
  }

  @override
  Widget build(BuildContext context) {
    final active = widget.onTap != null && widget.enabled;
    return Semantics(
      button: true,
      enabled: active,
      selected: widget.selected,
      label: widget.semanticLabel,
      child: MouseRegion(
        cursor: active ? SystemMouseCursors.click : SystemMouseCursors.basic,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: active ? (_) => _set(true) : null,
          onTapUp: active ? (_) => _set(false) : null,
          onTapCancel: active ? () => _set(false) : null,
          onTap: active ? widget.onTap : null,
          child: AnimatedScale(
            scale: _down ? widget.scale : 1,
            duration: const Duration(milliseconds: 110),
            curve: const Cubic(.2, .7, .3, 1),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}
