part of 'volunteer_bloc.dart';

enum VolunteerStatus { initial, loading, populated, failure }

final class VolunteerState extends Equatable {
  const VolunteerState({
    this.status = VolunteerStatus.initial,
    this.tasks = const [],
    this.volunteerName = '',
  });

  final VolunteerStatus status;
  final List<ChurchTask> tasks;
  final String volunteerName;

  int get completedCount => tasks.where((t) => t.isCompleted).length;
  int get totalCount => tasks.length;

  VolunteerState copyWith({
    VolunteerStatus? status,
    List<ChurchTask>? tasks,
    String? volunteerName,
  }) {
    return VolunteerState(
      status: status ?? this.status,
      tasks: tasks ?? this.tasks,
      volunteerName: volunteerName ?? this.volunteerName,
    );
  }

  @override
  List<Object?> get props => [status, tasks, volunteerName];
}
