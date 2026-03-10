import 'package:flutter_application_1/application/core/utils/typedefs.dart';
import 'package:flutter_application_1/domain/task/entities/service_task.dart';
import 'package:flutter_application_1/domain/task/entities/task_enums.dart';

/// Abstract repository that defines what the task data layer must provide.
/// The application layer depends ONLY on this contract, never on the implementation.
abstract class ITaskRepository {
  /// Fetch all tasks assigned to the current field agent.
  ResultFuture<List<ServiceTask>> getTasks();

  /// Fetch a single task by [id].
  ResultFuture<ServiceTask> getTaskById(String id);

  /// Update the [status] of the task identified by [taskId].
  ResultFuture<ServiceTask> updateTaskStatus({
    required String taskId,
    required TaskStatus status,
  });

  /// Create a new task and persist it.
  ResultFuture<ServiceTask> createTask(ServiceTask task);
}
