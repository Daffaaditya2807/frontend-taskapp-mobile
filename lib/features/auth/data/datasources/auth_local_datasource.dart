import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/constants/storage_keys.dart';
import '../../domain/entities/login_response_entity.dart';

abstract class AuthLocalDatasource {
  Future<void> saveAuthData(LoginResponseEntity data);

  Future<String?> getAccessToken();

  Future<String?> getRefreshToken();

  Future<void> saveAccessToken(String accessToken);

  Future<void> clearAuthData();
}

class AuthLocalDatasourceImpl implements AuthLocalDatasource {
  const AuthLocalDatasourceImpl(this._prefs);

  final SharedPreferences _prefs;

  @override
  Future<void> saveAuthData(LoginResponseEntity data) async {
    await _prefs.setString(StorageKeys.accessToken, data.accessToken);
    await _prefs.setString(StorageKeys.refreshToken, data.refreshToken);

    await _prefs.setInt(StorageKeys.userId, data.user.id);
    await _prefs.setString(StorageKeys.userName, data.user.name);
    await _prefs.setString(StorageKeys.userEmail, data.user.email);
    await _prefs.setString(StorageKeys.userRole, data.user.role);
  }

  @override
  Future<String?> getAccessToken() async {
    return _prefs.getString(StorageKeys.accessToken);
  }

  @override
  Future<String?> getRefreshToken() async {
    return _prefs.getString(StorageKeys.refreshToken);
  }

  @override
  Future<void> saveAccessToken(String accessToken) async {
    await _prefs.setString(StorageKeys.accessToken, accessToken);
  }

  @override
  Future<void> clearAuthData() async {
    await _prefs.remove(StorageKeys.accessToken);
    await _prefs.remove(StorageKeys.refreshToken);

    await _prefs.remove(StorageKeys.userId);
    await _prefs.remove(StorageKeys.userName);
    await _prefs.remove(StorageKeys.userEmail);
    await _prefs.remove(StorageKeys.userRole);
  }
}
