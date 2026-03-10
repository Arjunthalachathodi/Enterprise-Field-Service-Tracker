import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/application/bloc/task/task_bloc.dart';
import 'package:flutter_application_1/application/bloc/task/task_event.dart';
import 'package:flutter_application_1/application/bloc/task/task_state.dart';
import 'package:flutter_application_1/domain/core/failures/failures.dart';
import 'package:flutter_application_1/domain/task/entities/service_task.dart';
import 'package:flutter_application_1/domain/task/entities/task_enums.dart';
import 'package:flutter_application_1/domain/task/repositories/i_task_repository.dart';

class _FakeTaskRepository implements ITaskRepository {
  final List<ServiceTask> tasksToReturn;
  final MainFailure? failureToReturn;
  final bool updateShouldFail;

  _FakeTaskRepository({
    this.tasksToReturn = const [],
    this.failureToReturn,
    this.updateShouldFail = false,
  });

  @override
  Future<Either<MainFailure, List<ServiceTask>>> getTasks() async =>
      failureToReturn != null
          ? Left(failureToReturn!)
          : Right(List<ServiceTask>.from(tasksToReturn));

  @override
  Future<Either<MainFailure, ServiceTask>> getTaskById(String id) async =>
      Right(tasksToReturn.firstWhere((t) => t.id == id));

  @override
  Future<Either<MainFailure, ServiceTask>> updateTaskStatus({
    required String taskId,
    required TaskStatus status,
  }) async {
    if (updateShouldFail) {
      return const Left(MainFailure.customError(errorMsg: 'Update failed'));
    }
    return Right(
      tasksToReturn
          .firstWhere((t) => t.id == taskId)
          .copyWith(status: status),
    );
  }

  @override
  Future<Either<MainFailure, ServiceTask>> createTask(ServiceTask task) async =>
      Right(task.copyWith(id: 'created-001'));
}

ServiceTask _makeTask(String id, {TaskStatus status = TaskStatus.pending}) =>
    ServiceTask(
      id: id,
      title: 'Task $id',
      description: 'Description for task $id',
      status: status,
      priority: TaskPriority.medium,
      assignedDate: DateTime(2025, 1, 15),
      assignedTo: 'Agent 1',
    );

Future<TaskState> fireAndWait(
  TaskBloc bloc,
  TaskEvent event,
  bool Function(TaskState) condition,
) {
  final completer = Completer<TaskState>();

  late StreamSubscription<TaskState> sub;
  sub = bloc.stream.listen((state) {
    if (!completer.isCompleted && condition(state)) {
      completer.complete(state);
      sub.cancel();
    }
  });

  if (condition(bloc.state)) {
    sub.cancel();
    return Future.value(bloc.state);
  }

  bloc.add(event);

  return completer.future.timeout(
    const Duration(seconds: 10),
    onTimeout: () {
      sub.cancel();
      throw StateError(
        'Timed out waiting for desired state. Current: ${bloc.state}',
      );
    },
  );
}

