import '../data/clients/task_client.dart';
import '../data/models/church_task.dart';
import 'failures/task_failures.dart';

class TaskRepository {
  TaskRepository({required TaskClient client}) : _client = client;

  final TaskClient _client;

  Stream<List<ChurchTask>> watchTasks() => _client.watchTasks();

  Future<List<ChurchTask>> getTasks() async {
    try {
      return await _client.getTasks();
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(LoadTasksFailure(error), stackTrace);
    }
  }

  Future<void> addTask(ChurchTask task) async {
    try {
      await _client.addTask(task);
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(AddTaskFailure(error), stackTrace);
    }
  }

  Future<void> deleteTask(String id) async {
    try {
      await _client.deleteTask(id);
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(DeleteTaskFailure(error), stackTrace);
    }
  }

  Future<void> completeTask(String id, String completedBy) async {
    try {
      await _client.completeTask(id, completedBy);
    } on Exception catch (error, stackTrace) {
      Error.throwWithStackTrace(CompleteTaskFailure(error), stackTrace);
    }
  }
}
