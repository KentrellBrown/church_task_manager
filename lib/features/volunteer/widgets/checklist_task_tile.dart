import 'package:flutter/material.dart';
import '../../../data/models/church_task.dart';
import '../../../theme/app_theme.dart';

class ChecklistTaskTile extends StatefulWidget {
  const ChecklistTaskTile({
    super.key,
    required this.task,
    required this.onComplete,
  });

  final ChurchTask task;
  final VoidCallback onComplete;

  @override
  State<ChecklistTaskTile> createState() => _ChecklistTaskTileState();
}

class _ChecklistTaskTileState extends State<ChecklistTaskTile>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );
    _scale = Tween<double>(begin: 1.0, end: 0.97).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeIn),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _handleTap() {
    if (widget.task.isCompleted) return;
    _controller.forward().then((_) {
      widget.onComplete();
      _controller.reverse();
    });
  }

  String _formatTime(DateTime dt) {
    final h = dt.hour > 12 ? dt.hour - 12 : (dt.hour == 0 ? 12 : dt.hour);
    final m = dt.minute.toString().padLeft(2, '0');
    final period = dt.hour >= 12 ? 'PM' : 'AM';
    return '$h:$m $period';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final done = widget.task.isCompleted;

    return AnimatedBuilder(
      animation: _scale,
      builder: (context, child) => Transform.scale(
        scale: _scale.value,
        child: child,
      ),
      child: GestureDetector(
        onTap: _handleTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeOutCubic,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: done ? AppColors.greenSurface : AppColors.card,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: done
                  ? AppColors.green.withValues(alpha: 0.35)
                  : AppColors.cardBorder,
              width: 1.5,
            ),
            boxShadow: done
                ? [
                    BoxShadow(
                      color: AppColors.green.withValues(alpha: 0.08),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ]
                : [],
          ),
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutBack,
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: done
                        ? AppColors.green
                        : AppColors.goldSurface,
                    border: Border.all(
                      color: done ? AppColors.green : AppColors.gold,
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    done
                        ? Icons.check_rounded
                        : Icons.radio_button_unchecked_rounded,
                    color: done ? Colors.white : AppColors.gold,
                    size: done ? 28 : 26,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AnimatedDefaultTextStyle(
                        duration: const Duration(milliseconds: 300),
                        style: theme.textTheme.titleMedium!.copyWith(
                          color: done ? AppColors.muted : AppColors.warmWhite,
                          decoration:
                              done ? TextDecoration.lineThrough : null,
                          decorationColor: AppColors.muted,
                        ),
                        child: Text(widget.task.name),
                      ),
                      if (widget.task.description != null) ...[
                        const SizedBox(height: 3),
                        Text(
                          widget.task.description!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: done
                                ? AppColors.muted.withValues(alpha: 0.6)
                                : AppColors.muted,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                      if (done && widget.task.completedAt != null) ...[
                        const SizedBox(height: 6),
                        Row(
                          children: [
                            Icon(Icons.schedule_rounded,
                                size: 12,
                                color: AppColors.green.withValues(alpha: 0.8)),
                            const SizedBox(width: 4),
                            Text(
                              'Completed at ${_formatTime(widget.task.completedAt!)}',
                              style: theme.textTheme.labelMedium?.copyWith(
                                color: AppColors.green.withValues(alpha: 0.8),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  ),
                ),
                if (!done)
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: AppColors.goldSurface,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppColors.goldDim),
                    ),
                    child: Text(
                      'TAP',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: AppColors.gold,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
