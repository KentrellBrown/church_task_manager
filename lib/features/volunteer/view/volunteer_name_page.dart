import 'package:flutter/material.dart';
import '../../../repository/task_repository.dart';
import '../../../theme/app_theme.dart';
import 'volunteer_checklist_page.dart';

class VolunteerNamePage extends StatefulWidget {
  const VolunteerNamePage({super.key, required this.repository});

  final TaskRepository repository;

  @override
  State<VolunteerNamePage> createState() => _VolunteerNamePageState();
}

class _VolunteerNamePageState extends State<VolunteerNamePage> {
  final _controller = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _proceed() {
    if (!_formKey.currentState!.validate()) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => VolunteerChecklistPage(
          repository: widget.repository,
          volunteerName: _controller.text.trim(),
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
        title: const Text('Volunteer Check-In'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Spacer(flex: 2),
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppColors.gold.withValues(alpha: 0.2),
                        AppColors.goldSurface,
                      ],
                    ),
                    border: Border.all(color: AppColors.goldDim, width: 1.5),
                  ),
                  child: const Icon(Icons.waving_hand_rounded,
                      color: AppColors.gold, size: 36),
                ),
                const SizedBox(height: 28),
                Text(
                  'Welcome, Volunteer!',
                  style: theme.textTheme.displayMedium,
                ),
                const SizedBox(height: 10),
                Text(
                  'Enter your first name to get started with today\'s opening tasks.',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: AppColors.muted,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 36),
                TextFormField(
                  controller: _controller,
                  autofocus: true,
                  style: theme.textTheme.bodyLarge,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Your first name',
                    hintText: 'e.g. Marcus',
                    prefixIcon: Icon(Icons.person_outline_rounded,
                        color: AppColors.gold),
                  ),
                  validator: (v) =>
                      (v == null || v.trim().isEmpty) ? 'Please enter your name' : null,
                  onFieldSubmitted: (_) => _proceed(),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _proceed,
                  child: const Text("Let's Go"),
                ),
                const Spacer(flex: 3),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
