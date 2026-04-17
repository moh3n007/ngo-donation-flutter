import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../data/home_remote_datasource.dart';

/// Polls the notifications API on an interval and exposes whether any unread
/// exist in the fetched page (see [_hasUnread]).
final notificationUnreadProvider =
    NotifierProvider<NotificationUnreadNotifier, bool>(
  NotificationUnreadNotifier.new,
);

class NotificationUnreadNotifier extends Notifier<bool> {
  static const Duration _pollInterval = Duration(seconds: 10);

  Timer? _timer;

  @override
  bool build() {
    ref.onDispose(() {
      _timer?.cancel();
    });
    _timer = Timer.periodic(_pollInterval, (_) {
      unawaited(_poll());
    });
    scheduleMicrotask(_poll);
    return false;
  }

  Future<void> refresh() => _poll();

  Future<void> _poll() async {
    final ds = ref.read(homeRemoteDataSourceProvider);
    try {
      final page = await ds.fetchNotifications(page: 1, pageSize: 100);
      state = _hasUnread(page);
    } on Object {
      // Keep last known state on failure.
    }
  }
}

bool _hasUnread(NotificationDtoPagedResultDto page) {
  final items = page.items ?? [];
  for (final n in items) {
    if (n.isRead != true) {
      return true;
    }
  }
  return false;
}
