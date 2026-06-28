import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/church_task.dart';
import '../../../repository/task_repository.dart';

part 'volunteer_event.dart';
part 'volunteer_state.dart';

class VolunteerBloc extends Bloc<VolunteerEvent, VolunteerState> {
  VolunteerBloc({required TaskRepository repository})
      : _repository = repository,
        super(const VolunteerState()) {
    on<VolunteerTasksSubscribed>(_onSubscribed);
    on<VolunteerTaskCompleted>(_onTaskCompleted);
    on<_VolunteerTasksUpdated>(_onTasksUpdated);
  }

  final TaskRepository _repository;
  StreamSubscription<List<ChurchTask>>? _subscription;

  Future<void> _onSubscribed(
    VolunteerTasksSubscribed event,
    Emitter<VolunteerState> emit,
  ) async {
    emit(state.copyWith(
      status: VolunteerStatus.loading,
      volunteerName: event.volunteerName,
    ));
    await _subscription?.cancel();
    _subscription = _repository.watchTasks().listen(
      (tasks) => add(_VolunteerTasksUpdated(tasks)),
      onError: (Object error, StackTrace stackTrace) {
        emit(state.copyWith(status: VolunteerStatus.failure));
        addError(error, stackTrace);
      },
    );
  }

  Future<void> _onTaskCompleted(
    VolunteerTaskCompleted event,
    Emitter<VolunteerState> emit,
  ) async {
    try {
      await _repository.completeTask(event.taskId, state.volunteerName);
    } on Exception catch (error, stackTrace) {
      emit(state.copyWith(status: VolunteerStatus.failure));
      addError(error, stackTrace);
    }
  }

  void _onTasksUpdated(
    _VolunteerTasksUpdated event,
    Emitter<VolunteerState> emit,
  ) {
    emit(state.copyWith(
      status: VolunteerStatus.populated,
      tasks: event.tasks,
    ));
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
