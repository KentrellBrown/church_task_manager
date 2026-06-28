import 'package:flutter/material.dart';
import 'features/role_selection/view/role_selection_page.dart';
import 'repository/task_repository.dart';
import 'theme/app_theme.dart';

class ChurchTaskApp extends StatelessWidget {
  const ChurchTaskApp({super.key, required this.repository});

  final TaskRepository repository;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TIC Task Manager',
      theme: AppTheme.dark,
      home: RoleSelectionPage(repository: repository),
      debugShowCheckedModeBanner: false,
    );
  }
}
