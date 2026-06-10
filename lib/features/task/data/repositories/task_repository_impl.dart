import '../../../auth/domain/repositories/auth_repository.dart';
import '../../domain/entities/task_response_entity.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasource/task_local_datasource.dart';
import '../datasource/task_remote_datasource.dart';

class TaskRepositoryImpl implements TaskRepository {
  const TaskRepositoryImpl({
    required TaskRemoteDatasource remoteDatasource,
    required TaskLocalDatasource localDatasource,
    required AuthRepository authRepository,
  }) : _remoteDatasource = remoteDatasource,
       _localDatasource = localDatasource,
       _authRepository = authRepository;

  final TaskRemoteDatasource _remoteDatasource;
  final TaskLocalDatasource _localDatasource;
  final AuthRepository _authRepository;

  @override
  Future<TaskResponseEntity> getTasks({
    required int page,
    required int limit,
    String search = '',
  }) async {
    final accessToken = await _authRepository.getAccessToken();

    if (accessToken == null || accessToken.isEmpty) {
      throw Exception('Sesi login tidak ditemukan');
    }

    try {
      final response = await _remoteDatasource.getTasks(
        accessToken: accessToken,
        page: page,
        limit: limit,
        search: search,
      );

      await _localDatasource.cacheTasks(
        page: page,
        limit: limit,
        search: search,
        response: response,
      );

      return response;
    } catch (_) {
      try {
        final newAccessToken = await _authRepository.refreshToken();

        final response = await _remoteDatasource.getTasks(
          accessToken: newAccessToken,
          page: page,
          limit: limit,
          search: search,
        );

        await _localDatasource.cacheTasks(
          page: page,
          limit: limit,
          search: search,
          response: response,
        );

        return response;
      } catch (_) {
        final cachedResponse = await _localDatasource.getCachedTasks(
          page: page,
          limit: limit,
          search: search,
        );

        if (cachedResponse != null) {
          return cachedResponse;
        }

        throw Exception(
          'Gagal memuat data task. Periksa koneksi internet kamu.',
        );
      }
    }
  }

  @override
  Future<void> createTask({
    required String title,
    required String description,
    String status = 'Pending',
  }) async {
    final accessToken = await _authRepository.getAccessToken();

    if (accessToken == null || accessToken.isEmpty) {
      throw Exception('Sesi login tidak ditemukan');
    }

    try {
      await _remoteDatasource.createTask(
        accessToken: accessToken,
        title: title,
        description: description,
        status: status,
      );
    } catch (_) {
      final newAccessToken = await _authRepository.refreshToken();

      await _remoteDatasource.createTask(
        accessToken: newAccessToken,
        title: title,
        description: description,
        status: status,
      );
    }

    await _localDatasource.clearTaskCache();
  }

  @override
  Future<void> updateTask({
    required int id,
    required String title,
    required String description,
    required String status,
  }) async {
    final accessToken = await _authRepository.getAccessToken();

    if (accessToken == null || accessToken.isEmpty) {
      throw Exception('Sesi login tidak ditemukan');
    }

    try {
      await _remoteDatasource.updateTask(
        accessToken: accessToken,
        id: id,
        title: title,
        description: description,
        status: status,
      );
    } catch (_) {
      final newAccessToken = await _authRepository.refreshToken();

      await _remoteDatasource.updateTask(
        accessToken: newAccessToken,
        id: id,
        title: title,
        description: description,
        status: status,
      );
    }

    await _localDatasource.clearTaskCache();
  }

  @override
  Future<void> deleteTask({required int id}) async {
    final accessToken = await _authRepository.getAccessToken();

    if (accessToken == null || accessToken.isEmpty) {
      throw Exception('Sesi login tidak ditemukan');
    }

    try {
      await _remoteDatasource.deleteTask(accessToken: accessToken, id: id);
    } catch (_) {
      final newAccessToken = await _authRepository.refreshToken();

      await _remoteDatasource.deleteTask(accessToken: newAccessToken, id: id);
    }

    await _localDatasource.clearTaskCache();
  }
}
