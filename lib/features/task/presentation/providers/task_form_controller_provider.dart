import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'task_providers.dart';

class TaskFormState {
  const TaskFormState({this.isLoading = false, this.errorMessage});

  final bool isLoading;
  final String? errorMessage;

  TaskFormState copyWith({
    bool? isLoading,
    String? errorMessage,
    bool clearError = false,
  }) {
    return TaskFormState(
      isLoading: isLoading ?? this.isLoading,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
    );
  }
}

final taskFormControllerProvider =
    NotifierProvider<TaskFormController, TaskFormState>(TaskFormController.new);

class TaskFormController extends Notifier<TaskFormState> {
  @override
  TaskFormState build() {
    return const TaskFormState();
  }

  Future<bool> createTask({
    required String title,
    required String description,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final useCase = ref.read(createTaskUseCaseProvider);

      await useCase(title: title, description: description, status: 'Pending');

      state = state.copyWith(isLoading: false);

      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );

      return false;
    }
  }

  Future<bool> updateTask({
    required int id,
    required String title,
    required String description,
    required String status,
  }) async {
    state = state.copyWith(isLoading: true, clearError: true);

    try {
      final useCase = ref.read(updateTaskUseCaseProvider);

      await useCase(
        id: id,
        title: title,
        description: description,
        status: status,
      );

      state = state.copyWith(isLoading: false);

      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );

      return false;
    }
  }
}
