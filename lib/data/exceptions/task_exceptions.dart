import 'package:equatable/equatable.dart';

sealed class TaskException with EquatableMixin implements Exception {
  const TaskException(this.error);
  final Object error;
  @override
  List<Object> get props => [error];
}

class AddTaskException extends TaskException {
  const AddTaskException(super.error);
}

class DeleteTaskException extends TaskException {
  const DeleteTaskException(super.error);
}

class CompleteTaskException extends TaskException {
  const CompleteTaskException(super.error);
}
