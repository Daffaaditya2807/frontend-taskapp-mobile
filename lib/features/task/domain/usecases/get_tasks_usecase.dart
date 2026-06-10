import '../entities/task_response_entity.dart';
import '../repositories/task_repository.dart';

class GetTasksUseCase {
  const GetTasksUseCase(this._repository);

  final TaskRepository _repository;

  Future<TaskResponseEntity> call({
    required int page,
    required int limit,
    String search = '',
  }) {
    return _repository.getTasks(page: page, limit: limit, search: search);
  }
}
