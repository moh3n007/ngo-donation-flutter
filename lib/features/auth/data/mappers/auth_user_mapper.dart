import 'package:ngo_donation_api/ngo_donation_api.dart';

import '../../../../core/domain/mappers/dto_mapper.dart';
import '../../domain/entities/auth_user.dart';

final class AuthUserMapper implements DtoMapper<AuthUserDto, AuthUser> {
  @override
  AuthUser map(AuthUserDto dto) {
    return AuthUser(
      id: dto.id,
      fullName: dto.fullName ?? '',
      email: dto.email ?? '',
    );
  }
}
