import 'package:flutter/widgets.dart';

import '../data/models.dart';

class NotificationsController extends ChangeNotifier {
  final List<AppNotification> _items = [];

  List<AppNotification> get items {
    final sorted = List.of(_items)..sort((a, b) => b.time.compareTo(a.time));
    return sorted;
  }

  bool get hasUnread => _items.any((n) => n.unread);

  /// Initial data, set while providers are still being created — so no notify.
  void seed(List<AppNotification> items) {
    _items
      ..clear()
      ..addAll(items);
  }

  void add({
    required IconData icon,
    required Color color,
    required Color tint,
    required String title,
    required String body,
    required DateTime time,
    String? bookingId,
  }) {
    _items.add(AppNotification(icon: icon, color: color, tint: tint, title: title, body: body, time: time, bookingId: bookingId));
    notifyListeners();
  }

  void markRead(AppNotification n) {
    if (!n.unread) return;
    n.unread = false;
    notifyListeners();
  }

  void markAllRead() {
    for (final n in _items) {
      n.unread = false;
    }
    notifyListeners();
  }
}
