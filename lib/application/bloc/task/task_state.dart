import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_application_1/domain/task/entities/service_task.dart';
import 'package:flutter_application_1/domain/task/entities/task_enums.dart';

part 'task_state.freezed.dart';

@freezed
class TaskState with _$TaskState {
  const factory TaskState({
    @Default([]) List<ServiceTask> tasks,
    @Default([]) List<ServiceTask> filteredTasks,
    ServiceTask? selectedTask,
    TaskStatus? statusFilter,
    @Default(false) bool isLoading,
    @Default(false) bool isUpdating,
    @Default(false) bool isCreating,
    String? errorMessage,
    @Default(false) bool taskCreatedSuccessfully,
  }) = _TaskState;

  const factory TaskState.initial() = _InitialTaskState;
}
