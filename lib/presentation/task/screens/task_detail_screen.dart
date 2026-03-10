import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/application/bloc/task/task_bloc.dart';
import 'package:flutter_application_1/application/bloc/task/task_event.dart';
import 'package:flutter_application_1/application/bloc/task/task_state.dart';
import 'package:flutter_application_1/domain/task/entities/task_enums.dart';
import 'package:flutter_application_1/presentation/task/theme/task_colors.dart';
import 'package:flutter_application_1/presentation/task/widgets/task_widgets.dart';
import 'package:intl/intl.dart';

class TaskDetailScreen extends StatelessWidget {
  static const routeName = '/task-detail';

  const TaskDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TaskBloc, TaskState>(
      listenWhen: (p, c) =>
          (c.errorMessage != null && p.errorMessage != c.errorMessage) ||
          (c.isUpdating == false && p.isUpdating == true),
      listener: (context, state) {
        if (state.errorMessage != null && !state.isUpdating) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!),
              backgroundColor: TaskColors.error,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
          );
          context.read<TaskBloc>().add(const TaskEvent.clearError());
        } else if (!state.isUpdating && state.errorMessage == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Row(
                children: [
                  Icon(Icons.check_circle_rounded, color: Colors.white, size: 18),
                  SizedBox(width: 8),
                  Text('Task status updated successfully'),
                ],
              ),
              backgroundColor: TaskColors.success,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              duration: const Duration(seconds: 2),
            ),
          );
        }
      },
      builder: (context, state) {
        final task = state.selectedTask;

        if (task == null) {
          return Scaffold(
            backgroundColor: TaskColors.background,
            appBar: _buildAppBar(context, 'Task Details'),
            body: const Center(
              child: Text(
                'No task selected.',
                style: TextStyle(color: TaskColors.textSecondary),
              ),
            ),
          );
        }

        return Scaffold(
          backgroundColor: TaskColors.background,
          appBar: _buildAppBar(context, 'Task Details'),
          body: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 120),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16),
                _buildHeaderCard(task.title, task.status, task.priority),
                const SizedBox(height: 16),
                _buildInfoGrid(task.assignedDate, task.dueDate, task.assignedTo),
                const SizedBox(height: 16),
                _buildDescriptionCard(task.description),
                const SizedBox(height: 16),
                _buildActivityTimeline(task.status),
                if (state.errorMessage != null) ...[
                  const SizedBox(height: 12),
                  ErrorBanner(
                    message: state.errorMessage!,
                    onRetry: () => context
                        .read<TaskBloc>()
                        .add(const TaskEvent.clearError()),
                  ),
                ],
              ],
            ),
          ),
          bottomNavigationBar: _buildActionBar(context, state, task.id, task.status),
        );
      },
    );
  }

  AppBar _buildAppBar(BuildContext context, String title) {
    return AppBar(
      backgroundColor: TaskColors.background,
      elevation: 0,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_rounded,
            color: TaskColors.textPrimary, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: TaskColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
      centerTitle: false,
    );
  }

  Widget _buildHeaderCard(String title, TaskStatus status, TaskPriority priority) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: TaskColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: TaskColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 4,
                height: 52,
                decoration: BoxDecoration(
                  color: TaskColors.priorityColor(priority),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: TaskColors.textPrimary,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              StatusBadge(status: status),
              const SizedBox(width: 10),
              PriorityBadge(priority: priority),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoGrid(DateTime assigned, DateTime? due, String? agent) {
    final assignedStr = DateFormat('EEE, MMM d y').format(assigned);
    final dueStr = due != null ? DateFormat('EEE, MMM d y').format(due) : 'N/A';

    return Row(
      children: [
        Expanded(
          child: _infoTile(
            icon: Icons.calendar_today_outlined,
            label: 'Assigned',
            value: assignedStr,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _infoTile(
            icon: Icons.event_outlined,
            label: 'Due Date',
            value: dueStr,
          ),
        ),
      ],
    );
  }

  Widget _infoTile({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: TaskColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: TaskColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: TaskColors.textMuted, size: 14),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  color: TaskColors.textMuted,
                  fontSize: 11,
                  letterSpacing: 0.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            value,
            style: const TextStyle(
              color: TaskColors.textPrimary,
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDescriptionCard(String description) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: TaskColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: TaskColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.description_outlined,
                  color: TaskColors.textSecondary, size: 16),
              SizedBox(width: 8),
              Text(
                'Description',
                style: TextStyle(
                  color: TaskColors.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            description,
            style: const TextStyle(
              color: TaskColors.textPrimary,
              fontSize: 14,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityTimeline(TaskStatus currentStatus) {
    final steps = TaskStatus.values;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: TaskColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: TaskColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.timeline_outlined,
                  color: TaskColors.textSecondary, size: 16),
              SizedBox(width: 8),
              Text(
                'Progress',
                style: TextStyle(
                  color: TaskColors.textSecondary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            children: steps.asMap().entries.map((entry) {
              final idx = entry.key;
              final step = entry.value;
              final currentIdx = steps.indexOf(currentStatus);
              final isDone = idx <= currentIdx;
              final isActive = idx == currentIdx;

              return Expanded(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              color: isDone
                                  ? TaskColors.statusColor(step)
                                  : TaskColors.surfaceElevated,
                              shape: BoxShape.circle,
                              border: isActive
                                  ? Border.all(
                                      color: TaskColors.statusColor(step),
                                      width: 2.5,
                                    )
                                  : null,
                            ),
                            child: Icon(
                              isDone ? Icons.check_rounded : Icons.radio_button_unchecked,
                              color: isDone ? Colors.white : TaskColors.textMuted,
                              size: 16,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            step.label,
                            style: TextStyle(
                              color: isDone
                                  ? TaskColors.statusColor(step)
                                  : TaskColors.textMuted,
                              fontSize: 10,
                              fontWeight: isActive ? FontWeight.w700 : FontWeight.w400,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    if (idx < steps.length - 1)
                      Expanded(
                        child: Container(
                          height: 2,
                          margin: const EdgeInsets.only(bottom: 18),
                          color: idx < currentIdx
                              ? TaskColors.completed
                              : TaskColors.divider,
                        ),
                      ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildActionBar(
    BuildContext context,
    TaskState state,
    String taskId,
    TaskStatus currentStatus,
  ) {
    final nextStatus = _nextStatus(currentStatus);

    return Container(
      padding: EdgeInsets.fromLTRB(
          16, 12, 16, MediaQuery.of(context).padding.bottom + 12),
      decoration: BoxDecoration(
        color: TaskColors.surface,
        border: Border(top: BorderSide(color: TaskColors.divider)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (nextStatus != null)
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: state.isUpdating
                    ? null
                    : () {
                        context.read<TaskBloc>().add(
                              TaskEvent.updateTaskStatus(
                                taskId: taskId,
                                newStatus: nextStatus,
                              ),
                            );
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: TaskColors.primary,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: TaskColors.primary.withOpacity(0.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  elevation: 0,
                ),
                child: state.isUpdating
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(_transitionIcon(nextStatus), size: 18),
                          const SizedBox(width: 8),
                          Text(
                            'Mark as ${nextStatus.label}',
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          if (currentStatus == TaskStatus.completed) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 14),
              decoration: BoxDecoration(
                color: TaskColors.completedBg,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: TaskColors.completed.withOpacity(0.4)),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.verified_rounded,
                      color: TaskColors.completed, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Task Completed',
                    style: TextStyle(
                      color: TaskColors.completed,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  TaskStatus? _nextStatus(TaskStatus current) {
    switch (current) {
      case TaskStatus.pending:
        return TaskStatus.inProgress;
      case TaskStatus.inProgress:
        return TaskStatus.completed;
      case TaskStatus.completed:
        return null;
    }
  }

  IconData _transitionIcon(TaskStatus next) {
    switch (next) {
      case TaskStatus.inProgress:
        return Icons.play_arrow_rounded;
      case TaskStatus.completed:
        return Icons.check_rounded;
      case TaskStatus.pending:
        return Icons.hourglass_empty_rounded;
    }
  }
}
