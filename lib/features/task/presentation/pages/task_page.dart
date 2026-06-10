import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:taskapp/features/task/presentation/widgets/task_app_bar.dart';

import '../../../../core/constants/storage_keys.dart';
import '../../../../core/routing/route_names.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../auth/presentation/providers/auth_providers.dart';
import '../providers/task_controller_provider.dart';
import '../widgets/task_card.dart';
import '../widgets/task_empty_view.dart';
import '../widgets/task_error_view.dart';
import '../widgets/task_search_field.dart';

class TaskPage extends ConsumerStatefulWidget {
  const TaskPage({super.key});

  @override
  ConsumerState<TaskPage> createState() => _TaskPageState();
}

class _TaskPageState extends ConsumerState<TaskPage> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();

  Timer? _searchDebounce;
  String _lastSearchKeyword = '';
  bool _isLoggingOut = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(taskControllerProvider.notifier).fetchInitialTasks();
    });

    _scrollController.addListener(_onScroll);
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchDebounce?.cancel();
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    final position = _scrollController.position;

    if (position.pixels >= position.maxScrollExtent - 180) {
      ref.read(taskControllerProvider.notifier).fetchMoreTasks();
    }
  }

  void _onSearchChanged() {
    final keyword = _searchController.text.trim();

    setState(() {});

    if (_lastSearchKeyword == keyword) return;

    _searchDebounce?.cancel();

    _searchDebounce = Timer(const Duration(milliseconds: 600), () {
      _lastSearchKeyword = keyword;

      ref.read(taskControllerProvider.notifier).searchTasks(keyword);
    });
  }

  Future<void> _logout() async {
    if (_isLoggingOut) return;

    setState(() {
      _isLoggingOut = true;
    });

    try {
      await ref.read(logoutUseCaseProvider).call();
    } catch (_) {
      // Token invalid/expired or a 401 during logout should still end the
      // local session. AuthRepositoryImpl clears local auth data in finally.
    }

    if (!mounted) return;

    context.goNamed(RouteNames.login);
  }

  Future<void> _confirmLogout() async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Logout', style: AppTextStyles.boldLarge),
          content: const Text(
            'Apakah kamu yakin ingin keluar?',
            style: AppTextStyles.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () => context.pop(false),
              child: const Text('Batal', style: AppTextStyles.semiBoldSmall),
            ),
            FilledButton(
              onPressed: () => context.pop(true),
              child: Text(
                'Logout',
                style: AppTextStyles.semiBoldSmall.copyWith(
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (result == true) {
      await _logout();
    }
  }

  Future<void> _confirmDeleteTask(int id) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Hapus Task', style: AppTextStyles.boldLarge),
          content: const Text(
            'Apakah kamu yakin ingin menghapus task ini?',
            style: AppTextStyles.bodyMedium,
          ),
          actions: [
            TextButton(
              onPressed: () => dialogContext.pop(false),
              child: const Text('Batal', style: AppTextStyles.semiBoldSmall),
            ),
            FilledButton(
              onPressed: () => dialogContext.pop(true),
              style: FilledButton.styleFrom(backgroundColor: AppColors.error),
              child: Text(
                'Hapus',
                style: AppTextStyles.semiBoldSmall.copyWith(
                  color: AppColors.white,
                ),
              ),
            ),
          ],
        );
      },
    );

    if (result != true) return;

    final isSuccess = await ref
        .read(taskControllerProvider.notifier)
        .deleteTask(id);

    if (!mounted) return;

    if (isSuccess) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Task berhasil dihapus',
            style: AppTextStyles.bodySmall.copyWith(color: AppColors.white),
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    } else {
      final errorMessage = ref.read(taskControllerProvider).errorMessage;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            errorMessage ?? 'Gagal menghapus task',
            style: AppTextStyles.bodySmall.copyWith(color: AppColors.white),
          ),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final taskState = ref.watch(taskControllerProvider);
    final prefs = ref.watch(sharedPreferencesProvider);

    final name = prefs.getString(StorageKeys.userName) ?? 'User';
    final role = prefs.getString(StorageKeys.userRole) ?? '-';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: TaskAppBar(
        name: name,
        role: role,
        isLoggingOut: _isLoggingOut,
        onLogout: _confirmLogout,
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () {
            return ref.read(taskControllerProvider.notifier).refreshTasks();
          },
          child: CustomScrollView(
            controller: _scrollController,
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 12),
                sliver: SliverToBoxAdapter(
                  child: TaskSearchField(
                    controller: _searchController,
                    onClear: () {
                      _searchController.clear();
                    },
                  ),
                ),
              ),
              if (taskState.isFromCache)
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
                  sliver: SliverToBoxAdapter(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.orange.withOpacity(0.12),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.wifi_off_rounded,
                            color: Colors.orange,
                            size: 20,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Sedang Offline!',
                              style: AppTextStyles.semiBoldSmall.copyWith(
                                color: Colors.orange,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              if (taskState.isLoading)
                const SliverFillRemaining(
                  child: Center(child: CircularProgressIndicator()),
                )
              else if (taskState.errorMessage != null &&
                  taskState.tasks.isEmpty)
                SliverFillRemaining(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: TaskErrorView(
                      message: taskState.errorMessage!,
                      onRetry: () {
                        ref
                            .read(taskControllerProvider.notifier)
                            .fetchInitialTasks();
                      },
                    ),
                  ),
                )
              else if (taskState.isEmpty)
                const SliverFillRemaining(
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: TaskEmptyView(),
                  ),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 60),
                  sliver: SliverList.separated(
                    itemCount:
                        taskState.tasks.length +
                        (taskState.isLoadingMore ? 1 : 0),
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      if (index >= taskState.tasks.length) {
                        return Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primary,
                            ),
                          ),
                        );
                      }

                      final task = taskState.tasks[index];

                      return TaskCard(
                        task: task,
                        onTap: () {
                          context.pushNamed(
                            RouteNames.taskDetail,
                            pathParameters: {'id': task.id.toString()},
                            extra: task,
                          );
                        },
                        onEdit: () async {
                          final result = await context.pushNamed(
                            RouteNames.taskEdit,
                            pathParameters: {'id': task.id.toString()},
                            extra: task,
                          );

                          if (result == true) {
                            await ref
                                .read(taskControllerProvider.notifier)
                                .fetchInitialTasks();
                          }
                        },
                        onDelete: () {
                          _confirmDeleteTask(task.id);
                        },
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await context.pushNamed(RouteNames.taskCreate);

          if (result == true) {
            _searchController.clear();

            await ref.read(taskControllerProvider.notifier).fetchInitialTasks();
          }
        },
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        child: const Icon(Icons.add_rounded),
      ),
    );
  }
}
