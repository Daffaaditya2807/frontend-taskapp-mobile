import 'package:go_router/go_router.dart';
import 'package:taskapp/core/routing/route_names.dart';
import 'package:taskapp/features/task/presentation/pages/task_page.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/splash/presentation/pages/splash_page.dart';
import '../../features/task/domain/entities/task_entity.dart';
import '../../features/task/presentation/pages/task_create_page.dart';
import '../../features/task/presentation/pages/task_detail_not_found.dart';
import '../../features/task/presentation/pages/task_detail_page.dart';
import '../../features/task/presentation/pages/task_edit_page.dart';

class AppRouter {
  const AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: RouteNames.splash,
        builder: (context, state) => const SplashPage(),
      ),
      GoRoute(
        path: '/login',
        name: RouteNames.login,
        builder: (context, state) => const LoginPage(),
      ),

      GoRoute(
        path: '/task',
        name: RouteNames.task,
        builder: (context, state) => const TaskPage(),
      ),
      GoRoute(
        path: '/tasks/create',
        name: RouteNames.taskCreate,
        builder: (context, state) => const TaskCreatePage(),
      ),
      GoRoute(
        path: '/tasks/:id/edit',
        name: RouteNames.taskEdit,
        builder: (context, state) {
          final task = state.extra as TaskEntity?;

          if (task == null) {
            return const TaskDetailNotFoundPage();
          }

          return TaskEditPage(task: task);
        },
      ),
      GoRoute(
        path: '/tasks/:id',
        name: RouteNames.taskDetail,
        builder: (context, state) {
          final task = state.extra as TaskEntity?;

          if (task == null) {
            return const TaskDetailNotFoundPage();
          }

          return TaskDetailPage(task: task);
        },
      ),
    ],
  );
}
