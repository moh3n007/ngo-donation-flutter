import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../home/data/home_remote_datasource.dart';

final notificationsInboxProvider =
    FutureProvider.autoDispose<NotificationDtoPagedResultDto>((ref) async {
  final ds = ref.watch(homeRemoteDataSourceProvider);
  return ds.fetchNotifications(page: 1, pageSize: 50);
});
