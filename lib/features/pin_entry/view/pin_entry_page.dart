import 'package:flutter/material.dart';
import '../../../repository/task_repository.dart';
import '../../../theme/app_theme.dart';
import '../../director/view/director_page.dart';

class PinEntryPage extends StatefulWidget {
  const PinEntryPage({super.key, required this.repository});

  final TaskRepository repository;

  @override
  State<PinEntryPage> createState() => _PinEntryPageState();
}

class _PinEntryPageState extends State<PinEntryPage>
    with SingleTickerProviderStateMixin {
  static const _correctPin = '1234';
  final List<String> _digits = [];
  bool _error = false;
  late final AnimationController _shakeController;
  late final Animation<double> _shake;

  @override
  void initState() {
    super.initState();
    _shakeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
    _shake = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _shakeController, curve: Curves.elasticIn),
    );
    _shakeController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _shakeController.reset();
        setState(() {
          _digits.clear();
          _error = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _shakeController.dispose();
    super.dispose();
  }

  void _onDigit(String d) {
    if (_digits.length >= 4) return;
    setState(() => _digits.add(d));
    if (_digits.length == 4) _verify();
  }

  void _onDelete() {
    if (_digits.isEmpty) return;
    setState(() => _digits.removeLast());
  }

  void _verify() {
    if (_digits.join() == _correctPin) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => DirectorPage(repository: widget.repository),
        ),
      );
    } else {
      setState(() => _error = true);
      _shakeController.forward();
    }
  }

  Widget _buildKey(String label, {VoidCallback? onTap, bool isClear = false}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(40),
        splashColor: AppColors.gold.withValues(alpha: 0.2),
        child: Container(
          width: 72,
          height: 72,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isClear ? Colors.transparent : AppColors.card,
            border: Border.all(
              color: isClear ? Colors.transparent : AppColors.cardBorder,
              width: 1,
            ),
          ),
          alignment: Alignment.center,
          child: isClear
              ? const Icon(Icons.backspace_outlined,
                  color: AppColors.muted, size: 22)
              : Text(
                  label,
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        color: AppColors.warmWhite,
                        fontWeight: FontWeight.w600,
                      ),
                ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Director Login'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            children: [
              const Spacer(flex: 2),
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.goldSurface,
                  border: Border.all(color: AppColors.goldDim, width: 1.5),
                ),
                child: const Icon(Icons.lock_outline_rounded,
                    color: AppColors.gold, size: 30),
              ),
              const SizedBox(height: 20),
              Text('Enter PIN', style: theme.textTheme.headlineLarge),
              const SizedBox(height: 6),
              Text(
                'Director access only',
                style: theme.textTheme.bodySmall,
              ),
              const SizedBox(height: 40),
              AnimatedBuilder(
                animation: _shake,
                builder: (context, child) => Transform.translate(
                  offset: Offset(
                      _error
                          ? 12 * (0.5 - _shake.value).abs() * 6
                          : 0,
                      0),
                  child: child,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(4, (i) {
                    final filled = i < _digits.length;
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.symmetric(horizontal: 10),
                      width: 18,
                      height: 18,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _error
                            ? AppColors.danger
                            : filled
                                ? AppColors.gold
                                : Colors.transparent,
                        border: Border.all(
                          color: _error
                              ? AppColors.danger
                              : filled
                                  ? AppColors.gold
                                  : AppColors.muted,
                          width: 2,
                        ),
                      ),
                    );
                  }),
                ),
              ),
              if (_error) ...[
                const SizedBox(height: 12),
                Text(
                  'Incorrect PIN. Try again.',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.danger,
                  ),
                ),
              ],
              const Spacer(flex: 2),
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 3,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                children: [
                  ...['1', '2', '3', '4', '5', '6', '7', '8', '9'].map(
                    (d) => Center(child: _buildKey(d, onTap: () => _onDigit(d))),
                  ),
                  const SizedBox.shrink(),
                  Center(child: _buildKey('0', onTap: () => _onDigit('0'))),
                  Center(
                      child: _buildKey('', isClear: true, onTap: _onDelete)),
                ],
              ),
              const Spacer(flex: 2),
            ],
          ),
        ),
      ),
    );
  }
}
