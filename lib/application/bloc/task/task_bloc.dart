import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/application/bloc/task/task_event.dart';
import 'package:flutter_application_1/application/bloc/task/task_state.dart';
import 'package:flutter_application_1/domain/task/entities/service_task.dart';
import 'package:flutter_application_1/domain/task/entities/task_enums.dart';
import 'package:flutter_application_1/domain/task/repositories/i_task_repository.dart';
import 'package:flutter_application_1/application/core/utils/logger.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final ITaskRepository _repository;

  TaskBloc(this._repository) : super(const TaskState()) {
    on<LoadTasks>(_onLoadTasks);
    on<FilterByStatus>(_onFilterByStatus);
    on<SelectTask>(_onSelectTask);
    on<UpdateTaskStatus>(_onUpdateTaskStatus);
    on<CreateTask>(_onCreateTask);
    on<ClearError>(_onClearError);
  }

  Future<void> _onLoadTasks(LoadTasks event, Emitter<TaskState> emit) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    final result = await _repository.getTasks();

    result.fold(
      (failure) {
        final msg = failure.when(
          customError: (m) => m,
          genericError: (m) => m,
        );
        Logger.logError('TaskBloc._onLoadTasks failure: $msg');
        emit(state.copyWith(isLoading: false, errorMessage: msg));
      },
      (tasks) {
        Logger.logSuccess('TaskBloc loaded ${tasks.length} tasks');
        final filtered = _applyFilter(tasks, state.statusFilter);
        emit(state.copyWith(
          isLoading: false,
          tasks: tasks,
          filteredTasks: filtered,
          errorMessage: null,
        ));
      },
    );
  }

  void _onFilterByStatus(FilterByStatus event, Emitter<TaskState> emit) {
    final filtered = _applyFilter(state.tasks, event.status);
    emit(state.copyWith(statusFilter: event.status, filteredTasks: filtered));
  }

  void _onSelectTask(SelectTask event, Emitter<TaskState> emit) {
    emit(state.copyWith(selectedTask: event.task));
  }

  Future<void> _onUpdateTaskStatus(
    UpdateTaskStatus event,
    Emitter<TaskState> emit,
  ) async {
    emit(state.copyWith(isUpdating: true, errorMessage: null));

    final result = await _repository.updateTaskStatus(
      taskId: event.taskId,
      status: event.newStatus,
    );

    result.fold(
      (failure) {
        final msg = failure.when(
          customError: (m) => m,
          genericError: (m) => m,
        );
        Logger.logError('TaskBloc._onUpdateTaskStatus failure: $msg');
        emit(state.copyWith(isUpdating: false, errorMessage: msg));
      },
      (updatedTask) {
        Logger.logSuccess(
            'Task ${updatedTask.id} status → ${updatedTask.status.label}');

        final updatedList = state.tasks.map((t) {
          return t.id == updatedTask.id ? updatedTask : t;
        }).toList();

        final filtered = _applyFilter(updatedList, state.statusFilter);

        emit(state.copyWith(
          isUpdating: false,
          tasks: updatedList,
          filteredTasks: filtered,
          selectedTask: updatedTask,
          errorMessage: null,
        ));
      },
    );
  }

  Future<void> _onCreateTask(CreateTask event, Emitter<TaskState> emit) async {
    emit(state.copyWith(isCreating: true, errorMessage: null, taskCreatedSuccessfully: false));

    final result = await _repository.createTask(event.task);

    result.fold(
      (failure) {
        final msg = failure.when(
          customError: (m) => m,
          genericError: (m) => m,
        );
        Logger.logError('TaskBloc._onCreateTask failure: $msg');
        emit(state.copyWith(
          isCreating: false,
          errorMessage: msg,
          taskCreatedSuccessfully: false,
        ));
      },
      (newTask) {
        Logger.logSuccess('Created task: ${newTask.id}');
        final updatedList = [newTask, ...state.tasks];
        final filtered = _applyFilter(updatedList, state.statusFilter);
        emit(state.copyWith(
          isCreating: false,
          tasks: updatedList,
          filteredTasks: filtered,
          errorMessage: null,
          taskCreatedSuccessfully: true,
        ));
      },
    );
  }

  void _onClearError(ClearError event, Emitter<TaskState> emit) {
    emit(state.copyWith(errorMessage: null));
  }

  List<ServiceTask> _applyFilter(List<ServiceTask> tasks, TaskStatus? filter) {
    if (filter == null) return tasks;
    return tasks.where((t) => t.status == filter).toList();
  }
}
