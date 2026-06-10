import '../../../../core/constants/api_constant.dart';
import '../../../../core/network/api_client.dart';
import '../models/login_response_model.dart';

abstract class AuthRemoteDatasource {
  Future<LoginResponseModel> login({
    required String email,
    required String password,
  });

  Future<String> refreshToken({
    required String accessToken,
    required String refreshToken,
  });

  Future<void> logout({
    required String accessToken,
    required String refreshToken,
  });
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  const AuthRemoteDatasourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<LoginResponseModel> login({
    required String email,
    required String password,
  }) async {
    final response = await _apiClient.post(
      ApiConstants.login,
      body: {'email': email, 'password': password},
    );

    final status = response['status'] == true;

    if (!status) {
      throw Exception(response['message'] ?? 'Login gagal');
    }

    return LoginResponseModel.fromJson(response);
  }

  @override
  Future<String> refreshToken({
    required String accessToken,
    required String refreshToken,
  }) async {
    final response = await _apiClient.post(
      ApiConstants.refresh,
      accessToken: accessToken,
      body: {'refresh_token': refreshToken},
    );

    final status = response['status'] == true;

    if (!status) {
      throw Exception(response['message'] ?? 'Refresh token gagal');
    }

    final data = response['data'] as Map<String, dynamic>?;

    if (data == null) {
      throw Exception('Data refresh token tidak ditemukan');
    }

    return data['access_token'] ?? data['token'] ?? '';
  }

  @override
  Future<void> logout({
    required String accessToken,
    required String refreshToken,
  }) async {
    final response = await _apiClient.post(
      ApiConstants.logout,
      accessToken: accessToken,
      body: {'refresh_token': refreshToken},
    );

    final status = response['status'] == true;

    if (!status) {
      throw Exception(response['message'] ?? 'Logout gagal');
    }
  }
}
