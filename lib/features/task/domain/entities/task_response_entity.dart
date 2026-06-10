import 'pagination_entity.dart';
import 'task_entity.dart';

class TaskResponseEntity {
  const TaskResponseEntity({
    required this.pagination,
    required this.search,
    required this.tasks,
    this.isFromCache = false,
  });

  final PaginationEntity pagination;
  final String search;
  final List<TaskEntity> tasks;
  final bool isFromCache;
}
