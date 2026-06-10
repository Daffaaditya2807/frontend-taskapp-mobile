import '../../../../core/constants/api_constant.dart';
import '../../../../core/network/api_client.dart';
import '../models/task_response_model.dart';

abstract class TaskRemoteDatasource {
  Future<TaskResponseModel> getTasks({
    required String accessToken,
    required int page,
    required int limit,
    String search,
  });

  Future<void> createTask({
    required String accessToken,
    required String title,
    required String description,
    required String status,
  });

  Future<void> updateTask({
    required String accessToken,
    required int id,
    required String title,
    required String description,
    required String status,
  });

  Future<void> deleteTask({required String accessToken, required int id});
}

class TaskRemoteDatasourceImpl implements TaskRemoteDatasource {
  const TaskRemoteDatasourceImpl(this._apiClient);

  final ApiClient _apiClient;

  @override
  Future<TaskResponseModel> getTasks({
    required String accessToken,
    required int page,
    required int limit,
    String search = '',
  }) async {
    final response = await _apiClient.get(
      ApiConstants.tasks,
      accessToken: accessToken,
      queryParameters: {
        'page': page.toString(),
        'limit': limit.toString(),
        if (search.trim().isNotEmpty) 'search': search.trim(),
      },
    );

    final status = response['status'] == true;

    if (!status) {
      throw Exception(response['message'] ?? 'Gagal mengambil data task');
    }

    return TaskResponseModel.fromJson(response);
  }

  @override
  Future<void> createTask({
    required String accessToken,
    required String title,
    required String description,
    required String status,
  }) async {
    final response = await _apiClient.post(
      ApiConstants.tasks,
      accessToken: accessToken,
      body: {'title': title, 'description': description, 'status': status},
    );

    final isSuccess = response['status'] == true;

    if (!isSuccess) {
      throw Exception(response['message'] ?? 'Gagal menambahkan task');
    }
  }

  @override
  Future<void> updateTask({
    required String accessToken,
    required int id,
    required String title,
    required String description,
    required String status,
  }) async {
    final response = await _apiClient.put(
      '${ApiConstants.tasks}/$id',
      accessToken: accessToken,
      body: {'title': title, 'description': description, 'status': status},
    );

    final isSuccess = response['status'] == true;

    if (!isSuccess) {
      throw Exception(response['message'] ?? 'Gagal mengubah task');
    }
  }

  @override
  Future<void> deleteTask({
    required String accessToken,
    required int id,
  }) async {
    final response = await _apiClient.delete(
      '${ApiConstants.tasks}/$id',
      accessToken: accessToken,
    );

    final isSuccess = response['status'] == true;

    if (!isSuccess) {
      throw Exception(response['message'] ?? 'Gagal menghapus task');
    }
  }
}
