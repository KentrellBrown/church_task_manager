import 'dart:async';
import '../exceptions/task_exceptions.dart';
import '../models/church_task.dart';
import 'task_client.dart';

class LocalTaskClient implements TaskClient {
  final _tasks = <ChurchTask>[];
  final _controller = StreamController<List<ChurchTask>>.broadcast();

  void _broadcast() => _controller.add(List.unmodifiable(_tasks));

  @override
  Stream<List<ChurchTask>> watchTasks() {
    Future.microtask(_broadcast);
    return _controller.stream;
  }

  @override
  Future<List<ChurchTask>> getTasks() async {
    return List.unmodifiable(_tasks);
  }

  @override
  Future<void> addTask(ChurchTask task) async {
    try {
      _tasks.add(task);
      _broadcast();
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(AddTaskException(error), stackTrace);
    }
  }

  @override
  Future<void> deleteTask(String id) async {
    try {
      _tasks.removeWhere((t) => t.id == id);
      _broadcast();
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(DeleteTaskException(error), stackTrace);
    }
  }

  @override
  Future<void> completeTask(String id, String completedBy) async {
    try {
      final index = _tasks.indexWhere((t) => t.id == id);
      if (index == -1) return;
      _tasks[index] = _tasks[index].copyWith(
        isCompleted: true,
        completedBy: completedBy,
        completedAt: DateTime.now(),
      );
      _broadcast();
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(CompleteTaskException(error), stackTrace);
    }
  }

  void dispose() => _controller.close();
}
