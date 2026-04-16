import '../../../../core/domain/result.dart';
import '../entities/restore_session_result.dart';
import '../repositories/auth_repository.dart';

final class RestoreSession {
  const RestoreSession(this._repository);

  final AuthRepository _repository;

  Future<AppResult<RestoreSessionResult>> call() =>
      _repository.restoreSession();
}
