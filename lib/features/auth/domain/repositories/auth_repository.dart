import '../entities/login_response_entity.dart';

abstract class AuthRepository {
  Future<LoginResponseEntity> login({
    required String email,
    required String password,
  });

  Future<String?> getAccessToken();

  Future<String?> getRefreshToken();

  Future<String> refreshToken();

  Future<void> logout();
}
