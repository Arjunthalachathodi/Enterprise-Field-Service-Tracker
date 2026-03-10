// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'task_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$TaskEvent {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadTasks,
    required TResult Function(TaskStatus? status) filterByStatus,
    required TResult Function(ServiceTask task) selectTask,
    required TResult Function(String taskId, TaskStatus newStatus) updateTaskStatus,
    required TResult Function(ServiceTask task) createTask,
    required TResult Function() clearError,
  }) =>
      throw _privateConstructorUsedError;

  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadTasks,
    TResult? Function(TaskStatus? status)? filterByStatus,
    TResult? Function(ServiceTask task)? selectTask,
    TResult? Function(String taskId, TaskStatus newStatus)? updateTaskStatus,
    TResult? Function(ServiceTask task)? createTask,
    TResult? Function()? clearError,
  }) =>
      throw _privateConstructorUsedError;

  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadTasks,
    TResult Function(TaskStatus? status)? filterByStatus,
    TResult Function(ServiceTask task)? selectTask,
    TResult Function(String taskId, TaskStatus newStatus)? updateTaskStatus,
    TResult Function(ServiceTask task)? createTask,
    TResult Function()? clearError,
    required TResult Function() orElse,
  }) =>
      throw _privateConstructorUsedError;

  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadTasks value) loadTasks,
    required TResult Function(FilterByStatus value) filterByStatus,
    required TResult Function(SelectTask value) selectTask,
    required TResult Function(UpdateTaskStatus value) updateTaskStatus,
    required TResult Function(CreateTask value) createTask,
    required TResult Function(ClearError value) clearError,
  }) =>
      throw _privateConstructorUsedError;

  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadTasks value)? loadTasks,
    TResult? Function(FilterByStatus value)? filterByStatus,
    TResult? Function(SelectTask value)? selectTask,
    TResult? Function(UpdateTaskStatus value)? updateTaskStatus,
    TResult? Function(CreateTask value)? createTask,
    TResult? Function(ClearError value)? clearError,
  }) =>
      throw _privateConstructorUsedError;

  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadTasks value)? loadTasks,
    TResult Function(FilterByStatus value)? filterByStatus,
    TResult Function(SelectTask value)? selectTask,
    TResult Function(UpdateTaskStatus value)? updateTaskStatus,
    TResult Function(CreateTask value)? createTask,
    TResult Function(ClearError value)? clearError,
    required TResult Function(TaskEvent value) orElse,
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TaskEventCopyWith<$Res> {
  factory $TaskEventCopyWith(TaskEvent value, $Res Function(TaskEvent) then) =
      _$TaskEventCopyWithImpl<$Res, TaskEvent>;
}

/// @nodoc
class _$TaskEventCopyWithImpl<$Res, $Val extends TaskEvent>
    implements $TaskEventCopyWith<$Res> {
  _$TaskEventCopyWithImpl(this._value, this._then);

  final $Val _value;
  final $Res Function($Val) _then;
}

// ---- LoadTasks ----

/// @nodoc
abstract class _$$LoadTasksCopyWith<$Res> {
  factory _$$LoadTasksCopyWith(LoadTasks value, $Res Function(LoadTasks) then) =
      __$$LoadTasksCopyWithImpl<$Res>;
}

/// @nodoc
class __$$LoadTasksCopyWithImpl<$Res>
    extends _$TaskEventCopyWithImpl<$Res, LoadTasks>
    implements _$$LoadTasksCopyWith<$Res> {
  __$$LoadTasksCopyWithImpl(LoadTasks _value, $Res Function(LoadTasks) _then)
      : super(_value, _then);
}

/// @nodoc
class _$LoadTasksImpl implements LoadTasks {
  const _$LoadTasksImpl();

