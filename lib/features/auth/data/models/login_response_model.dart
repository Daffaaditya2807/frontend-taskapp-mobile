import '../../domain/entities/login_response_entity.dart';
import 'user_model.dart';

class LoginResponseModel extends LoginResponseEntity {
  const LoginResponseModel({
    required super.accessToken,
    required super.refreshToken,
    required super.user,
  });

  factory LoginResponseModel.fromJson(Map<String, dynamic> json) {
    final data = json['data'] as Map<String, dynamic>?;

    if (data == null) {
      throw Exception('Data login tidak ditemukan');
    }

    return LoginResponseModel(
      accessToken: data['access_token'] ?? data['token'] ?? '',
      refreshToken: data['refresh_token'] ?? '',
      user: UserModel.fromJson(data['user'] ?? {}),
    );
  }
}
