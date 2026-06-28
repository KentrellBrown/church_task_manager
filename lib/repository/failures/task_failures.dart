import 'package:equatable/equatable.dart';

sealed class TaskFailure extends Equatable implements Exception {
  const TaskFailure(this.error);
  final Object? error;
  @override
  List<Object?> get props => [error];
}

class LoadTasksFailure extends TaskFailure {
  const LoadTasksFailure(super.error);
}

class AddTaskFailure extends TaskFailure {
  const AddTaskFailure(super.error);
}

class DeleteTaskFailure extends TaskFailure {
  const DeleteTaskFailure(super.error);
}

class CompleteTaskFailure extends TaskFailure {
  const CompleteTaskFailure(super.error);
}
