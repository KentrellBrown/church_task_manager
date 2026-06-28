part of 'volunteer_bloc.dart';

sealed class VolunteerEvent extends Equatable {
  const VolunteerEvent();
  @override
  List<Object?> get props => [];
}

final class VolunteerTasksSubscribed extends VolunteerEvent {
  const VolunteerTasksSubscribed({required this.volunteerName});
  final String volunteerName;
  @override
  List<Object?> get props => [volunteerName];
}

final class VolunteerTaskCompleted extends VolunteerEvent {
  const VolunteerTaskCompleted({required this.taskId});
  final String taskId;
  @override
  List<Object?> get props => [taskId];
}

final class _VolunteerTasksUpdated extends VolunteerEvent {
  const _VolunteerTasksUpdated(this.tasks);
  final List<ChurchTask> tasks;
  @override
  List<Object?> get props => [tasks];
}
