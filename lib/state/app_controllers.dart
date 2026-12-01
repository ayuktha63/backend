import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../data/models.dart';
import 'booking_draft.dart';

/// Chat with the Doctrip coordination desk. Replies are simulated.
class SupportController extends ChangeNotifier {
  SupportController({NowFn? now}) : _now = now ?? DateTime.now {
    final t = _now();
    _messages.addAll([
      ChatMessage(fromAgent: true, text: 'Hello {name}! 👋\nHow can we assist you today?', time: t.subtract(const Duration(minutes: 46))),
      ChatMessage(fromAgent: false, text: 'I need help with my visa documentation.', time: t.subtract(const Duration(minutes: 45))),
      ChatMessage(
        fromAgent: true,
        text: 'Sure! Our visa expert will connect with you shortly.',
        time: t.subtract(const Duration(minutes: 45)),
      ),
    ]);
  }

  final NowFn _now;
  final List<ChatMessage> _messages = [];
  bool typing = false;
  Timer? _reply;

  List<ChatMessage> get messages => List.unmodifiable(_messages);
  bool get showQuickReplies => _messages.length <= 3;

  static const quickReplies = ['Booking help', 'Payment issue', 'Visa documentation', 'Talk to a person'];

  void send(String text) {
    final t = text.trim();
    if (t.isEmpty) return;
    _messages.add(ChatMessage(fromAgent: false, text: t, time: _now()));
    typing = true;
    notifyListeners();
    _reply?.cancel();
    _reply = Timer(const Duration(milliseconds: 1600), () {
      typing = false;
      _messages.add(ChatMessage(fromAgent: true, text: _replyFor(t), time: _now()));
      notifyListeners();
    });
  }

  String _replyFor(String text) {
    final q = text.toLowerCase();
    if (q.contains('pay') || q.contains('refund')) {
      return 'I can help with that. Share your booking reference (it starts with DT-) and I’ll check the payment status with the hospital.';
    }
    if (q.contains('visa')) {
      return 'Our visa desk prepares the hospital invitation letter once your appointment is confirmed. It usually takes one working day.';
    }
    if (q.contains('booking') || q.contains('appointment')) {
      return 'Happy to help with your booking. You can track every step under Bookings — or tell me what you’d like to change.';
    }
    if (q.contains('person') || q.contains('call') || q.contains('human')) {
      return 'Connecting you with a coordinator now. They’ll reply here in a few minutes.';
    }
    return 'Thanks — a Doctrip coordinator has picked this up and will reply here shortly.';
  }

  void clear() {
    _reply?.cancel();
    typing = false;
    _messages.removeRange(1, _messages.length);
    notifyListeners();
  }

  @override
  void dispose() {
    _reply?.cancel();
    super.dispose();
  }
}

/// Hospitals the patient hearted. Persisted on the device.
class SavedController extends ChangeNotifier {
  SavedController(this._prefs) : _ids = (_prefs.getStringList(_key) ?? const []).toSet();

  final SharedPreferences _prefs;
  static const _key = 'saved.hospitals';
  final Set<String> _ids;

  bool isSaved(String id) => _ids.contains(id);

  void toggle(String id) {
    if (!_ids.remove(id)) _ids.add(id);
    _prefs.setStringList(_key, _ids.toList());
    notifyListeners();
  }
}

/// Recent searches for the global search screen.
class RecentSearches extends ChangeNotifier {
  final List<String> _items = ['Knee replacement', 'Aster Medcity', 'Cardiology', 'Kochi'];

  List<String> get items => List.unmodifiable(_items);

  void add(String q) {
    final term = q.trim();
    if (term.length < 2) return;
    _items.removeWhere((x) => x.toLowerCase() == term.toLowerCase());
    _items.insert(0, term);
    if (_items.length > 6) _items.removeLast();
    notifyListeners();
  }

  void remove(String q) {
    _items.remove(q);
    notifyListeners();
  }
}
