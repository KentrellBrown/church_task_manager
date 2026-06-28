import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';
import '../../../data/models/church_task.dart';
import '../../../repository/task_repository.dart';

part 'director_event.dart';
part 'director_state.dart';

class DirectorBloc extends Bloc<DirectorEvent, DirectorState> {
  DirectorBloc({required TaskRepository repository})
      : _repository = repository,
        super(const DirectorState()) {
    on<DirectorTasksSubscribed>(_onSubscribed);
    on<DirectorTaskAdded>(_onTaskAdded);
    on<DirectorTaskDeleted>(_onTaskDeleted);
    on<_DirectorTasksUpdated>(_onTasksUpdated);
  }

  final TaskRepository _repository;
  StreamSubscription<List<ChurchTask>>? _subscription;
  static const _uuid = Uuid();

  Future<void> _onSubscribed(
    DirectorTasksSubscribed event,
    Emitter<DirectorState> emit,
  ) async {
    emit(state.copyWith(status: DirectorStatus.loading));
    await _subscription?.cancel();
    _subscription = _repository.watchTasks().listen(
      (tasks) => add(_DirectorTasksUpdated(tasks)),
      onError: (Object error, StackTrace stackTrace) {
        emit(state.copyWith(status: DirectorStatus.failure));
        addError(error, stackTrace);
      },
    );
  }

  Future<void> _onTaskAdded(
    DirectorTaskAdded event,
    Emitter<DirectorState> emit,
  ) async {
    try {
      final task = ChurchTask(
        id: _uuid.v4(),
        name: event.name.trim(),
        description: event.description?.trim().isEmpty == true
            ? null
            : event.description?.trim(),
      );
      await _repository.addTask(task);
    } on Exception catch (error, stackTrace) {
      emit(state.copyWith(status: DirectorStatus.failure));
      addError(error, stackTrace);
    }
  }

  Future<void> _onTaskDeleted(
    DirectorTaskDeleted event,
    Emitter<DirectorState> emit,
  ) async {
    try {
      await _repository.deleteTask(event.id);
    } on Exception catch (error, stackTrace) {
      emit(state.copyWith(status: DirectorStatus.failure));
      addError(error, stackTrace);
    }
  }

  void _onTasksUpdated(
    _DirectorTasksUpdated event,
    Emitter<DirectorState> emit,
  ) {
    emit(state.copyWith(
      status: DirectorStatus.populated,
      tasks: event.tasks,
    ));
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
