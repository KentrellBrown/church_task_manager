import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/church_task.dart';
import '../../../repository/task_repository.dart';
import '../../../theme/app_theme.dart';
import '../bloc/director_bloc.dart';
import '../widgets/widgets.dart';

class DirectorPage extends StatelessWidget {
  const DirectorPage({super.key, required this.repository});

  final TaskRepository repository;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DirectorBloc(repository: repository)
        ..add(const DirectorTasksSubscribed()),
      child: const DirectorView(),
    );
  }
}

class DirectorView extends StatelessWidget {
  const DirectorView({super.key});

  void _showAddTaskSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => AddTaskSheet(
        onAdd: (name, desc) {
          context
              .read<DirectorBloc>()
              .add(DirectorTaskAdded(name: name, description: desc));
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocListener<DirectorBloc, DirectorState>(
      listenWhen: (prev, curr) => curr.status == DirectorStatus.failure,
      listener: (context, state) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            const SnackBar(content: Text('Something went wrong. Please try again.')),
          );
      },
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('Director Dashboard'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () => Navigator.pop(context),
          ),
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 16),
              child: Center(child: LiveIndicator()),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showAddTaskSheet(context),
          icon: const Icon(Icons.add_rounded, size: 22),
          label: Text(
            'Add Task',
            style: theme.textTheme.labelLarge,
          ),
          backgroundColor: AppColors.gold,
          foregroundColor: AppColors.background,
        ),
        body: BlocBuilder<DirectorBloc, DirectorState>(
          builder: (context, state) {
            if (state.status == DirectorStatus.initial ||
                state.status == DirectorStatus.loading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.gold),
              );
            }

            return Column(
              children: [
                ProgressHeader(
                  completed: state.completedCount,
                  total: state.totalCount,
                ),
                Expanded(
                  child: state.tasks.isEmpty
                      ? _EmptyState(onAdd: () => _showAddTaskSheet(context))
                      : _TaskList(tasks: state.tasks),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _TaskList extends StatelessWidget {
  const _TaskList({required this.tasks});

  final List<ChurchTask> tasks;

  @override
  Widget build(BuildContext context) {
    final pending = tasks.where((t) => !t.isCompleted).toList();
    final completed = tasks.where((t) => t.isCompleted).toList();

    return ListView(
      padding: const EdgeInsets.only(top: 12, bottom: 100),
      children: [
        if (pending.isNotEmpty) ...[
          _SectionHeader(
              label: 'PENDING', count: pending.length, color: AppColors.gold),
          ...pending.map((t) => DirectorTaskTile(
                task: t,
                onDelete: () => context
                    .read<DirectorBloc>()
                    .add(DirectorTaskDeleted(id: t.id)),
              )),
        ],
        if (completed.isNotEmpty) ...[
          const SizedBox(height: 8),
          _SectionHeader(
              label: 'COMPLETED', count: completed.length, color: AppColors.green),
          ...completed.map((t) => DirectorTaskTile(
                task: t,
                onDelete: () => context
                    .read<DirectorBloc>()
                    .add(DirectorTaskDeleted(id: t.id)),
              )),
        ],
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.label,
    required this.count,
    required this.color,
  });

  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 4),
      child: Row(
        children: [
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: color,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '$count',
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: color,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.onAdd});

  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.goldSurface,
                border: Border.all(color: AppColors.goldDim, width: 1.5),
              ),
              child: const Icon(Icons.playlist_add_rounded,
                  color: AppColors.gold, size: 40),
            ),
            const SizedBox(height: 20),
            Text(
              'No tasks yet',
              style: theme.textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Tap the button below to add your first opening task for volunteers.',
              style: theme.textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add_rounded, size: 20),
              label: const Text('Add First Task'),
            ),
          ],
        ),
      ),
    );
  }
}
