import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/icons.dart';
import '../core/theme.dart';
import 'pressable.dart';

/// `.m-label`
class DtFieldLabel extends StatelessWidget {
  const DtFieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Text(text, style: DtText.label),
  );
}

/// `.m-err`
class DtErrorText extends StatelessWidget {
  const DtErrorText(this.text, {super.key, this.icon = false, this.top = 6});

  final String text;
  final bool icon;
  final double top;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: top),
      child: Semantics(
        liveRegion: true,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (icon) ...[
              const Padding(
                padding: EdgeInsets.only(top: 1),
                child: Icon(PhosphorIconsRegular.warningCircle, size: 14, color: DtColors.err),
              ),
              const SizedBox(width: 4),
            ],
            Expanded(child: Text(text, style: DtText.error)),
          ],
        ),
      ),
    );
  }
}

/// `.m-hint`
class DtHint extends StatelessWidget {
  const DtHint(this.text, {super.key, this.align = TextAlign.start, this.top = 6, this.onTap, this.underline = false});

  final String text;
  final TextAlign align;
  final double top;
  final VoidCallback? onTap;
  final bool underline;

  @override
  Widget build(BuildContext context) {
    final t = Padding(
      padding: EdgeInsets.only(top: top),
      child: Text(
        text,
        textAlign: align,
        style: DtText.hint.copyWith(decoration: underline ? TextDecoration.underline : null, decorationColor: DtColors.ink400),
      ),
    );
    if (onTap == null) return SizedBox(width: double.infinity, child: t);
    return DtPressable(
      onTap: onTap,
      scale: 1,
      semanticLabel: text,
      child: SizedBox(width: double.infinity, child: t),
    );
  }
}

/// `.m-input` / `.m-textarea` with focus ring and invalid state. Keeps its own
/// controller in sync with [value] so state can drive it.
class DtTextField extends StatefulWidget {
  const DtTextField({
    super.key,
    required this.value,
    required this.onChanged,
    this.placeholder,
    this.invalid = false,
    this.obscure = false,
    this.keyboardType,
    this.inputFormatters,
    this.textInputAction,
    this.onSubmitted,
    this.suffix,
    this.multiline = false,
    this.autofillHints,
    this.semanticLabel,
    this.textCapitalization = TextCapitalization.none,
    this.autofocus = false,
  });

  final String value;
  final ValueChanged<String> onChanged;
  final String? placeholder;
  final bool invalid;
  final bool obscure;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final TextInputAction? textInputAction;
  final ValueChanged<String>? onSubmitted;
  final Widget? suffix;
  final bool multiline;
  final Iterable<String>? autofillHints;
  final String? semanticLabel;
  final TextCapitalization textCapitalization;
  final bool autofocus;

  @override
  State<DtTextField> createState() => _DtTextFieldState();
}

class _DtTextFieldState extends State<DtTextField> {
  late final TextEditingController _c = TextEditingController(text: widget.value);
  final _focus = FocusNode();

  @override
  void initState() {
    super.initState();
    _focus.addListener(() => setState(() {}));
  }

  @override
  void didUpdateWidget(DtTextField old) {
    super.didUpdateWidget(old);
    if (widget.value != _c.text) {
      _c.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
      );
    }
  }

  @override
  void dispose() {
    _c.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final focused = _focus.hasFocus;
    final border = widget.invalid ? DtColors.err : (focused ? DtColors.pri : DtColors.line2);
    return AnimatedContainer(
      duration: const Duration(milliseconds: 150),
      constraints: BoxConstraints(minHeight: widget.multiline ? 96 : 48),
      height: widget.multiline ? null : 48,
      decoration: BoxDecoration(
        color: widget.invalid ? const Color(0xFFFFFCFC) : DtColors.sur,
        borderRadius: BorderRadius.circular(13),
        border: Border.all(color: border),
        boxShadow: focused ? const [BoxShadow(color: Color(0x290F62D6), spreadRadius: 3)] : null,
      ),
      child: Row(
        crossAxisAlignment: widget.multiline ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Semantics(
              label: widget.semanticLabel,
              child: TextField(
                controller: _c,
                focusNode: _focus,
                autofocus: widget.autofocus,
                onChanged: widget.onChanged,
                onSubmitted: widget.onSubmitted,
                obscureText: widget.obscure,
                keyboardType: widget.multiline ? TextInputType.multiline : widget.keyboardType,
                inputFormatters: widget.inputFormatters,
                textInputAction: widget.textInputAction,
                autofillHints: widget.autofillHints,
                textCapitalization: widget.textCapitalization,
                minLines: widget.multiline ? 4 : 1,
                maxLines: widget.multiline ? 8 : 1,
                style: DtText.input,
                cursorColor: DtColors.pri,
                decoration: InputDecoration(
                  isCollapsed: true,
                  border: InputBorder.none,
                  hintText: widget.placeholder,
                  hintStyle: DtText.input.copyWith(color: DtColors.ink300),
                  contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: widget.multiline ? 12 : 14),
                ),
              ),
            ),
          ),
          if (widget.suffix != null) Padding(padding: const EdgeInsets.only(right: 4), child: widget.suffix),
        ],
      ),
    );
  }
}

