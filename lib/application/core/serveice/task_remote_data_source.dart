import 'package:dio/dio.dart';
import 'package:flutter_application_1/domain/task/entities/service_task.dart';
import 'package:flutter_application_1/domain/task/entities/task_enums.dart';
import 'package:flutter_application_1/application/core/utils/logger.dart';

class TaskRemoteDataSource {
  final Dio _dio;

  TaskRemoteDataSource(this._dio);

  Future<List<ServiceTask>> fetchTasks() async {
    final response = await _dio.get(
      'https://jsonplaceholder.typicode.com/todos',
      queryParameters: {'_limit': 20},
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to fetch tasks: HTTP ${response.statusCode}');
    }

    final List<dynamic> data = response.data as List<dynamic>;
    return data.map((json) => _mapTodoToTask(json as Map<String, dynamic>)).toList();
  }

  Future<ServiceTask> updateTaskStatus({
    required String taskId,
    required TaskStatus status,
  }) async {
    final response = await _dio.patch(
      'https://jsonplaceholder.typicode.com/todos/$taskId',
      data: {'completed': status == TaskStatus.completed},
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to update task: HTTP ${response.statusCode}');
    }

    final Map<String, dynamic> json = response.data as Map<String, dynamic>;
    return _mapTodoToTask(json).copyWith(status: status);
  }

  Future<ServiceTask> createTask(ServiceTask task) async {
    final response = await _dio.post(
      'https://jsonplaceholder.typicode.com/todos',
      data: {
        'title': task.title,
        'body': task.description,
        'userId': 1,
        'completed': task.status == TaskStatus.completed,
      },
    );

    if (response.statusCode != 201) {
      throw Exception('Failed to create task: HTTP ${response.statusCode}');
    }

    final Map<String, dynamic> json = response.data as Map<String, dynamic>;
    final newId = 'new-${json['id'] ?? DateTime.now().millisecondsSinceEpoch}';
    Logger.logInfo('Created task with server-assigned id: $newId');
    return task.copyWith(id: newId);
  }

  ServiceTask _mapTodoToTask(Map<String, dynamic> json) {
    final int id = json['id'] as int? ?? 0;
    final bool completed = json['completed'] as bool? ?? false;

    final TaskStatus status;
    if (completed) {
      status = TaskStatus.completed;
    } else if (id % 3 == 0) {
      status = TaskStatus.inProgress;
    } else {
      status = TaskStatus.pending;
    }

    final TaskPriority priority;
    if (id % 5 == 0) {
      priority = TaskPriority.high;
    } else if (id % 2 == 0) {
      priority = TaskPriority.medium;
    } else {
      priority = TaskPriority.low;
    }

    final assignedDate = DateTime.now().subtract(Duration(days: id % 14));
    final dueDate = assignedDate.add(Duration(days: 3 + (id % 7)));

    return ServiceTask(
      id: id.toString(),
      title: json['title'] as String? ?? 'Untitled Task',
      description: _enrichDescription(id, json['title'] as String? ?? ''),
      status: status,
      priority: priority,
      assignedDate: assignedDate,
      dueDate: dueDate,
      assignedTo: 'Field Agent ${json['userId'] ?? 1}',
    );
  }

  String _enrichDescription(int id, String title) {
    const prefixes = [
      'Inspect and verify: ',
      'On-site service required for: ',
      'Client requested check-up: ',
      'Scheduled maintenance — ',
      'Emergency callout: ',
    ];
    return '${prefixes[id % prefixes.length]}$title. '
        'Please document findings and update status upon completion.';
  }
}