void main() {
  group('TaskBloc', () {
    group('LoadTasks', () {
      test('populates task list on success', () async {
        final tasks = [_makeTask('1'), _makeTask('2')];
        final bloc = TaskBloc(_FakeTaskRepository(tasksToReturn: tasks));

        final loaded = await fireAndWait(
          bloc,
          const TaskEvent.loadTasks(),
          (s) => !s.isLoading && s.tasks.length == 2,
        );

        expect(loaded.tasks, hasLength(2));
        expect(loaded.errorMessage, isNull);

        await bloc.close();
      });

      test('emits error state on repository failure', () async {
        const failure = MainFailure.customError(errorMsg: 'Network error');
        final bloc = TaskBloc(_FakeTaskRepository(failureToReturn: failure));

        final errored = await fireAndWait(
          bloc,
          const TaskEvent.loadTasks(),
          (s) => !s.isLoading && s.errorMessage != null,
        );

        expect(errored.errorMessage, 'Network error');
        expect(errored.tasks, isEmpty);

        await bloc.close();
      });
    });

    group('SelectTask', () {
      test('sets selectedTask in state', () async {
        final bloc = TaskBloc(_FakeTaskRepository());
        final task = _makeTask('42');

        final selected = await fireAndWait(
          bloc,
          TaskEvent.selectTask(task),
          (s) => s.selectedTask?.id == '42',
        );

        expect(selected.selectedTask?.id, '42');
        await bloc.close();
      });
    });

    group('FilterByStatus', () {
      test('filters list to matching status', () async {
        final tasks = [
          _makeTask('1', status: TaskStatus.pending),
          _makeTask('2', status: TaskStatus.completed),
          _makeTask('3', status: TaskStatus.completed),
        ];
        final bloc = TaskBloc(_FakeTaskRepository(tasksToReturn: tasks));

        await fireAndWait(
          bloc,
          const TaskEvent.loadTasks(),
          (s) => s.tasks.length == 3,
        );

        final filtered = await fireAndWait(
          bloc,
          TaskEvent.filterByStatus(TaskStatus.completed),
          (s) => s.statusFilter == TaskStatus.completed,
        );

        expect(filtered.filteredTasks, hasLength(2));
        expect(
          filtered.filteredTasks.every((t) => t.status == TaskStatus.completed),
          isTrue,
        );

        await bloc.close();
      });

      test('null filter shows all tasks', () async {
        final tasks = [
          _makeTask('1', status: TaskStatus.pending),
          _makeTask('2', status: TaskStatus.completed),
        ];
        final bloc = TaskBloc(_FakeTaskRepository(tasksToReturn: tasks));

        await fireAndWait(
          bloc,
          const TaskEvent.loadTasks(),
          (s) => s.tasks.length == 2,
        );

        await fireAndWait(
          bloc,
          TaskEvent.filterByStatus(TaskStatus.pending),
          (s) => s.statusFilter == TaskStatus.pending,
        );

        final cleared = await fireAndWait(
          bloc,
          const TaskEvent.filterByStatus(null),
          (s) => s.statusFilter == null && s.filteredTasks.length == 2,
        );

        expect(cleared.filteredTasks, hasLength(2));
        await bloc.close();
      });
    });

    group('UpdateTaskStatus', () {
      test('updates task status on success', () async {
        final tasks = [_makeTask('1', status: TaskStatus.pending)];
        final bloc = TaskBloc(_FakeTaskRepository(tasksToReturn: tasks));

        await fireAndWait(
          bloc,
          const TaskEvent.loadTasks(),
          (s) => s.tasks.isNotEmpty,
        );

        final updated = await fireAndWait(
          bloc,
          const TaskEvent.updateTaskStatus(
            taskId: '1',
            newStatus: TaskStatus.inProgress,
          ),
          (s) =>
              !s.isUpdating &&
              s.tasks.isNotEmpty &&
              s.tasks.first.status == TaskStatus.inProgress,
        );

        expect(updated.errorMessage, isNull);
        expect(updated.tasks.first.status, TaskStatus.inProgress);
        await bloc.close();
      });

      test('emits error on update failure', () async {
        final tasks = [_makeTask('1')];
        final bloc = TaskBloc(
          _FakeTaskRepository(tasksToReturn: tasks, updateShouldFail: true),
        );

        await fireAndWait(
          bloc,
          const TaskEvent.loadTasks(),
          (s) => s.tasks.isNotEmpty,
        );

        final errored = await fireAndWait(
          bloc,
          const TaskEvent.updateTaskStatus(
            taskId: '1',
            newStatus: TaskStatus.completed,
          ),
          (s) => !s.isUpdating && s.errorMessage != null,
        );

        expect(errored.errorMessage, 'Update failed');
        await bloc.close();
      });
    });

    group('CreateTask', () {
      test('prepends task and sets taskCreatedSuccessfully=true', () async {
        final tasks = [_makeTask('1')];
        final bloc = TaskBloc(_FakeTaskRepository(tasksToReturn: tasks));

        await fireAndWait(
          bloc,
          const TaskEvent.loadTasks(),
          (s) => s.tasks.length == 1,
        );

        final created = await fireAndWait(
          bloc,
          TaskEvent.createTask(_makeTask('new')),
          (s) => !s.isCreating && s.taskCreatedSuccessfully,
        );

        expect(created.tasks, hasLength(2));
        expect(created.tasks.first.id, 'created-001');
        await bloc.close();
      });
    });

    group('ClearError', () {
      test('removes errorMessage from state', () async {
        const failure = MainFailure.customError(errorMsg: 'Oops');
        final bloc = TaskBloc(_FakeTaskRepository(failureToReturn: failure));

        await fireAndWait(
          bloc,
          const TaskEvent.loadTasks(),
          (s) => s.errorMessage == 'Oops',
        );

        final cleared = await fireAndWait(
          bloc,
          const TaskEvent.clearError(),
          (s) => s.errorMessage == null,
        );

        expect(cleared.errorMessage, isNull);
        await bloc.close();
      });
    });
  });
}
