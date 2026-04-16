import 'package:dio/dio.dart';
import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../auth_paths.dart';
import '../auth_token_refresher.dart';
import '../request_extra.dart';

/// On 401, runs a single coordinated refresh and retries the failed request once.
final class RefreshTokenInterceptor extends Interceptor {
  RefreshTokenInterceptor({
    required Dio dio,
    required AuthTokenRefresher refresher,
  }) : _dio = dio,
       _refresher = refresher;

  final Dio _dio;
  final AuthTokenRefresher _refresher;

  Future<AuthResponseDto>? _inFlightRefresh;

  @override
  Future<void> onError(
    DioException err,
    ErrorInterceptorHandler handler,
  ) async {
    final response = err.response;
    if (response == null || response.statusCode != 401) {
      return handler.next(err);
    }

    final request = err.requestOptions;
    if (request.extra[RequestExtra.retriedAfterRefresh] == true) {
      return handler.next(err);
    }

    if (pathSkipsRefreshOn401(request.path)) {
      return handler.next(err);
    }

    try {
      _inFlightRefresh ??= _refresher.refreshAndPersist();
      await _inFlightRefresh;
    } catch (_) {
      _inFlightRefresh = null;
      return handler.next(err);
    }
    _inFlightRefresh = null;

    request.extra[RequestExtra.retriedAfterRefresh] = true;
    try {
      final clone = await _dio.fetch<dynamic>(request);
      return handler.resolve(clone);
    } on DioException catch (e) {
      return handler.next(e);
    }
  }
}
