import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/theme.dart';

/// `.m-skel` — shimmering placeholder block.
class DtSkeleton extends StatefulWidget {
  const DtSkeleton({super.key, this.width, required this.height, this.radius = 10});

  final double? width;
  final double height;
  final double radius;

  @override
  State<DtSkeleton> createState() => _DtSkeletonState();
}

class _DtSkeletonState extends State<DtSkeleton> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1300))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) {
        final x = 1.4 - 1.8 * _c.value;
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.radius),
            gradient: LinearGradient(
              begin: Alignment(x - 1, -0.2),
              end: Alignment(x + 1, 0.2),
              colors: const [DtColors.sur4, Color(0xFFF8FAFD), DtColors.sur4],
              stops: const [0.3, 0.5, 0.7],
            ),
          ),
        );
      },
    );
  }
}

/// `.m-spin` — a ring with one coloured quarter, rotating.
class DtSpinner extends StatefulWidget {
  const DtSpinner({super.key, this.size = 46, this.stroke = 3, this.track = DtColors.pri100, this.color = DtColors.pri});

  final double size;
  final double stroke;
  final Color track;
  final Color color;

  @override
  State<DtSpinner> createState() => _DtSpinnerState();
}

class _DtSpinnerState extends State<DtSpinner> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 800))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Loading',
      child: RotationTransition(
        turns: _c,
        child: CustomPaint(size: Size.square(widget.size), painter: _RingPainter(widget.stroke, widget.track, widget.color)),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  _RingPainter(this.stroke, this.track, this.color);

  final double stroke;
  final Color track;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset(stroke / 2, stroke / 2) & Size(size.width - stroke, size.height - stroke);
    final p = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;
    canvas.drawArc(rect, 0, math.pi * 2, false, p..color = track);
    canvas.drawArc(rect, -math.pi * 0.75, math.pi / 2, false, p..color = color);
  }

  @override
  bool shouldRepaint(_RingPainter old) => false;
}

/// Three bouncing dots — the agent is typing.
class TypingDots extends StatefulWidget {
  const TypingDots({super.key});

  @override
  State<TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<TypingDots> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (context, _) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < 3; i++) ...[
            if (i > 0) const SizedBox(width: 4),
            Builder(
              builder: (context) {
                final t = (_c.value - i * 0.125) % 1.0;
                final k = t < 0.3 ? t / 0.3 : (t < 0.6 ? 1 - (t - 0.3) / 0.3 : 0.0);
                return Transform.translate(
                  offset: Offset(0, -3 * k),
                  child: Opacity(
                    opacity: 0.25 + 0.75 * k,
                    child: Container(
                      width: 6,
                      height: 6,
                      decoration: const BoxDecoration(color: DtColors.ink400, shape: BoxShape.circle),
                    ),
                  ),
                );
              },
            ),
          ],
        ],
      ),
    );
  }
}

/// Rebuilds its child every second — for countdowns.
class EverySecond extends StatefulWidget {
  const EverySecond({super.key, required this.builder});

  final WidgetBuilder builder;

  @override
  State<EverySecond> createState() => _EverySecondState();
}

class _EverySecondState extends State<EverySecond> {
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context);
}

/// `.m-tl-item` — one step of the booking timeline.
class DtTimelineItem extends StatelessWidget {
  const DtTimelineItem({
    super.key,
    required this.dot,
    required this.title,
    this.time,
    required this.body,
    this.showLine = true,
    this.last = false,
  });

  final Widget dot;
  final String title;
  final String? time;
  final String body;
  final bool showLine;
  final bool last;

  @override
  Widget build(BuildContext context) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 30,
            child: Column(
              children: [
                dot,
                Expanded(
                  child: Container(
                    width: 2,
                    constraints: const BoxConstraints(minHeight: 8),
                    decoration: BoxDecoration(color: showLine ? DtColors.line : Colors.transparent, borderRadius: BorderRadius.circular(1)),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(bottom: last ? 0 : 16, top: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: Text(title, style: DtText.h3)),
                      if (time != null) ...[const SizedBox(width: 8), Text(time!, style: DtText.meta)],
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(body, style: DtText.sub),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