/// `.m-search` — a tappable search bar, or a live search input when [onChanged] is set.
class DtSearchBox extends StatefulWidget {
  const DtSearchBox({
    super.key,
    this.value = '',
    this.onChanged,
    this.onTap,
    this.placeholder = 'Search',
    this.height = 50,
    this.radius = 14,
    this.trailing,
    this.iconSize = 19,
    this.autofocus = false,
    this.onSubmitted,
  });

  final String value;
  final ValueChanged<String>? onChanged;
  final VoidCallback? onTap;
  final String placeholder;
  final double height;
  final double radius;
  final Widget? trailing;
  final double iconSize;
  final bool autofocus;
  final ValueChanged<String>? onSubmitted;

  @override
  State<DtSearchBox> createState() => _DtSearchBoxState();
}

class _DtSearchBoxState extends State<DtSearchBox> {
  late final TextEditingController _c = TextEditingController(text: widget.value);

  @override
  void didUpdateWidget(DtSearchBox old) {
    super.didUpdateWidget(old);
    if (widget.value != _c.text) {
      _c.value = TextEditingValue(
        text: widget.value,
        selection: TextSelection.collapsed(offset: widget.value.length),
      );
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final editable = widget.onChanged != null;
    final box = Container(
      height: widget.height,
      padding: const EdgeInsets.only(left: 14, right: 8),
      decoration: BoxDecoration(
        color: DtColors.sur,
        borderRadius: BorderRadius.circular(widget.radius),
        border: Border.all(color: DtColors.line2),
        boxShadow: DtShadows.xs,
      ),
      child: Row(
        children: [
          Icon(PhosphorIconsRegular.magnifyingGlass, size: widget.iconSize, color: DtColors.ink400),
          const SizedBox(width: 10),
          Expanded(
            child: editable
                ? TextField(
                    controller: _c,
                    autofocus: widget.autofocus,
                    onChanged: widget.onChanged,
                    onSubmitted: widget.onSubmitted,
                    textInputAction: TextInputAction.search,
                    style: DtText.input,
                    cursorColor: DtColors.pri,
                    decoration: InputDecoration(
                      isCollapsed: true,
                      border: InputBorder.none,
                      hintText: widget.placeholder,
                      hintStyle: DtText.input.copyWith(color: DtColors.ink300),
                    ),
                  )
                : Text(widget.placeholder, style: DtText.sub, maxLines: 1, overflow: TextOverflow.ellipsis),
          ),
          if (widget.trailing != null) ...[const SizedBox(width: 8), widget.trailing!],
        ],
      ),
    );
    if (editable || widget.onTap == null) return box;
    return DtPressable(onTap: widget.onTap, scale: 1, semanticLabel: widget.placeholder, child: box);
  }
}

/// `.m-check` checkbox with a label, toggled as one tap target.
class DtCheckRow extends StatelessWidget {
  const DtCheckRow({super.key, required this.value, required this.onChanged, required this.label, this.top = 16});

  final bool value;
  final VoidCallback onChanged;
  final Widget label;
  final double top;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: value,
      child: DtPressable(
        onTap: onChanged,
        scale: 1,
        child: Padding(
          padding: EdgeInsets.only(top: top),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  color: value ? DtColors.pri : Colors.white,
                  borderRadius: BorderRadius.circular(7),
                  border: Border.all(color: value ? DtColors.pri : DtColors.line2, width: 1.5),
                ),
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 150),
                  opacity: value ? 1 : 0,
                  child: const Icon(Icons.check_rounded, size: 13, color: Colors.white),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DefaultTextStyle.merge(style: DtText.sub, child: label),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
