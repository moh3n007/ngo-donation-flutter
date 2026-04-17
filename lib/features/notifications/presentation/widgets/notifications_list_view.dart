import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../../app/localization/l10n/app_localizations.dart';
import '../../../home/data/home_remote_datasource.dart';
import '../../../home/presentation/providers/notification_unread_provider.dart';
import '../providers/notifications_inbox_provider.dart';
import 'notification_card.dart';

/// Scrollable list of notifications (loading / error / empty / items).
///
/// Used as the body of [NotificationsListPage]. When the first page loads with
/// unread items, each is PATCH-marked read, then the list and home badge refresh.
class NotificationsListView extends ConsumerStatefulWidget {
  const NotificationsListView({super.key});

  @override
  ConsumerState<NotificationsListView> createState() =>
      _NotificationsListViewState();
}

class _NotificationsListViewState extends ConsumerState<NotificationsListView> {
  var _readSyncStarted = false;

  Future<void> _markIdsAsRead(List<int> ids) async {
    final ds = ref.read(homeRemoteDataSourceProvider);
    for (final id in ids) {
      try {
        await ds.markNotificationAsRead(id);
      } on Object {
        // Best-effort: continue with remaining ids.
      }
    }
    if (!mounted) {
      return;
    }
    ref.invalidate(notificationsInboxProvider);
    await ref.read(notificationUnreadProvider.notifier).refresh();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final l10n = AppLocalizations.of(context)!;

    ref.listen<AsyncValue<NotificationDtoPagedResultDto>>(
      notificationsInboxProvider,
      (AsyncValue<NotificationDtoPagedResultDto>? previous,
          AsyncValue<NotificationDtoPagedResultDto> next) {
        if (_readSyncStarted) {
          return;
        }
        next.when(
          data: (NotificationDtoPagedResultDto page) {
            if (_readSyncStarted) {
              return;
            }
            final unreadIds = (page.items ?? <NotificationDto>[])
                .where(
                  (NotificationDto n) => n.isRead != true && n.id != null,
                )
                .map((NotificationDto n) => n.id!)
                .toList();
            _readSyncStarted = true;
            if (unreadIds.isEmpty) {
              return;
            }
            unawaited(_markIdsAsRead(unreadIds));
          },
          loading: () {},
          error: (Object _, StackTrace st) {
            _readSyncStarted = true;
          },
        );
      },
    );

    final async = ref.watch(notificationsInboxProvider);
    final locale = Localizations.localeOf(context).toString();

    return async.when(
      loading: () => Center(
        child: CircularProgressIndicator(color: scheme.primary),
      ),
      error: (Object e, _) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.cloud_off_outlined, size: 48, color: scheme.error),
              const SizedBox(height: 12),
              Text(
                e.toString(),
                textAlign: TextAlign.center,
                style: textTheme.bodyLarge?.copyWith(color: scheme.error),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => ref.invalidate(notificationsInboxProvider),
                child: Text(l10n.homeRetry),
              ),
            ],
          ),
        ),
      ),
      data: (NotificationDtoPagedResultDto page) {
        final items = page.items ?? <NotificationDto>[];
        if (items.isEmpty) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.notifications_off_outlined,
                    size: 56,
                    color: scheme.onSurfaceVariant.withValues(alpha: 0.6),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    l10n.notificationsInboxEmpty,
                    textAlign: TextAlign.center,
                    style: textTheme.titleMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        return RefreshIndicator(
          color: scheme.primary,
          onRefresh: () async {
            ref.invalidate(notificationsInboxProvider);
            await ref.read(notificationsInboxProvider.future);
          },
          child: ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            itemCount: items.length,
            itemBuilder: (BuildContext context, int i) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: NotificationCard(
                  notification: items[i],
                  locale: locale,
                ),
              );
            },
          ),
        );
      },
    );
  }
}
