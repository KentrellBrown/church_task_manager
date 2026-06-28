import 'package:flutter/material.dart';
import '../../../data/models/church_task.dart';
import '../../../theme/app_theme.dart';

class DirectorTaskTile extends StatelessWidget {
  const DirectorTaskTile({
    super.key,
    required this.task,
    required this.onDelete,
  });

  final ChurchTask task;
  final VoidCallback onDelete;

  String _formatTime(DateTime dt) {
    final h = dt.hour > 12 ? dt.hour - 12 : (dt.hour == 0 ? 12 : dt.hour);
    final m = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '$h:$m $period';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Dismissible(
      key: ValueKey(task.id),
      direction: DismissDirection.endToStart,
      confirmDismiss: (_) async {
        return await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: const Text('Delete Task'),
            content: Text(
              'Remove "${task.name}" from the list? This cannot be undone.',
              style: theme.textTheme.bodyMedium,
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: const Text('Cancel',
                    style: TextStyle(color: AppColors.muted)),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('Delete',
                    style: TextStyle(color: AppColors.danger)),
              ),
            ],
          ),
        );
      },
      onDismissed: (_) => onDelete(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 24),
        decoration: BoxDecoration(
          color: AppColors.danger.withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(16),
        ),
        child: const Icon(Icons.delete_outline_rounded,
            color: AppColors.danger, size: 24),
      ),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: task.isCompleted
              ? AppColors.greenSurface
              : AppColors.card,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: task.isCompleted
                ? AppColors.green.withValues(alpha: 0.3)
                : AppColors.cardBorder,
            width: 1,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: task.isCompleted
                      ? AppColors.green.withValues(alpha: 0.15)
                      : AppColors.goldSurface,
                  border: Border.all(
                    color: task.isCompleted ? AppColors.green : AppColors.goldDim,
                    width: 1.5,
                  ),
                ),
                child: Icon(
                  task.isCompleted
                      ? Icons.check_rounded
                      : Icons.radio_button_unchecked_rounded,
                  color: task.isCompleted ? AppColors.green : AppColors.goldDim,
                  size: 20,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: task.isCompleted
                            ? AppColors.muted
                            : AppColors.warmWhite,
                        decoration: task.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                        decorationColor: AppColors.muted,
                      ),
                    ),
                    if (task.description != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        task.description!,
                        style: theme.textTheme.bodySmall,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                    if (task.isCompleted &&
                        task.completedBy != null &&
                        task.completedAt != null) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(Icons.person_outline_rounded,
                              size: 12, color: AppColors.green.withValues(alpha: 0.8)),
                          const SizedBox(width: 4),
                          Text(
                            task.completedBy!,
                            style: theme.textTheme.labelMedium?.copyWith(
                              color: AppColors.green.withValues(alpha: 0.9),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Icon(Icons.schedule_rounded,
                              size: 12, color: AppColors.muted),
                          const SizedBox(width: 4),
                          Text(
                            _formatTime(task.completedAt!),
                            style: theme.textTheme.labelMedium,
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
              if (!task.isCompleted)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.goldSurface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColors.goldDim, width: 1),
                  ),
                  child: Text(
                    'PENDING',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: AppColors.gold,
                      letterSpacing: 1.5,
                    ),
                  ),
                )
              else
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: AppColors.greenSurface,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: AppColors.green.withValues(alpha: 0.4), width: 1),
                  ),
                  child: Text(
                    'DONE',
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: AppColors.green,
                      letterSpacing: 1.5,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
