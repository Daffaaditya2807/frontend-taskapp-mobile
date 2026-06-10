import '../entities/task_response_entity.dart';

abstract class TaskRepository {
  Future<TaskResponseEntity> getTasks({
    required int page,
    required int limit,
    String search,
  });

  Future<void> createTask({
    required String title,
    required String description,
    String status = 'Pending',
  });

  Future<void> updateTask({
    required int id,
    required String title,
    required String description,
    required String status,
  });

  Future<void> deleteTask({required int id});
}
