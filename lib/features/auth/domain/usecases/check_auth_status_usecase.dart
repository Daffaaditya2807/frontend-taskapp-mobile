import '../repositories/auth_repository.dart';

class CheckAuthStatusUseCase {
  const CheckAuthStatusUseCase(this._repository);

  final AuthRepository _repository;

  Future<bool> call() async {
    final accessToken = await _repository.getAccessToken();
    final refreshToken = await _repository.getRefreshToken();

    if (accessToken == null || accessToken.isEmpty) {
      return false;
    }

    if (refreshToken == null || refreshToken.isEmpty) {
      return false;
    }

    try {
      await _repository.refreshToken();
      return true;
    } catch (_) {
      await _repository.logout();
      return false;
    }
  }
}
