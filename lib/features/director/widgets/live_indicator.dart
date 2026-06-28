import 'package:flutter/material.dart';
import '../../../theme/app_theme.dart';

class LiveIndicator extends StatefulWidget {
  const LiveIndicator({super.key});

  @override
  State<LiveIndicator> createState() => _LiveIndicatorState();
}

class _LiveIndicatorState extends State<LiveIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _pulse;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);
    _pulse = CurvedAnimation(parent: _controller, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedBuilder(
          animation: _pulse,
          builder: (context, _) => Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.green.withValues(alpha: 0.5 + _pulse.value * 0.5),
              boxShadow: [
                BoxShadow(
                  color: AppColors.green.withValues(alpha: _pulse.value * 0.6),
                  blurRadius: 6 + _pulse.value * 6,
                  spreadRadius: _pulse.value * 2,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          'LIVE',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppColors.green,
                fontWeight: FontWeight.w700,
                letterSpacing: 2,
              ),
        ),
      ],
    );
  }
}
