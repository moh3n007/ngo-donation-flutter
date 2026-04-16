/// OpenAPI paths for auth endpoints (no Bearer attachment; refresh handles 401 separately).
abstract final class AuthApiPaths {
  static const loginDonor = '/api/Auth/login/donor';
  static const register = '/api/Auth/register';
  static const refreshDonor = '/api/Auth/refresh/donor';
}

bool pathSkipsBearerAttachment(String path) {
  return path == AuthApiPaths.loginDonor ||
      path == AuthApiPaths.register ||
      path == AuthApiPaths.refreshDonor;
}

bool pathSkipsRefreshOn401(String path) {
  return pathSkipsBearerAttachment(path);
}
