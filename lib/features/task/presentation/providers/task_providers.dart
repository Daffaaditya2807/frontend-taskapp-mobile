import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../auth/presentation/providers/auth_providers.dart';

import '../../data/datasource/task_local_datasource.dart';
import '../../data/datasource/task_remote_datasource.dart';
import '../../data/repositories/task_repository_impl.dart';
import '../../domain/repositories/task_repository.dart';
import '../../domain/usecases/create_task_usecase.dart';
import '../../domain/usecases/delete_task_usecase.dart';
import '../../domain/usecases/get_tasks_usecase.dart';
import '../../domain/usecases/update_task_usecase.dart';

final taskRemoteDatasourceProvider = Provider<TaskRemoteDatasource>((ref) {
  final apiClient = ref.watch(apiClientProvider);
  return TaskRemoteDatasourceImpl(apiClient);
});

final taskLocalDatasourceProvider = Provider<TaskLocalDatasource>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return TaskLocalDatasourceImpl(prefs);
});

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  final remoteDatasource = ref.watch(taskRemoteDatasourceProvider);
  final localDatasource = ref.watch(taskLocalDatasourceProvider);
  final authRepository = ref.watch(authRepositoryProvider);

  return TaskRepositoryImpl(
    remoteDatasource: remoteDatasource,
    localDatasource: localDatasource,
    authRepository: authRepository,
  );
});

final getTasksUseCaseProvider = Provider<GetTasksUseCase>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return GetTasksUseCase(repository);
});

final createTaskUseCaseProvider = Provider<CreateTaskUseCase>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return CreateTaskUseCase(repository);
});

final updateTaskUseCaseProvider = Provider<UpdateTaskUseCase>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return UpdateTaskUseCase(repository);
});

final deleteTaskUseCaseProvider = Provider<DeleteTaskUseCase>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return DeleteTaskUseCase(repository);
});
