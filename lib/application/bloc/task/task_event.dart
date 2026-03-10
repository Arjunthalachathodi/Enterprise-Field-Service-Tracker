import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_application_1/domain/task/entities/service_task.dart';
import 'package:flutter_application_1/domain/task/entities/task_enums.dart';

part 'task_event.freezed.dart';

@freezed
class TaskEvent with _$TaskEvent {
  const factory TaskEvent.loadTasks() = LoadTasks;
  const factory TaskEvent.filterByStatus(TaskStatus? status) = FilterByStatus;
  const factory TaskEvent.selectTask(ServiceTask task) = SelectTask;
  const factory TaskEvent.updateTaskStatus({
    required String taskId,
    required TaskStatus newStatus,
  }) = UpdateTaskStatus;
  const factory TaskEvent.createTask(ServiceTask task) = CreateTask;
  const factory TaskEvent.clearError() = ClearError;
}
