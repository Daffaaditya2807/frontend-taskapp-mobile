import '../repositories/task_repository.dart';

class CreateTaskUseCase {
  const CreateTaskUseCase(this._repository);

  final TaskRepository _repository;

  Future<void> call({
    required String title,
    required String description,
    String status = 'Pending',
  }) {
    return _repository.createTask(
      title: title,
      description: description,
      status: status,
    );
  }
}
