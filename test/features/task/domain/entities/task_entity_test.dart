import 'package:flutter_test/flutter_test.dart';
import 'package:taskapp/features/task/domain/entities/task_entity.dart';

void main() {
  group('TaskEntity', () {
    test('isDone should return true when status is done case-insensitively', () {
      const task = TaskEntity(
        id: 1,
        userId: 1,
        title: 'Finished task',
        description: 'Already completed',
        status: 'DONE',
        createdAt: null,
        updatedAt: null,
      );

      expect(task.isDone, isTrue);
    });

    test('isDone should return false when status is not done', () {
      const task = TaskEntity(
        id: 1,
        userId: 1,
        title: 'Open task',
        description: 'Still in progress',
        status: 'pending',
        createdAt: null,
        updatedAt: null,
      );

      expect(task.isDone, isFalse);
    });
  });
}
