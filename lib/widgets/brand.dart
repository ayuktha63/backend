import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/theme.dart';

/// The Doctrip cross mark on its blue-to-navy tile.
class DtBrandMark extends StatelessWidget {
  const DtBrandMark({super.key, this.size = 30});

  final double size;

  static const _svg =
      '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24"><path fill="#fff" d="M9.6 3.4h4.8a1.2 1.2 0 0 1 1.2 1.2v3.8h3.8a1.2 1.2 0 0 1 1.2 1.2v4.8a1.2 1.2 0 0 1-1.2 1.2h-3.8v3.8a1.2 1.2 0 0 1-1.2 1.2H9.6a1.2 1.2 0 0 1-1.2-1.2v-3.8H4.6a1.2 1.2 0 0 1-1.2-1.2V9.6a1.2 1.2 0 0 1 1.2-1.2h3.8V4.6a1.2 1.2 0 0 1 1.2-1.2z"/></svg>';

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(size * 0.3),
        gradient: const LinearGradient(begin: Alignment(-0.6, -1), end: Alignment(0.6, 1), colors: [DtColors.pri, DtColors.navy]),
        boxShadow: const [BoxShadow(color: Color(0x4D0A2540), offset: Offset(0, 2), blurRadius: 6, spreadRadius: -1)],
      ),
      child: SvgPicture.string(_svg, width: size * 0.53, height: size * 0.53),
    );
  }
}

/// "Doc" + accent "trip".
class DtWordmark extends StatelessWidget {
  const DtWordmark({super.key, this.size = 21, this.color = DtColors.ink900, this.accent = DtColors.pri});

  final double size;
  final Color color;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    final style = DtText.of(size, weight: FontWeight.w800, color: color, spacing: -0.5, lineHeight: size * 1.1);
    return Text.rich(
      TextSpan(
        text: 'Doc',
        style: style,
        children: [
          TextSpan(
            text: 'trip',
            style: style.copyWith(color: accent),
          ),
        ],
      ),
    );
  }
}
