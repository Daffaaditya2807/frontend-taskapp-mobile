import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taskapp/features/task/presentation/widgets/task_empty_view.dart';

void main() {
  group('TaskEmptyView', () {
    testWidgets('shows empty task message', (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(body: TaskEmptyView()),
        ),
      );

      expect(find.byIcon(Icons.inbox_outlined), findsOneWidget);
      expect(find.text('Data task kosong'), findsOneWidget);
      expect(find.text('Belum ada task yang tersedia.'), findsOneWidget);
    });
  });
}
