import '../../domain/entities/task_response_entity.dart';
import 'pagination_model.dart';
import 'task_model.dart';

class TaskResponseModel extends TaskResponseEntity {
  const TaskResponseModel({
    required PaginationModel super.pagination,
    required super.search,
    required List<TaskModel> super.tasks,
    super.isFromCache = false,
  });

  factory TaskResponseModel.fromJson(
    Map<String, dynamic> json, {
    bool isFromCache = false,
  }) {
    final data = json['data'] as Map<String, dynamic>?;

    if (data == null) {
      throw Exception('Data task tidak ditemukan');
    }

    final taskList = data['tasks'] as List<dynamic>? ?? [];

    return TaskResponseModel(
      pagination: PaginationModel.fromJson(data['pagination'] ?? {}),
      search: data['search'] ?? '',
      tasks: taskList
          .map((item) => TaskModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      isFromCache: isFromCache,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'status': true,
      'message': 'Data dari cache',
      'data': {
        'pagination': (pagination as PaginationModel).toJson(),
        'search': search,
        'tasks': tasks.map((task) {
          return TaskModel(
            id: task.id,
            userId: task.userId,
            title: task.title,
            description: task.description,
            status: task.status,
            createdAt: task.createdAt,
            updatedAt: task.updatedAt,
          ).toJson();
        }).toList(),
      },
    };
  }
}
