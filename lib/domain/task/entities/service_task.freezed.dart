// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'service_task.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ServiceTask {
  String get id => throw _privateConstructorUsedError;
  String get title => throw _privateConstructorUsedError;
  String get description => throw _privateConstructorUsedError;
  TaskStatus get status => throw _privateConstructorUsedError;
  TaskPriority get priority => throw _privateConstructorUsedError;
  DateTime get assignedDate => throw _privateConstructorUsedError;
  DateTime? get dueDate => throw _privateConstructorUsedError;
  String? get assignedTo => throw _privateConstructorUsedError;

  @JsonKey(ignore: true)
  $ServiceTaskCopyWith<ServiceTask> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ServiceTaskCopyWith<$Res> {
  factory $ServiceTaskCopyWith(
          ServiceTask value, $Res Function(ServiceTask) then) =
      _$ServiceTaskCopyWithImpl<$Res, ServiceTask>;
  @useResult
  $Res call({
    String id,
    String title,
    String description,
    TaskStatus status,
    TaskPriority priority,
    DateTime assignedDate,
    DateTime? dueDate,
    String? assignedTo,
  });
}

/// @nodoc
class _$ServiceTaskCopyWithImpl<$Res, $Val extends ServiceTask>
    implements $ServiceTaskCopyWith<$Res> {
  _$ServiceTaskCopyWithImpl(this._value, this._then);

  final $Val _value;
  final $Res Function($Val) _then;

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? status = null,
    Object? priority = null,
    Object? assignedDate = null,
    Object? dueDate = freezed,
    Object? assignedTo = freezed,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id as String,
      title: null == title
          ? _value.title
          : title as String,
      description: null == description
          ? _value.description
          : description as String,
      status: null == status
          ? _value.status
          : status as TaskStatus,
      priority: null == priority
          ? _value.priority
          : priority as TaskPriority,
      assignedDate: null == assignedDate
          ? _value.assignedDate
          : assignedDate as DateTime,
      dueDate: freezed == dueDate
          ? _value.dueDate
          : dueDate as DateTime?,
      assignedTo: freezed == assignedTo
          ? _value.assignedTo
          : assignedTo as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$ServiceTaskImplCopyWith<$Res>
    implements $ServiceTaskCopyWith<$Res> {
  factory _$$ServiceTaskImplCopyWith(
          _$ServiceTaskImpl value, $Res Function(_$ServiceTaskImpl) then) =
      __$$ServiceTaskImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String title,
    String description,
    TaskStatus status,
    TaskPriority priority,
    DateTime assignedDate,
    DateTime? dueDate,
    String? assignedTo,
  });
}

/// @nodoc
class __$$ServiceTaskImplCopyWithImpl<$Res>
    extends _$ServiceTaskCopyWithImpl<$Res, _$ServiceTaskImpl>
    implements _$$ServiceTaskImplCopyWith<$Res> {
  __$$ServiceTaskImplCopyWithImpl(
      _$ServiceTaskImpl _value, $Res Function(_$ServiceTaskImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? title = null,
    Object? description = null,
    Object? status = null,
    Object? priority = null,
    Object? assignedDate = null,
    Object? dueDate = freezed,
    Object? assignedTo = freezed,
  }) {
    return _then(_$ServiceTaskImpl(
      id: null == id ? _value.id : id as String,
      title: null == title ? _value.title : title as String,
      description: null == description ? _value.description : description as String,
      status: null == status ? _value.status : status as TaskStatus,
      priority: null == priority ? _value.priority : priority as TaskPriority,
      assignedDate: null == assignedDate ? _value.assignedDate : assignedDate as DateTime,
      dueDate: freezed == dueDate ? _value.dueDate : dueDate as DateTime?,
      assignedTo: freezed == assignedTo ? _value.assignedTo : assignedTo as String?,
    ));
  }
}

/// @nodoc

class _$ServiceTaskImpl implements _ServiceTask {
  const _$ServiceTaskImpl({
    required this.id,
    required this.title,
    required this.description,
    required this.status,
    required this.priority,
    required this.assignedDate,
    this.dueDate,
    this.assignedTo,
  });

  @override
  final String id;
  @override
  final String title;
  @override
  final String description;
  @override
  final TaskStatus status;
  @override
  final TaskPriority priority;
  @override
  final DateTime assignedDate;
  @override
  final DateTime? dueDate;
  @override
  final String? assignedTo;

  @override
  String toString() {
    return 'ServiceTask(id: $id, title: $title, description: $description, status: $status, priority: $priority, assignedDate: $assignedDate, dueDate: $dueDate, assignedTo: $assignedTo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ServiceTaskImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.title, title) || other.title == title) &&
            (identical(other.description, description) ||
                other.description == description) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.priority, priority) || other.priority == priority) &&
            (identical(other.assignedDate, assignedDate) ||
                other.assignedDate == assignedDate) &&
            (identical(other.dueDate, dueDate) || other.dueDate == dueDate) &&
            (identical(other.assignedTo, assignedTo) ||
                other.assignedTo == assignedTo));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, title, description, status,
      priority, assignedDate, dueDate, assignedTo);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ServiceTaskImplCopyWith<_$ServiceTaskImpl> get copyWith =>
      __$$ServiceTaskImplCopyWithImpl<_$ServiceTaskImpl>(this, _$identity);
}

abstract class _ServiceTask implements ServiceTask {
  const factory _ServiceTask({
    required final String id,
    required final String title,
    required final String description,
    required final TaskStatus status,
    required final TaskPriority priority,
    required final DateTime assignedDate,
    final DateTime? dueDate,
    final String? assignedTo,
  }) = _$ServiceTaskImpl;

  @override
  String get id;
  @override
  String get title;
  @override
  String get description;
  @override
  TaskStatus get status;
  @override
  TaskPriority get priority;
  @override
  DateTime get assignedDate;
  @override
  DateTime? get dueDate;
  @override
  String? get assignedTo;
  @override
  @JsonKey(ignore: true)
  _$$ServiceTaskImplCopyWith<_$ServiceTaskImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
