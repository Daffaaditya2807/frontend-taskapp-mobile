import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/task_entity.dart';
import 'task_providers.dart';

class TaskState {
  const TaskState({
    this.tasks = const [],
    this.isLoading = false,
    this.isLoadingMore = false,
    this.errorMessage,
    this.page = 1,
    this.limit = 10,
    this.totalPage = 1,
    this.search = '',
    this.isFromCache = false,
  });

  final List<TaskEntity> tasks;
  final bool isLoading;
  final bool isLoadingMore;
  final String? errorMessage;
  final int page;
  final int limit;
  final int totalPage;
  final String search;
  final bool isFromCache;

  bool get isEmpty => tasks.isEmpty && !isLoading;
  bool get hasMore => page < totalPage;

  TaskState copyWith({
    List<TaskEntity>? tasks,
    bool? isLoading,
    bool? isLoadingMore,
    String? errorMessage,
    int? page,
    int? limit,
    int? totalPage,
    String? search,
    bool? isFromCache,
    bool clearError = false,
  }) {
    return TaskState(
      tasks: tasks ?? this.tasks,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      page: page ?? this.page,
      limit: limit ?? this.limit,
      totalPage: totalPage ?? this.totalPage,
      search: search ?? this.search,
      isFromCache: isFromCache ?? this.isFromCache,
    );
  }
}

final taskControllerProvider = NotifierProvider<TaskController, TaskState>(
  TaskController.new,
);

class TaskController extends Notifier<TaskState> {
  @override
  TaskState build() {
    return const TaskState();
  }

  Future<void> fetchInitialTasks() async {
    state = state.copyWith(
      isLoading: true,
      page: 1,
      tasks: [],
      isFromCache: false,
      clearError: true,
    );

    try {
      final useCase = ref.read(getTasksUseCaseProvider);

      final result = await useCase(
        page: 1,
        limit: state.limit,
        search: state.search,
      );

      state = state.copyWith(
        isLoading: false,
        tasks: result.tasks,
        page: result.pagination.page,
        totalPage: result.pagination.totalPage,
        isFromCache: result.isFromCache,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  Future<void> fetchMoreTasks() async {
    if (state.isLoadingMore || state.isLoading || !state.hasMore) return;

    state = state.copyWith(isLoadingMore: true, clearError: true);

    try {
      final nextPage = state.page + 1;
      final useCase = ref.read(getTasksUseCaseProvider);

      final result = await useCase(
        page: nextPage,
        limit: state.limit,
        search: state.search,
      );

      state = state.copyWith(
        isLoadingMore: false,
        tasks: [...state.tasks, ...result.tasks],
        page: result.pagination.page,
        totalPage: result.pagination.totalPage,
        isFromCache: result.isFromCache,
      );
    } catch (e) {
      state = state.copyWith(
        isLoadingMore: false,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }

  Future<bool> deleteTask(int id) async {
    try {
      final useCase = ref.read(deleteTaskUseCaseProvider);

      await useCase(id: id);

      state = state.copyWith(
        tasks: state.tasks.where((task) => task.id != id).toList(),
        clearError: true,
      );

      return true;
    } catch (e) {
      state = state.copyWith(
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );

      return false;
    }
  }

  Future<void> searchTasks(String keyword) async {
    state = state.copyWith(search: keyword, page: 1, tasks: []);

    await fetchInitialTasks();
  }

  Future<void> refreshTasks() async {
    await fetchInitialTasks();
  }
}
