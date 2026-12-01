import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../core/format.dart';
import '../../core/icons.dart';
import '../../core/theme.dart';
import '../../data/models.dart';
import '../../l10n/app_localizations.dart';
import '../../state/app_controllers.dart';
import '../../state/session_controller.dart';
import '../../widgets/widgets.dart';

class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key});

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  final _scroll = ScrollController();
  final _input = TextEditingController();
  int _lastCount = 0;

  @override
  void initState() {
    super.initState();
    _input.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _scroll.dispose();
    _input.dispose();
    super.dispose();
  }

  void _send(SupportController chat, [String? text]) {
    final t = (text ?? _input.text).trim();
    if (t.isEmpty) return;
    chat.send(t);
    if (text == null) _input.clear();
  }

  Future<void> _attach(SupportController chat) async {
    final t = AppLocalizations.of(context)!;
    try {
      final result = await FilePicker.pickFiles(
        dialogTitle: t.attachAFile,
        type: FileType.custom,
        allowedExtensions: const ['pdf', 'jpg', 'jpeg', 'png'],
      );
      for (final f in result?.files ?? const <PlatformFile>[]) {
        chat.send('📎 ${f.name}');
      }
    } on PlatformException catch (e) {
      if (mounted) showToast(context, t.couldntOpenFiles(e.message ?? e.code));
    }
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      _scroll.animateTo(_scroll.position.maxScrollExtent, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    });
  }

  @override
  Widget build(BuildContext context) {
    final chat = context.watch<SupportController>();
    final session = context.watch<SessionController>();
    final t = AppLocalizations.of(context)!;
    final name = session.isGuest ? 'there' : session.firstName;
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    final count = chat.messages.length + (chat.typing ? 1 : 0);
    if (count != _lastCount) {
      _lastCount = count;
      _scrollToEnd();
    }

    return DtScreen(
      top: DtTopBar(
        showBack: Navigator.of(context).canPop(),
        center: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(t.supportTitle, style: DtText.topTitle),
            Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  decoration: const BoxDecoration(color: DtColors.ok, shape: BoxShape.circle),
                ),
                const SizedBox(width: 4),
                Text(t.onlineRepliesInMinutes, style: DtText.meta),
              ],
            ),
          ],
        ),
        actions: [
          DtIconButton(
            icon: PhosphorIconsRegular.dotsThreeVertical,
            tooltip: t.moreOptions,
            onPressed: () async {
              final clear = await showConfirmSheet(
                context,
                title: t.conversationOptionsTitle,
                body: t.conversationOptionsBody,
                actionLabel: t.clearConversation,
                closeLabel: t.commonClose,
              );
              if (clear) chat.clear();
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: DtScrollBody(
              controller: _scroll,
              children: [
                DtCard(
                  color: DtColors.pri50,
                  borderColor: DtColors.priBorder,
                  child: Row(
                    children: [
                      const DtGlyph(
                        size: 40,
                        color: Colors.white,
                        child: Icon(PhosphorIconsFill.headset, size: 20, color: DtColors.pri),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(t.howCanWeHelp, style: DtText.h3),
                            Text(t.teamAvailable247, style: DtText.meta),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(0, 16, 0, 12),
                  child: Text(t.today, textAlign: TextAlign.center, style: DtText.meta),
                ),
                for (final m in chat.messages)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: m.fromAgent ? _AgentBubble(message: m, name: name) : _UserBubble(message: m),
                  ),
                if (chat.typing)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      const _AgentGlyph(),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                        decoration: _agentDecoration,
                        child: const TypingDots(),
                      ),
                    ],
                  ),
              ],
            ),
          ),
          if (chat.showQuickReplies)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: DtChipRow(
                children: [for (final r in SupportController.quickReplies) DtChip(label: r, onTap: () => _send(chat, r))],
              ),
            ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: DtColors.line)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 46,
                    padding: const EdgeInsets.only(left: 14, right: 4),
                    decoration: BoxDecoration(
                      color: DtColors.sur,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: DtColors.line2),
                      boxShadow: DtShadows.xs,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _input,
                            onSubmitted: (_) => _send(chat),
                            textInputAction: TextInputAction.send,
                            textCapitalization: TextCapitalization.sentences,
                            style: DtText.input,
                            cursorColor: DtColors.pri,
                            decoration: InputDecoration(
                              isCollapsed: true,
                              border: InputBorder.none,
                              hintText: t.typeAMessage,
                              hintStyle: DtText.input.copyWith(color: DtColors.ink300),
                            ),
                          ),
                        ),
                        DtIconButton(
                          icon: PhosphorIconsRegular.paperclip,
                          iconSize: 17,
                          size: 36,
                          color: DtColors.ink400,
                          tooltip: t.attachAFile,
                          onPressed: () => _attach(chat),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Semantics(
                  button: true,
                  label: t.sendMessage,
                  child: DtPressable(
                    onTap: () => _send(chat),
                    child: AnimatedOpacity(
                      duration: const Duration(milliseconds: 150),
                      opacity: _input.text.trim().isEmpty ? .4 : 1,
                      child: Container(
                        width: 46,
                        height: 46,
                        decoration: BoxDecoration(color: DtColors.pri, borderRadius: BorderRadius.circular(14)),
                        child: const Icon(PhosphorIconsFill.paperPlaneRight, size: 18, color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottom: keyboardOpen ? null : const DtTabBar(active: DtTab.messages),
    );
  }
}

final _agentDecoration = BoxDecoration(
  color: Colors.white,
  border: Border.all(color: DtColors.line),
  borderRadius: const BorderRadius.only(
    topLeft: Radius.circular(16),
    topRight: Radius.circular(16),
    bottomRight: Radius.circular(16),
    bottomLeft: Radius.circular(5),
  ),
  boxShadow: DtShadows.xs,
);

class _AgentGlyph extends StatelessWidget {
  const _AgentGlyph();

  @override
  Widget build(BuildContext context) => const DtGlyph(
    size: 30,
    color: DtColors.pri100,
    child: Icon(PhosphorIconsFill.firstAid, size: 15, color: DtColors.pri),
  );
}

class _AgentBubble extends StatelessWidget {
  const _AgentBubble({required this.message, required this.name});

  final ChatMessage message;
  final String name;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) => Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const _AgentGlyph(),
          const SizedBox(width: 8),
          ConstrainedBox(
            constraints: BoxConstraints(maxWidth: c.maxWidth * .78),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(padding: EdgeInsets.only(bottom: 4), child: DtOver('Doctrip Team')),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: _agentDecoration,
                  child: Text(message.text.replaceAll('{name}', name), style: DtText.of(13.5, lineHeight: 19)),
                ),
                const SizedBox(height: 4),
                Text(Fmt.clock(message.time), style: DtText.meta),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _UserBubble extends StatelessWidget {
  const _UserBubble({required this.message});

  final ChatMessage message;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) => Align(
        alignment: Alignment.centerRight,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: c.maxWidth * .78),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: const BoxDecoration(
                  color: DtColors.pri,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(16),
                    topRight: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(5),
                  ),
                ),
                child: Text(message.text, style: DtText.of(13.5, lineHeight: 19, color: Colors.white)),
              ),
              const SizedBox(height: 4),
              Text(Fmt.clock(message.time), style: DtText.meta),
            ],
          ),
        ),
      ),
    );
  }
}
