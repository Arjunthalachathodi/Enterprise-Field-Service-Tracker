import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/application/bloc/task/task_bloc.dart';
import 'package:flutter_application_1/application/bloc/task/task_event.dart';
import 'package:flutter_application_1/application/bloc/task/task_state.dart';
import 'package:flutter_application_1/domain/task/entities/service_task.dart';
import 'package:flutter_application_1/domain/task/entities/task_enums.dart';
import 'package:flutter_application_1/presentation/task/screens/task_detail_screen.dart';
import 'package:flutter_application_1/presentation/task/screens/add_task_screen.dart';
import 'package:flutter_application_1/presentation/task/theme/task_colors.dart';
import 'package:flutter_application_1/presentation/task/widgets/task_widgets.dart';
import 'package:intl/intl.dart';

class TaskListScreen extends StatefulWidget {
  static const routeName = '/tasks';

  const TaskListScreen({super.key});

  @override
  State<TaskListScreen> createState() => _TaskListScreenState();
}

class _TaskListScreenState extends State<TaskListScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;

  static const _filters = [null, TaskStatus.pending, TaskStatus.inProgress, TaskStatus.completed];
  static const _filterLabels = ['All', 'Pending', 'In Progress', 'Completed'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _filters.length, vsync: this);
    _tabController.addListener(_onTabChanged);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TaskBloc>().add(const TaskEvent.loadTasks());
    });
  }

  void _onTabChanged() {
    if (_tabController.indexIsChanging) return;
    final filter = _filters[_tabController.index];
    context.read<TaskBloc>().add(TaskEvent.filterByStatus(filter));
  }

  @override
  void dispose() {
    _tabController.removeListener(_onTabChanged);
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TaskColors.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            _buildFilterTabs(),
            Expanded(child: _buildBody()),
          ],
        ),
      ),
      floatingActionButton: _buildFab(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [TaskColors.primary, TaskColors.accent],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.person_outline_rounded,
                    color: Colors.white, size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Field Agent Dashboard',
                      style: TextStyle(
                        color: TaskColors.textSecondary,
                        fontSize: 12,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const Text(
                      'Service Tasks',
                      style: TextStyle(
                        color: TaskColors.textPrimary,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        height: 1.2,
                      ),
                    ),
                  ],
                ),
              ),
              BlocBuilder<TaskBloc, TaskState>(
                buildWhen: (p, c) => p.isLoading != c.isLoading,
                builder: (context, state) {
                  return IconButton(
                    onPressed: state.isLoading
                        ? null
                        : () => context
                            .read<TaskBloc>()
                            .add(const TaskEvent.loadTasks()),
                    icon: AnimatedRotation(
                      turns: state.isLoading ? 1 : 0,
                      duration: const Duration(milliseconds: 800),
                      child: const Icon(Icons.refresh_rounded,
                          color: TaskColors.textSecondary),
                    ),
                    tooltip: 'Refresh tasks',
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 16),
          BlocBuilder<TaskBloc, TaskState>(
            buildWhen: (p, c) => p.tasks.length != c.tasks.length,
            builder: (context, state) {
              return _buildSummaryRow(state.tasks);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(List<ServiceTask> tasks) {
    final pending = tasks.where((t) => t.status == TaskStatus.pending).length;
    final inProgress =
        tasks.where((t) => t.status == TaskStatus.inProgress).length;
    final completed =
        tasks.where((t) => t.status == TaskStatus.completed).length;

    return Row(
      children: [
        _summaryChip(pending.toString(), 'Pending', TaskColors.pending),
        const SizedBox(width: 8),
        _summaryChip(inProgress.toString(), 'Active', TaskColors.inProgress),
        const SizedBox(width: 8),
        _summaryChip(completed.toString(), 'Done', TaskColors.completed),
      ],
    );
  }

  Widget _summaryChip(String count, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '$count ',
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
            TextSpan(
              text: label,
              style: const TextStyle(
                color: TaskColors.textSecondary,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilterTabs() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      decoration: BoxDecoration(
        color: TaskColors.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        indicatorSize: TabBarIndicatorSize.tab,
        indicator: BoxDecoration(
          color: TaskColors.primary,
          borderRadius: BorderRadius.circular(10),
        ),
        dividerColor: Colors.transparent,
        labelColor: Colors.white,
        unselectedLabelColor: TaskColors.textSecondary,
        labelStyle:
            const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
        unselectedLabelStyle:
            const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        padding: const EdgeInsets.all(4),
        tabs: _filterLabels
            .map((label) => Tab(text: label, height: 36))
            .toList(),
      ),
    );
  }

  Widget _buildBody() {
    return BlocConsumer<TaskBloc, TaskState>(
      listenWhen: (p, c) => c.errorMessage != null && p.errorMessage != c.errorMessage,
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!),
              backgroundColor: TaskColors.error,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            ),
          );
        }
      },
      builder: (context, state) {
        if (state.isLoading && state.tasks.isEmpty) {
          return _buildSkeletonList();
        }

        if (state.errorMessage != null && state.tasks.isEmpty) {
          return Center(
            child: ErrorBanner(
              message: state.errorMessage!,
              onRetry: () => context
                  .read<TaskBloc>()
                  .add(const TaskEvent.loadTasks()),
            ),
          );
        }

        if (state.filteredTasks.isEmpty && !state.isLoading) {
          return _buildEmptyState(state.statusFilter);
        }

        return RefreshIndicator(
          color: TaskColors.primary,
          backgroundColor: TaskColors.surface,
          onRefresh: () async {
            context.read<TaskBloc>().add(const TaskEvent.loadTasks());
            await Future.delayed(const Duration(milliseconds: 800));
          },
          child: ListView.builder(
            padding: const EdgeInsets.only(top: 12, bottom: 100),
            itemCount: state.filteredTasks.length,
            itemBuilder: (context, index) {
              final task = state.filteredTasks[index];
              return _TaskCard(task: task);
            },
          ),
        );
      },
    );
  }

  Widget _buildSkeletonList() {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 12),
      itemCount: 6,
      itemBuilder: (_, __) => const TaskCardSkeleton(),
    );
  }

  Widget _buildEmptyState(TaskStatus? filter) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: TaskColors.surface,
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Icon(
              Icons.task_alt_rounded,
              color: TaskColors.textMuted,
              size: 40,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            filter == null ? 'No tasks assigned' : 'No ${filter.label} tasks',
            style: const TextStyle(
              color: TaskColors.textPrimary,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Pull down to refresh or add a new task',
            style: TextStyle(color: TaskColors.textSecondary, fontSize: 13),
          ),
        ],
      ),
    );
  }

  Widget _buildFab() {
    return FloatingActionButton.extended(
      onPressed: () async {
        await Navigator.pushNamed(context, AddTaskScreen.routeName);
      },
      backgroundColor: TaskColors.primary,
      foregroundColor: Colors.white,
      elevation: 4,
      icon: const Icon(Icons.add_rounded),
      label: const Text(
        'New Task',
        style: TextStyle(fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _TaskCard extends StatelessWidget {
  final ServiceTask task;

  const _TaskCard({required this.task});

  @override
  Widget build(BuildContext context) {
    final dateLabel = DateFormat('MMM d, y').format(task.assignedDate);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            context
                .read<TaskBloc>()
                .add(TaskEvent.selectTask(task));
            Navigator.pushNamed(context, TaskDetailScreen.routeName);
          },
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: TaskColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: TaskColors.divider,
                width: 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 3,
                      height: 44,
                      margin: const EdgeInsets.only(right: 12),
                      decoration: BoxDecoration(
                        color: TaskColors.priorityColor(task.priority),
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            task.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: TaskColors.textPrimary,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              height: 1.3,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            task.assignedTo ?? 'Unassigned',
                            style: const TextStyle(
                              color: TaskColors.textMuted,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Icon(
                      Icons.chevron_right_rounded,
                      color: TaskColors.textMuted,
                      size: 20,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    StatusBadge(status: task.status),
                    const SizedBox(width: 8),
                    PriorityBadge(priority: task.priority),
                    const Spacer(),
                    Icon(
                      Icons.calendar_today_outlined,
                      size: 12,
                      color: TaskColors.textMuted,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      dateLabel,
                      style: const TextStyle(
                        color: TaskColors.textMuted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