  @override
  String toString() => 'TaskEvent.loadTasks()';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other.runtimeType == runtimeType && other is _$LoadTasksImpl);

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadTasks,
    required TResult Function(TaskStatus? status) filterByStatus,
    required TResult Function(ServiceTask task) selectTask,
    required TResult Function(String taskId, TaskStatus newStatus) updateTaskStatus,
    required TResult Function(ServiceTask task) createTask,
    required TResult Function() clearError,
  }) =>
      loadTasks();

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadTasks,
    TResult? Function(TaskStatus? status)? filterByStatus,
    TResult? Function(ServiceTask task)? selectTask,
    TResult? Function(String taskId, TaskStatus newStatus)? updateTaskStatus,
    TResult? Function(ServiceTask task)? createTask,
    TResult? Function()? clearError,
  }) =>
      loadTasks?.call();

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadTasks,
    TResult Function(TaskStatus? status)? filterByStatus,
    TResult Function(ServiceTask task)? selectTask,
    TResult Function(String taskId, TaskStatus newStatus)? updateTaskStatus,
    TResult Function(ServiceTask task)? createTask,
    TResult Function()? clearError,
    required TResult Function() orElse,
  }) =>
      loadTasks != null ? loadTasks() : orElse();

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadTasks value) loadTasks,
    required TResult Function(FilterByStatus value) filterByStatus,
    required TResult Function(SelectTask value) selectTask,
    required TResult Function(UpdateTaskStatus value) updateTaskStatus,
    required TResult Function(CreateTask value) createTask,
    required TResult Function(ClearError value) clearError,
  }) =>
      loadTasks(this);

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadTasks value)? loadTasks,
    TResult? Function(FilterByStatus value)? filterByStatus,
    TResult? Function(SelectTask value)? selectTask,
    TResult? Function(UpdateTaskStatus value)? updateTaskStatus,
    TResult? Function(CreateTask value)? createTask,
    TResult? Function(ClearError value)? clearError,
  }) =>
      loadTasks?.call(this);

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadTasks value)? loadTasks,
    TResult Function(FilterByStatus value)? filterByStatus,
    TResult Function(SelectTask value)? selectTask,
    TResult Function(UpdateTaskStatus value)? updateTaskStatus,
    TResult Function(CreateTask value)? createTask,
    TResult Function(ClearError value)? clearError,
    required TResult Function(TaskEvent value) orElse,
  }) =>
      loadTasks != null ? loadTasks(this) : orElse(this);
}

abstract class LoadTasks implements TaskEvent {
  const factory LoadTasks() = _$LoadTasksImpl;
}

// ---- FilterByStatus ----

abstract class _$$FilterByStatusCopyWith<$Res> {
  factory _$$FilterByStatusCopyWith(FilterByStatus value, $Res Function(FilterByStatus) then) =
      __$$FilterByStatusCopyWithImpl<$Res>;
  @useResult
  $Res call({TaskStatus? status});
}

class __$$FilterByStatusCopyWithImpl<$Res>
    extends _$TaskEventCopyWithImpl<$Res, FilterByStatus>
    implements _$$FilterByStatusCopyWith<$Res> {
  __$$FilterByStatusCopyWithImpl(FilterByStatus _value, $Res Function(FilterByStatus) _then)
      : super(_value, _then);

  @override
  $Res call({Object? status = freezed}) {
    return _then(FilterByStatus(freezed == status ? _value.status : status as TaskStatus?));
  }
}

class _$FilterByStatusImpl implements FilterByStatus {
  const _$FilterByStatusImpl(this.status);

  @override
  final TaskStatus? status;

  @override
  String toString() => 'TaskEvent.filterByStatus(status: $status)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _$FilterByStatusImpl &&
          (identical(other.status, status) || other.status == status));

  @override
  int get hashCode => Object.hash(runtimeType, status);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadTasks,
    required TResult Function(TaskStatus? status) filterByStatus,
    required TResult Function(ServiceTask task) selectTask,
    required TResult Function(String taskId, TaskStatus newStatus) updateTaskStatus,
    required TResult Function(ServiceTask task) createTask,
    required TResult Function() clearError,
  }) =>
      filterByStatus(status);

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadTasks,
    TResult? Function(TaskStatus? status)? filterByStatus,
    TResult? Function(ServiceTask task)? selectTask,
    TResult? Function(String taskId, TaskStatus newStatus)? updateTaskStatus,
    TResult? Function(ServiceTask task)? createTask,
    TResult? Function()? clearError,
  }) =>
      filterByStatus?.call(status);

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadTasks,
    TResult Function(TaskStatus? status)? filterByStatus,
    TResult Function(ServiceTask task)? selectTask,
    TResult Function(String taskId, TaskStatus newStatus)? updateTaskStatus,
    TResult Function(ServiceTask task)? createTask,
    TResult Function()? clearError,
    required TResult Function() orElse,
  }) =>
      filterByStatus != null ? filterByStatus(status) : orElse();

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadTasks value) loadTasks,
    required TResult Function(FilterByStatus value) filterByStatus,
    required TResult Function(SelectTask value) selectTask,
    required TResult Function(UpdateTaskStatus value) updateTaskStatus,
    required TResult Function(CreateTask value) createTask,
    required TResult Function(ClearError value) clearError,
  }) =>
      filterByStatus(this);

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadTasks value)? loadTasks,
    TResult? Function(FilterByStatus value)? filterByStatus,
    TResult? Function(SelectTask value)? selectTask,
    TResult? Function(UpdateTaskStatus value)? updateTaskStatus,
    TResult? Function(CreateTask value)? createTask,
    TResult? Function(ClearError value)? clearError,
  }) =>
      filterByStatus?.call(this);

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadTasks value)? loadTasks,
    TResult Function(FilterByStatus value)? filterByStatus,
    TResult Function(SelectTask value)? selectTask,
    TResult Function(UpdateTaskStatus value)? updateTaskStatus,
    TResult Function(CreateTask value)? createTask,
    TResult Function(ClearError value)? clearError,
    required TResult Function(TaskEvent value) orElse,
  }) =>
      filterByStatus != null ? filterByStatus(this) : orElse(this);
}

