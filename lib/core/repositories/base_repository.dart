import '../domain/domain.dart';
import '../error/failure.dart';

/// Shared helper for data-layer repositories: map thrown [Failure] to [AppResult.err].
abstract base class BaseRepository {
  Future<AppResult<T>> guard<T>(Future<T> Function() run) async {
    try {
      return AppResult.ok(await run());
    } on Failure catch (e) {
      return AppResult.err(e);
    }
  }
}
