import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../core/theme.dart';
import '../l10n/app_localizations.dart';
import 'buttons.dart';

/// Opens a `.m-sheet` bottom sheet over a dimmed scrim.
Future<T?> showDtSheet<T>(BuildContext context, {required WidgetBuilder builder}) {
  return showModalBottomSheet<T>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    barrierColor: const Color(0x800A1626),
    elevation: 0,
    builder: (context) => _SheetFrame(child: builder(context)),
  );
}

class _SheetFrame extends StatelessWidget {
  const _SheetFrame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    return Padding(
      padding: EdgeInsets.only(bottom: mq.viewInsets.bottom),
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: mq.size.height * 0.88),
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            color: DtColors.sur,
            borderRadius: BorderRadius.vertical(top: Radius.circular(DtRadii.xxl)),
            boxShadow: DtShadows.sheet,
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(16, 10, 16, math.max(mq.padding.bottom, 12) + 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 14),
                    decoration: BoxDecoration(color: DtColors.line2, borderRadius: BorderRadius.circular(2)),
                  ),
                ),
                child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Informational sheet with a single "Got it" button.
Future<void> showInfoSheet(BuildContext context, {required String title, required String body, String? closeLabel}) {
  return showDtSheet(
    context,
    builder: (context) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: DtText.h2),
        const SizedBox(height: 8),
        Text(body, style: DtText.body),
        const SizedBox(height: 20),
        DtButton(label: closeLabel ?? AppLocalizations.of(context)!.commonGotIt, onPressed: () => Navigator.of(context).pop()),
      ],
    ),
  );
}

/// Confirmation sheet: a primary action plus a quiet "keep" button.
/// Resolves to true when the action was chosen.
Future<bool> showConfirmSheet(
  BuildContext context, {
  required String title,
  required String body,
  required String actionLabel,
  required String closeLabel,
  bool destructive = false,
}) async {
  final result = await showDtSheet<bool>(
    context,
    builder: (context) => Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(title, style: DtText.h2),
        const SizedBox(height: 8),
        Text(body, style: DtText.body),
        const SizedBox(height: 20),
        DtButton(label: actionLabel, background: destructive ? DtColors.err : null, onPressed: () => Navigator.of(context).pop(true)),
        const SizedBox(height: 10),
        DtButton(
          label: closeLabel,
          background: DtColors.sur4,
          foreground: DtColors.ink700,
          onPressed: () => Navigator.of(context).pop(false),
        ),
      ],
    ),
  );
  return result ?? false;
}

void showToast(BuildContext context, String message) {
  final messenger = ScaffoldMessenger.maybeOf(context);
  messenger
    ?..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message), duration: const Duration(seconds: 2)));
}
