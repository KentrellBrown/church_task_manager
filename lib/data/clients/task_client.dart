import '../models/church_task.dart';

abstract interface class TaskClient {
  Stream<List<ChurchTask>> watchTasks();
  Future<List<ChurchTask>> getTasks();
  Future<void> addTask(ChurchTask task);
  Future<void> deleteTask(String id);
  Future<void> completeTask(String id, String completedBy);
}
