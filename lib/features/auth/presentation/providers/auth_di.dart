import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/di/providers.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../data/mappers/auth_user_mapper.dart';
import '../../data/repositories/auth_repository_impl.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/login_user.dart';
import '../../domain/usecases/logout_user.dart';
import '../../domain/usecases/refresh_session.dart';
import '../../domain/usecases/register_user.dart';
import '../../domain/usecases/restore_session.dart';

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepositoryImpl(
    remote: ref.watch(authRemoteDataSourceProvider),
    tokenStorage: ref.watch(secureTokenStorageProvider),
    tokenRefresher: ref.watch(authTokenRefresherProvider),
    userMapper: AuthUserMapper(),
  );
});

final loginUserUseCaseProvider = Provider<LoginUser>((ref) {
  return LoginUser(ref.watch(authRepositoryProvider));
});

final registerUserUseCaseProvider = Provider<RegisterUser>((ref) {
  return RegisterUser(ref.watch(authRepositoryProvider));
});

final refreshSessionUseCaseProvider = Provider<RefreshSession>((ref) {
  return RefreshSession(ref.watch(authRepositoryProvider));
});

final logoutUserUseCaseProvider = Provider<LogoutUser>((ref) {
  return LogoutUser(ref.watch(authRepositoryProvider));
});

final restoreSessionUseCaseProvider = Provider<RestoreSession>((ref) {
  return RestoreSession(ref.watch(authRepositoryProvider));
});
