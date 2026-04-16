import '../../../../core/domain/result.dart';
import '../repositories/auth_repository.dart';

final class LogoutUser {
  const LogoutUser(this._repository);

  final AuthRepository _repository;

  Future<AppResult<void>> call() => _repository.logout();
}
