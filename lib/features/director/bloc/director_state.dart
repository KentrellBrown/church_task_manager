part of 'director_bloc.dart';

enum DirectorStatus { initial, loading, populated, failure }

final class DirectorState extends Equatable {
  const DirectorState({
    this.status = DirectorStatus.initial,
    this.tasks = const [],
  });

  final DirectorStatus status;
  final List<ChurchTask> tasks;

  int get completedCount => tasks.where((t) => t.isCompleted).length;
  int get totalCount => tasks.length;

  DirectorState copyWith({
    DirectorStatus? status,
    List<ChurchTask>? tasks,
  }) {
    return DirectorState(
      status: status ?? this.status,
      tasks: tasks ?? this.tasks,
    );
  }

  @override
  List<Object?> get props => [status, tasks];
}
