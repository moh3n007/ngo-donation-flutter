import 'env_keys.dart';

/// Resolved at startup from `--dart-define` (never read env vars in feature code).
///
/// Example:
/// `flutter run --dart-define=API_BASE_URL=https://api.example.com --dart-define=APP_ENV=dev`
class AppEnvironment {
  const AppEnvironment({
    required this.apiBaseUrl,
    required this.appEnv,
  });

  /// Default is a non-production placeholder; override per deployment.
  static const String defaultApiBaseUrl = 'https://api.example.com';

  static const String defaultAppEnv = 'dev';

  final String apiBaseUrl;

  /// Logical environment name (e.g. dev, staging, prod).
  final String appEnv;

  bool get isProduction => appEnv == 'prod';

  /// When true, the shared [Dio] logs requests/responses (dev/staging; off in prod).
  bool get enableHttpLogging => !isProduction;

  /// Reads compile-time defines. Tests can use [AppEnvironment.test] instead.
  factory AppEnvironment.fromDefine() {
    return const AppEnvironment(
      apiBaseUrl: String.fromEnvironment(
        EnvKeys.apiBaseUrl,
        defaultValue: defaultApiBaseUrl,
      ),
      appEnv: String.fromEnvironment(
        EnvKeys.appEnv,
        defaultValue: defaultAppEnv,
      ),
    );
  }

  /// Deterministic environment for tests and widget tests.
  factory AppEnvironment.test({
    String apiBaseUrl = 'http://localhost:0',
    String appEnv = 'test',
  }) {
    return AppEnvironment(apiBaseUrl: apiBaseUrl, appEnv: appEnv);
  }
}
