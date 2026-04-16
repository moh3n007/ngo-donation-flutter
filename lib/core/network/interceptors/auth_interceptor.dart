import 'package:dio/dio.dart';

import '../../storage/secure_token_storage.dart';
import '../auth_paths.dart';

/// Attaches `Authorization: Bearer` when an access token exists.
///
/// Login, register, and refresh requests do not receive a Bearer header.
final class AuthInterceptor extends Interceptor {
  AuthInterceptor(this._tokenStorage);

  final SecureTokenStorage _tokenStorage;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    if (pathSkipsBearerAttachment(options.path)) {
      return handler.next(options);
    }
    final token = await _tokenStorage.readAccessToken();
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }
    handler.next(options);
  }
}
