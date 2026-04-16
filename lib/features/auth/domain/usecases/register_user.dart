import '../../../../core/domain/result.dart';
import '../entities/auth_user.dart';
import '../repositories/auth_repository.dart';

final class RegisterUser {
  const RegisterUser(this._repository);

  final AuthRepository _repository;

  Future<AppResult<AuthUser>> call({
    required String fullName,
    required String email,
    required String password,
  }) {
    return _repository.register(
      fullName: fullName,
      email: email,
      password: password,
    );
  }
}
