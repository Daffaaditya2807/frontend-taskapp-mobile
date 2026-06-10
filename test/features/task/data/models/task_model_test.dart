import 'package:flutter_test/flutter_test.dart';
import 'package:taskapp/features/task/data/models/task_model.dart';

void main() {
  group('TaskModel', () {
    test('fromJson should parse task data correctly', () {
      final json = {
        'id': 1,
        'user_id': 7,
        'title': 'Write unit test',
        'description': 'Create a sample unit test for TaskModel',
        'status': 'done',
        'created_at': '2026-06-10T08:30:00.000Z',
        'updated_at': '2026-06-10T09:00:00.000Z',
      };

      final task = TaskModel.fromJson(json);

      expect(task.id, 1);
      expect(task.userId, 7);
      expect(task.title, 'Write unit test');
      expect(task.description, 'Create a sample unit test for TaskModel');
      expect(task.status, 'done');
      expect(task.createdAt, DateTime.parse('2026-06-10T08:30:00.000Z'));
      expect(task.updatedAt, DateTime.parse('2026-06-10T09:00:00.000Z'));
      expect(task.isDone, isTrue);
    });

    test('fromJson should use default values when fields are missing', () {
      final task = TaskModel.fromJson({});

      expect(task.id, 0);
      expect(task.userId, 0);
      expect(task.title, isEmpty);
      expect(task.description, isEmpty);
      expect(task.status, isEmpty);
      expect(task.createdAt, isNull);
      expect(task.updatedAt, isNull);
      expect(task.isDone, isFalse);
    });

    test('toJson should convert task model to API map format', () {
      final task = TaskModel(
        id: 2,
        userId: 8,
        title: 'Review task',
        description: 'Check test output',
        status: 'pending',
        createdAt: DateTime.parse('2026-06-10T10:00:00.000Z'),
        updatedAt: DateTime.parse('2026-06-10T10:15:00.000Z'),
      );

      expect(task.toJson(), {
        'id': 2,
        'user_id': 8,
        'title': 'Review task',
        'description': 'Check test output',
        'status': 'pending',
        'created_at': '2026-06-10T10:00:00.000Z',
        'updated_at': '2026-06-10T10:15:00.000Z',
      });
    });
  });
}