abstract class FilterByStatus implements TaskEvent {
  const factory FilterByStatus(TaskStatus? status) = _$FilterByStatusImpl;
  TaskStatus? get status;
}

// ---- SelectTask ----

class _$SelectTaskImpl implements SelectTask {
  const _$SelectTaskImpl(this.task);
  @override
  final ServiceTask task;

  @override
  String toString() => 'TaskEvent.selectTask(task: $task)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType && other is _$SelectTaskImpl && other.task == task);

  @override
  int get hashCode => Object.hash(runtimeType, task);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadTasks,
    required TResult Function(TaskStatus? status) filterByStatus,
    required TResult Function(ServiceTask task) selectTask,
    required TResult Function(String taskId, TaskStatus newStatus) updateTaskStatus,
    required TResult Function(ServiceTask task) createTask,
    required TResult Function() clearError,
  }) =>
      selectTask(task);

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadTasks,
    TResult? Function(TaskStatus? status)? filterByStatus,
    TResult? Function(ServiceTask task)? selectTask,
    TResult? Function(String taskId, TaskStatus newStatus)? updateTaskStatus,
    TResult? Function(ServiceTask task)? createTask,
    TResult? Function()? clearError,
  }) =>
      selectTask?.call(task);

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadTasks,
    TResult Function(TaskStatus? status)? filterByStatus,
    TResult Function(ServiceTask task)? selectTask,
    TResult Function(String taskId, TaskStatus newStatus)? updateTaskStatus,
    TResult Function(ServiceTask task)? createTask,
    TResult Function()? clearError,
    required TResult Function() orElse,
  }) =>
      selectTask != null ? selectTask(task) : orElse();

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadTasks value) loadTasks,
    required TResult Function(FilterByStatus value) filterByStatus,
    required TResult Function(SelectTask value) selectTask,
    required TResult Function(UpdateTaskStatus value) updateTaskStatus,
    required TResult Function(CreateTask value) createTask,
    required TResult Function(ClearError value) clearError,
  }) =>
      selectTask(this);

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadTasks value)? loadTasks,
    TResult? Function(FilterByStatus value)? filterByStatus,
    TResult? Function(SelectTask value)? selectTask,
    TResult? Function(UpdateTaskStatus value)? updateTaskStatus,
    TResult? Function(CreateTask value)? createTask,
    TResult? Function(ClearError value)? clearError,
  }) =>
      selectTask?.call(this);

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadTasks value)? loadTasks,
    TResult Function(FilterByStatus value)? filterByStatus,
    TResult Function(SelectTask value)? selectTask,
    TResult Function(UpdateTaskStatus value)? updateTaskStatus,
    TResult Function(CreateTask value)? createTask,
    TResult Function(ClearError value)? clearError,
    required TResult Function(TaskEvent value) orElse,
  }) =>
      selectTask != null ? selectTask(this) : orElse(this);
}

abstract class SelectTask implements TaskEvent {
  const factory SelectTask(ServiceTask task) = _$SelectTaskImpl;
  ServiceTask get task;
}

// ---- UpdateTaskStatus ----

class _$UpdateTaskStatusImpl implements UpdateTaskStatus {
  const _$UpdateTaskStatusImpl({required this.taskId, required this.newStatus});
  @override
  final String taskId;
  @override
  final TaskStatus newStatus;

