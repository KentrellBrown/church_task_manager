import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../repository/task_repository.dart';
import '../../../theme/app_theme.dart';
import '../bloc/volunteer_bloc.dart';
import '../widgets/widgets.dart';

class VolunteerChecklistPage extends StatelessWidget {
  const VolunteerChecklistPage({
    super.key,
    required this.repository,
    required this.volunteerName,
  });

  final TaskRepository repository;
  final String volunteerName;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => VolunteerBloc(repository: repository)
        ..add(VolunteerTasksSubscribed(volunteerName: volunteerName)),
      child: VolunteerChecklistView(volunteerName: volunteerName),
    );
  }
}

class VolunteerChecklistView extends StatelessWidget {
  const VolunteerChecklistView({super.key, required this.volunteerName});

  final String volunteerName;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocListener<VolunteerBloc, VolunteerState>(
      listenWhen: (prev, curr) => curr.status == VolunteerStatus.failure,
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
          title: const Text('Opening Checklist'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded),
            onPressed: () => Navigator.pop(context),
          ),
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(44),
            child: BlocBuilder<VolunteerBloc, VolunteerState>(
              buildWhen: (prev, curr) =>
                  prev.completedCount != curr.completedCount ||
                  prev.totalCount != curr.totalCount,
              builder: (context, state) {
                final progress = state.totalCount == 0
                    ? 0.0
                    : state.completedCount / state.totalCount;
                return Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(4),
                              child: TweenAnimationBuilder<double>(
                                tween: Tween(begin: 0, end: progress),
                                duration: const Duration(milliseconds: 500),
                                curve: Curves.easeOutCubic,
                                builder: (context, value, _) =>
                                    LinearProgressIndicator(
                                  value: value,
                                  minHeight: 6,
                                  backgroundColor: AppColors.dimBorder,
                                  valueColor: AlwaysStoppedAnimation(
                                    progress >= 1.0
                                        ? AppColors.green
                                        : AppColors.gold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            '${state.completedCount}/${state.totalCount}',
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: AppColors.gold,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
        body: BlocBuilder<VolunteerBloc, VolunteerState>(
          builder: (context, state) {
            if (state.status == VolunteerStatus.initial ||
                state.status == VolunteerStatus.loading) {
              return const Center(
                child: CircularProgressIndicator(color: AppColors.gold),
              );
            }

            if (state.tasks.isEmpty) {
              return _NoTasksState();
            }

            final allDone = state.completedCount == state.totalCount;

            return ListView(
              padding: const EdgeInsets.only(top: 12, bottom: 40),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
                  child: Text(
                    'Hi, $volunteerName! Tap each task as you complete it.',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: AppColors.muted,
                      height: 1.4,
                    ),
                  ),
                ),
                ...state.tasks.map(
                  (task) => ChecklistTaskTile(
                    task: task,
                    onComplete: () => context
                        .read<VolunteerBloc>()
                        .add(VolunteerTaskCompleted(taskId: task.id)),
                  ),
                ),
                if (allDone) ...[
                  const SizedBox(height: 28),
                  _AllDoneBanner(),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _NoTasksState extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.surface,
                border: Border.all(color: AppColors.cardBorder),
              ),
              child: const Icon(Icons.hourglass_empty_rounded,
                  color: AppColors.muted, size: 34),
            ),
            const SizedBox(height: 20),
            Text(
              'No tasks yet',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'The director has not added any tasks. Check back in a moment.',
              style: Theme.of(context).textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class _AllDoneBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              AppColors.green.withValues(alpha: 0.12),
              AppColors.green.withValues(alpha: 0.06),
            ],
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: AppColors.green.withValues(alpha: 0.35),
            width: 1.5,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.green.withValues(alpha: 0.15),
                border: Border.all(color: AppColors.green, width: 1.5),
              ),
              child: const Icon(Icons.celebration_rounded,
                  color: AppColors.green, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'All Done!',
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: AppColors.green,
                    ),
                  ),
                  Text(
                    'Great work. The building is ready to open.',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: AppColors.green.withValues(alpha: 0.8),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
