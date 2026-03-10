import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter_application_1/application/core/serveice/task_remote_data_source.dart';
import 'package:flutter_application_1/application/core/utils/logger.dart';
import 'package:flutter_application_1/application/core/utils/typedefs.dart';
import 'package:flutter_application_1/domain/core/failures/failures.dart';
import 'package:flutter_application_1/domain/task/entities/service_task.dart';
import 'package:flutter_application_1/domain/task/entities/task_enums.dart';
import 'package:flutter_application_1/domain/task/repositories/i_task_repository.dart';

class TaskRepositoryImpl implements ITaskRepository {
  final TaskRemoteDataSource _remoteDataSource;

  TaskRepositoryImpl(this._remoteDataSource);

  @override
  ResultFuture<List<ServiceTask>> getTasks() async {
    try {
      final tasks = await _remoteDataSource.fetchTasks();
      return Right(tasks);
    } on DioException catch (e) {
      return Left(_handleDioError(e, 'load tasks'));
    } catch (e, stack) {
      Logger.logError('TaskRepository.getTasks unexpected error: $e\n$stack');
      return Left(MainFailure.genericError(
        errorMsg: 'An unexpected error occurred while loading tasks.',
      ));
    }
  }

  @override
  ResultFuture<ServiceTask> getTaskById(String id) async {
    try {
      final tasks = await _remoteDataSource.fetchTasks();
      final task = tasks.firstWhere(
        (t) => t.id == id,
        orElse: () => throw Exception('Task not found: $id'),
      );
      return Right(task);
    } on DioException catch (e) {
      return Left(_handleDioError(e, 'fetch task'));
    } catch (e) {
      return Left(MainFailure.customError(errorMsg: e.toString()));
    }
  }

  @override
  ResultFuture<ServiceTask> updateTaskStatus({
    required String taskId,
    required TaskStatus status,
  }) async {
    try {
      final updated = await _remoteDataSource.updateTaskStatus(
        taskId: taskId,
        status: status,
      );
      return Right(updated);
    } on DioException catch (e) {
      return Left(_handleDioError(e, 'update task status'));
    } catch (e, stack) {
      Logger.logError('TaskRepository.updateTaskStatus error: $e\n$stack');
      return Left(MainFailure.genericError(
        errorMsg: 'Failed to update task status. Please try again.',
      ));
    }
  }

  @override
  ResultFuture<ServiceTask> createTask(ServiceTask task) async {
    try {
      final created = await _remoteDataSource.createTask(task);
      return Right(created);
    } on DioException catch (e) {
      return Left(_handleDioError(e, 'create task'));
    } catch (e, stack) {
      Logger.logError('TaskRepository.createTask error: $e\n$stack');
      return Left(MainFailure.genericError(
        errorMsg: 'Failed to create the task. Please try again.',
      ));
    }
  }

  MainFailure _handleDioError(DioException e, String operation) {
    Logger.logError('DioException during $operation: '
        'type=${e.type}, status=${e.response?.statusCode}, msg=${e.message}');

    if (e.type == DioExceptionType.connectionTimeout ||
        e.type == DioExceptionType.receiveTimeout ||
        e.type == DioExceptionType.sendTimeout) {
      return const MainFailure.customError(
        errorMsg: 'Request timed out. Check your connection and try again.',
      );
    }

    if (e.type == DioExceptionType.connectionError) {
      return const MainFailure.customError(
        errorMsg: 'No internet connection. Please go online and retry.',
      );
    }

    final statusCode = e.response?.statusCode;
    if (statusCode != null) {
      if (statusCode == 404) {
        return MainFailure.customError(
          errorMsg: 'Resource not found (404) during $operation.',
        );
      }
      if (statusCode >= 500) {
        return MainFailure.customError(
          errorMsg: 'Server error ($statusCode). Please try again later.',
        );
      }
    }

    return MainFailure.genericError(
      errorMsg: 'Something went wrong during $operation.',
    );
  }
}