  @override
  String toString() => 'TaskEvent.updateTaskStatus(taskId: $taskId, newStatus: $newStatus)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType &&
          other is _$UpdateTaskStatusImpl &&
          other.taskId == taskId &&
          other.newStatus == newStatus);

  @override
  int get hashCode => Object.hash(runtimeType, taskId, newStatus);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadTasks,
    required TResult Function(TaskStatus? status) filterByStatus,
    required TResult Function(ServiceTask task) selectTask,
    required TResult Function(String taskId, TaskStatus newStatus) updateTaskStatus,
    required TResult Function(ServiceTask task) createTask,
    required TResult Function() clearError,
  }) =>
      updateTaskStatus(taskId, newStatus);

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadTasks,
    TResult? Function(TaskStatus? status)? filterByStatus,
    TResult? Function(ServiceTask task)? selectTask,
    TResult? Function(String taskId, TaskStatus newStatus)? updateTaskStatus,
    TResult? Function(ServiceTask task)? createTask,
    TResult? Function()? clearError,
  }) =>
      updateTaskStatus?.call(taskId, newStatus);

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadTasks,
    TResult Function(TaskStatus? status)? filterByStatus,
    TResult Function(ServiceTask task)? selectTask,
    TResult Function(String taskId, TaskStatus newStatus)? updateTaskStatus,
    TResult Function(ServiceTask task)? createTask,
    TResult Function()? clearError,
    required TResult Function() orElse,
  }) =>
      updateTaskStatus != null ? updateTaskStatus(taskId, newStatus) : orElse();

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadTasks value) loadTasks,
    required TResult Function(FilterByStatus value) filterByStatus,
    required TResult Function(SelectTask value) selectTask,
    required TResult Function(UpdateTaskStatus value) updateTaskStatus,
    required TResult Function(CreateTask value) createTask,
    required TResult Function(ClearError value) clearError,
  }) =>
      updateTaskStatus(this);

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadTasks value)? loadTasks,
    TResult? Function(FilterByStatus value)? filterByStatus,
    TResult? Function(SelectTask value)? selectTask,
    TResult? Function(UpdateTaskStatus value)? updateTaskStatus,
    TResult? Function(CreateTask value)? createTask,
    TResult? Function(ClearError value)? clearError,
  }) =>
      updateTaskStatus?.call(this);

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadTasks value)? loadTasks,
    TResult Function(FilterByStatus value)? filterByStatus,
    TResult Function(SelectTask value)? selectTask,
    TResult Function(UpdateTaskStatus value)? updateTaskStatus,
    TResult Function(CreateTask value)? createTask,
    TResult Function(ClearError value)? clearError,
    required TResult Function(TaskEvent value) orElse,
  }) =>
      updateTaskStatus != null ? updateTaskStatus(this) : orElse(this);
}

abstract class UpdateTaskStatus implements TaskEvent {
  const factory UpdateTaskStatus({required String taskId, required TaskStatus newStatus}) =
      _$UpdateTaskStatusImpl;
  String get taskId;
  TaskStatus get newStatus;
}

// ---- CreateTask ----

class _$CreateTaskImpl implements CreateTask {
  const _$CreateTaskImpl(this.task);
  @override
  final ServiceTask task;

  @override
  String toString() => 'TaskEvent.createTask(task: $task)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other.runtimeType == runtimeType && other is _$CreateTaskImpl && other.task == task);

