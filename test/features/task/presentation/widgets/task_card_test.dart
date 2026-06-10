import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taskapp/features/task/domain/entities/task_entity.dart';
import 'package:taskapp/features/task/presentation/widgets/task_card.dart';

void main() {
  group('TaskCard', () {
    testWidgets('shows task title, status, and done icon', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TaskCard(
              task: _task(status: 'done'),
              onTap: () {},
              onEdit: () {},
              onDelete: () {},
            ),
          ),
        ),
      );

      expect(find.text('Unit test task'), findsOneWidget);
      expect(find.text('done'), findsOneWidget);
      expect(find.byIcon(Icons.check_circle_outline_rounded), findsOneWidget);
      expect(find.byIcon(Icons.pending_actions_rounded), findsNothing);
    });

    testWidgets('shows pending icon when task is not done', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TaskCard(
              task: _task(status: 'pending'),
              onTap: () {},
              onEdit: () {},
              onDelete: () {},
            ),
          ),
        ),
      );

      expect(find.text('pending'), findsOneWidget);
      expect(find.byIcon(Icons.pending_actions_rounded), findsOneWidget);
      expect(find.byIcon(Icons.check_circle_outline_rounded), findsNothing);
    });

    testWidgets('calls callbacks when card actions are tapped', (tester) async {
      var cardTapCount = 0;
      var editTapCount = 0;
      var deleteTapCount = 0;

      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: TaskCard(
              task: _task(),
              onTap: () => cardTapCount++,
              onEdit: () => editTapCount++,
              onDelete: () => deleteTapCount++,
            ),
          ),
        ),
      );

      await tester.tap(find.byType(TaskCard));
      await tester.tap(find.byIcon(Icons.edit_outlined));
      await tester.tap(find.byIcon(Icons.delete_outline_rounded));
      await tester.pump();

      expect(cardTapCount, 1);
      expect(editTapCount, 1);
      expect(deleteTapCount, 1);
    });
  });
}

TaskEntity _task({String status = 'done'}) {
  return TaskEntity(
    id: 1,
    userId: 10,
    title: 'Unit test task',
    description: 'Task used for widget tests',
    status: status,
    createdAt: DateTime.parse('2026-06-10T08:00:00.000Z'),
    updatedAt: DateTime.parse('2026-06-10T09:00:00.000Z'),
  );
}
