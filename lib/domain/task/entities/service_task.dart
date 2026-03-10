import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:flutter_application_1/domain/task/entities/task_enums.dart';

part 'service_task.freezed.dart';

/// Core domain entity representing a field service task.
/// Immutable by design via freezed — state mutations produce new instances.
@freezed
class ServiceTask with _$ServiceTask {
  const factory ServiceTask({
    required String id,
    required String title,
    required String description,
    required TaskStatus status,
    required TaskPriority priority,

    /// The date/time this task is due or was assigned.
    required DateTime assignedDate,

    /// Optional due date for the task.
    DateTime? dueDate,

    /// Name of the agent who owns this task.
    String? assignedTo,
  }) = _ServiceTask;
}