  @override
  int get hashCode => Object.hash(runtimeType, task);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadTasks,
    required TResult Function(TaskStatus? status) filterByStatus,
    required TResult Function(ServiceTask task) selectTask,
    required TResult Function(String taskId, TaskStatus newStatus) updateTaskStatus,
    required TResult Function(ServiceTask task) createTask,
    required TResult Function() clearError,
  }) =>
      createTask(task);

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadTasks,
    TResult? Function(TaskStatus? status)? filterByStatus,
    TResult? Function(ServiceTask task)? selectTask,
    TResult? Function(String taskId, TaskStatus newStatus)? updateTaskStatus,
    TResult? Function(ServiceTask task)? createTask,
    TResult? Function()? clearError,
  }) =>
      createTask?.call(task);

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadTasks,
    TResult Function(TaskStatus? status)? filterByStatus,
    TResult Function(ServiceTask task)? selectTask,
    TResult Function(String taskId, TaskStatus newStatus)? updateTaskStatus,
    TResult Function(ServiceTask task)? createTask,
    TResult Function()? clearError,
    required TResult Function() orElse,
  }) =>
      createTask != null ? createTask(task) : orElse();

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadTasks value) loadTasks,
    required TResult Function(FilterByStatus value) filterByStatus,
    required TResult Function(SelectTask value) selectTask,
    required TResult Function(UpdateTaskStatus value) updateTaskStatus,
    required TResult Function(CreateTask value) createTask,
    required TResult Function(ClearError value) clearError,
  }) =>
      createTask(this);

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadTasks value)? loadTasks,
    TResult? Function(FilterByStatus value)? filterByStatus,
    TResult? Function(SelectTask value)? selectTask,
    TResult? Function(UpdateTaskStatus value)? updateTaskStatus,
    TResult? Function(CreateTask value)? createTask,
    TResult? Function(ClearError value)? clearError,
  }) =>
      createTask?.call(this);

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadTasks value)? loadTasks,
    TResult Function(FilterByStatus value)? filterByStatus,
    TResult Function(SelectTask value)? selectTask,
    TResult Function(UpdateTaskStatus value)? updateTaskStatus,
    TResult Function(CreateTask value)? createTask,
    TResult Function(ClearError value)? clearError,
    required TResult Function(TaskEvent value) orElse,
  }) =>
      createTask != null ? createTask(this) : orElse(this);
}

abstract class CreateTask implements TaskEvent {
  const factory CreateTask(ServiceTask task) = _$CreateTaskImpl;
  ServiceTask get task;
}

// ---- ClearError ----

class _$ClearErrorImpl implements ClearError {
  const _$ClearErrorImpl();

  @override
  String toString() => 'TaskEvent.clearError()';

  @override
  bool operator ==(Object other) =>
      identical(this, other) || (other.runtimeType == runtimeType && other is _$ClearErrorImpl);

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() loadTasks,
    required TResult Function(TaskStatus? status) filterByStatus,
    required TResult Function(ServiceTask task) selectTask,
    required TResult Function(String taskId, TaskStatus newStatus) updateTaskStatus,
    required TResult Function(ServiceTask task) createTask,
    required TResult Function() clearError,
  }) =>
      clearError();

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? loadTasks,
    TResult? Function(TaskStatus? status)? filterByStatus,
    TResult? Function(ServiceTask task)? selectTask,
    TResult? Function(String taskId, TaskStatus newStatus)? updateTaskStatus,
    TResult? Function(ServiceTask task)? createTask,
    TResult? Function()? clearError,
  }) =>
      clearError?.call();

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? loadTasks,
    TResult Function(TaskStatus? status)? filterByStatus,
    TResult Function(ServiceTask task)? selectTask,
    TResult Function(String taskId, TaskStatus newStatus)? updateTaskStatus,
    TResult Function(ServiceTask task)? createTask,
    TResult Function()? clearError,
    required TResult Function() orElse,
  }) =>
      clearError != null ? clearError() : orElse();

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(LoadTasks value) loadTasks,
    required TResult Function(FilterByStatus value) filterByStatus,
    required TResult Function(SelectTask value) selectTask,
    required TResult Function(UpdateTaskStatus value) updateTaskStatus,
    required TResult Function(CreateTask value) createTask,
    required TResult Function(ClearError value) clearError,
  }) =>
      clearError(this);

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(LoadTasks value)? loadTasks,
    TResult? Function(FilterByStatus value)? filterByStatus,
    TResult? Function(SelectTask value)? selectTask,
    TResult? Function(UpdateTaskStatus value)? updateTaskStatus,
    TResult? Function(CreateTask value)? createTask,
    TResult? Function(ClearError value)? clearError,
  }) =>
      clearError?.call(this);

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(LoadTasks value)? loadTasks,
    TResult Function(FilterByStatus value)? filterByStatus,
    TResult Function(SelectTask value)? selectTask,
    TResult Function(UpdateTaskStatus value)? updateTaskStatus,
    TResult Function(CreateTask value)? createTask,
    TResult Function(ClearError value)? clearError,
    required TResult Function(TaskEvent value) orElse,
  }) =>
      clearError != null ? clearError(this) : orElse(this);
}

abstract class ClearError implements TaskEvent {
  const factory ClearError() = _$ClearErrorImpl;
}
