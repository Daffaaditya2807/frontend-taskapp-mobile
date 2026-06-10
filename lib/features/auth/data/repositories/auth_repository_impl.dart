import '../../domain/entities/login_response_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_local_datasource.dart';
import '../datasources/auth_remote_datasource.dart';

class AuthRepositoryImpl implements AuthRepository {
  const AuthRepositoryImpl({
    required AuthRemoteDatasource remoteDatasource,
    required AuthLocalDatasource localDatasource,
  }) : _remoteDatasource = remoteDatasource,
       _localDatasource = localDatasource;

  final AuthRemoteDatasource _remoteDatasource;
  final AuthLocalDatasource _localDatasource;

  @override
  Future<LoginResponseEntity> login({
    required String email,
    required String password,
  }) async {
    final result = await _remoteDatasource.login(
      email: email,
      password: password,
    );

    await _localDatasource.saveAuthData(result);

    return result;
  }

  @override
  Future<String?> getAccessToken() {
    return _localDatasource.getAccessToken();
  }

  @override
  Future<String?> getRefreshToken() {
    return _localDatasource.getRefreshToken();
  }

  @override
  Future<String> refreshToken() async {
    final accessToken = await _localDatasource.getAccessToken();
    final refreshToken = await _localDatasource.getRefreshToken();

    if (accessToken == null || accessToken.isEmpty) {
      throw Exception('Access token tidak ditemukan');
    }

    if (refreshToken == null || refreshToken.isEmpty) {
      throw Exception('Refresh token tidak ditemukan');
    }

    final newAccessToken = await _remoteDatasource.refreshToken(
      accessToken: accessToken,
      refreshToken: refreshToken,
    );

    await _localDatasource.saveAccessToken(newAccessToken);

    return newAccessToken;
  }

  @override
  Future<void> logout() async {
    final accessToken = await _localDatasource.getAccessToken();
    final refreshToken = await _localDatasource.getRefreshToken();

    try {
      if (accessToken != null &&
          accessToken.isNotEmpty &&
          refreshToken != null &&
          refreshToken.isNotEmpty) {
        await _remoteDatasource.logout(
          accessToken: accessToken,
          refreshToken: refreshToken,
        );
      }
    } catch (_) {
    } finally {
      await _localDatasource.clearAuthData();
    }
  }
}
