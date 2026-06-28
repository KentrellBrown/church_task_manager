part of 'director_bloc.dart';

sealed class DirectorEvent extends Equatable {
  const DirectorEvent();
  @override
  List<Object?> get props => [];
}

final class DirectorTasksSubscribed extends DirectorEvent {
  const DirectorTasksSubscribed();
}

final class DirectorTaskAdded extends DirectorEvent {
  const DirectorTaskAdded({required this.name, this.description});
  final String name;
  final String? description;
  @override
  List<Object?> get props => [name, description];
}

final class DirectorTaskDeleted extends DirectorEvent {
  const DirectorTaskDeleted({required this.id});
  final String id;
  @override
  List<Object?> get props => [id];
}

final class _DirectorTasksUpdated extends DirectorEvent {
  const _DirectorTasksUpdated(this.tasks);
  final List<ChurchTask> tasks;
  @override
  List<Object?> get props => [tasks];
}
