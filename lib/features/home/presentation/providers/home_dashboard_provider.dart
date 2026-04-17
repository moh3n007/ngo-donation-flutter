import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/home_dashboard_mapper.dart';
import '../../data/home_remote_datasource.dart';
import '../models/home_dashboard_data.dart';

Future<T?> _silent<T>(Future<T> Function() run) async {
  try {
    return await run();
  } catch (_) {
    return null;
  }
}

final homeDashboardProvider = FutureProvider.autoDispose<HomeDashboardData>((
  ref,
) async {
  final ds = ref.watch(homeRemoteDataSourceProvider);

  final summary = await _silent(() => ds.fetchDonationsSummary());
  final notificationsPage = await _silent(() => ds.fetchNotifications());
  final donationsPage = await _silent(() => ds.fetchDonationsPage());

  return mapHomeDashboardData(
    summary: summary,
    notificationsPage: notificationsPage,
    donationsPage: donationsPage,
  );
});
