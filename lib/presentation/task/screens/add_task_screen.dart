import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_1/application/bloc/task/task_bloc.dart';
import 'package:flutter_application_1/application/bloc/task/task_event.dart';
import 'package:flutter_application_1/application/bloc/task/task_state.dart';
import 'package:flutter_application_1/domain/task/entities/service_task.dart';
import 'package:flutter_application_1/domain/task/entities/task_enums.dart';
import 'package:flutter_application_1/presentation/task/theme/task_colors.dart';

class AddTaskScreen extends StatefulWidget {
  static const routeName = '/add-task';

  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descController = TextEditingController();

  TaskPriority _selectedPriority = TaskPriority.medium;
  DateTime? _selectedDueDate;

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedDueDate == null) {
      _showDateError();
      return;
    }

    final task = ServiceTask(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      description: _descController.text.trim(),
      status: TaskStatus.pending,
      priority: _selectedPriority,
      assignedDate: DateTime.now(),
      dueDate: _selectedDueDate,
      assignedTo: 'Field Agent 1',
    );

    context.read<TaskBloc>().add(TaskEvent.createTask(task));
  }

  void _showDateError() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Please select a due date.'),
        backgroundColor: TaskColors.error,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  Future<void> _pickDueDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDueDate ?? now.add(const Duration(days: 1)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 365)),
      builder: (context, child) {
        return Theme(
          data: ThemeData.dark().copyWith(
            colorScheme: const ColorScheme.dark(
              primary: TaskColors.primary,
              onPrimary: Colors.white,
              surface: TaskColors.surface,
              onSurface: TaskColors.textPrimary,
            ),
            dialogBackgroundColor: TaskColors.background,
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() => _selectedDueDate = picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<TaskBloc, TaskState>(
      listenWhen: (p, c) =>
          c.taskCreatedSuccessfully != p.taskCreatedSuccessfully ||
          (c.errorMessage != null && p.errorMessage != c.errorMessage),
      listener: (context, state) {
        if (state.taskCreatedSuccessfully) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Row(children: [
                Icon(Icons.check_circle_rounded, color: Colors.white, size: 18),
                SizedBox(width: 8),
                Text('Task created successfully!'),
              ]),
              backgroundColor: TaskColors.success,
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              duration: const Duration(seconds: 2),
            ),
          );
          Navigator.pop(context);
        } else if (state.errorMessage != null && !state.isCreating) {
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
        }
      },
      child: Scaffold(
        backgroundColor: TaskColors.background,
        appBar: AppBar(
          backgroundColor: TaskColors.background,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.close_rounded,
                color: TaskColors.textPrimary, size: 22),
            onPressed: () => Navigator.pop(context),
          ),
          title: const Text(
            'New Service Task',
            style: TextStyle(
              color: TaskColors.textPrimary,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          centerTitle: false,
        ),
        body: BlocBuilder<TaskBloc, TaskState>(
          buildWhen: (p, c) => p.isCreating != c.isCreating,
          builder: (context, state) {
            return Form(
              key: _formKey,
              child: SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  16,
                  8,
                  16,
                  MediaQuery.of(context).viewInsets.bottom + 16,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildSectionLabel('Task Information'),
                    _buildTextField(
                      controller: _titleController,
                      label: 'Task Title',
                      hint: 'e.g. Inspect HVAC Unit at Site B',
                      prefixIcon: Icons.title_rounded,
                      textInputAction: TextInputAction.next,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Task title is required';
                        }
                        if (v.trim().length < 4) {
                          return 'Title must be at least 4 characters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    _buildTextField(
                      controller: _descController,
                      label: 'Description',
                      hint: 'Describe what needs to be done at the site...',
                      prefixIcon: Icons.description_outlined,
                      maxLines: 4,
                      textInputAction: TextInputAction.newline,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Description is required';
                        }
                        if (v.trim().length < 10) {
                          return 'Description must be at least 10 characters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    _buildSectionLabel('Priority'),
                    _buildPrioritySelector(),
                    const SizedBox(height: 20),
                    _buildSectionLabel('Due Date'),
                    _buildDatePicker(),
                    const SizedBox(height: 32),
                    _buildSubmitButton(state.isCreating),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSectionLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        text.toUpperCase(),
        style: const TextStyle(
          color: TaskColors.textMuted,
          fontSize: 11,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData prefixIcon,
    required String? Function(String?) validator,
    int maxLines = 1,
    TextInputAction textInputAction = TextInputAction.next,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      textInputAction: textInputAction,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      style: const TextStyle(color: TaskColors.textPrimary, fontSize: 14),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle:
            const TextStyle(color: TaskColors.textSecondary, fontSize: 13),
        hintStyle:
            const TextStyle(color: TaskColors.textMuted, fontSize: 13),
        prefixIcon: Icon(prefixIcon, color: TaskColors.textMuted, size: 18),
        filled: true,
        fillColor: TaskColors.surface,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: TaskColors.divider),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: TaskColors.divider),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              const BorderSide(color: TaskColors.primary, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: TaskColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide:
              const BorderSide(color: TaskColors.error, width: 1.5),
        ),
        errorStyle: const TextStyle(color: TaskColors.error, fontSize: 11),
      ),
    );
  }

  Widget _buildPrioritySelector() {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: TaskColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: TaskColors.divider),
      ),
      child: Row(
        children: TaskPriority.values.map((priority) {
          final isSelected = priority == _selectedPriority;
          final color = TaskColors.priorityColor(priority);
          return Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _selectedPriority = priority),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                margin: const EdgeInsets.all(4),
                padding:
                    const EdgeInsets.symmetric(vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? color.withOpacity(0.15) : Colors.transparent,
                  borderRadius: BorderRadius.circular(8),
                  border: isSelected
                      ? Border.all(color: color.withOpacity(0.5))
                      : null,
                ),
                child: Column(
                  children: [
                    Icon(
                      _priorityIcon(priority),
                      color: isSelected ? color : TaskColors.textMuted,
                      size: 20,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      priority.label,
                      style: TextStyle(
                        color: isSelected ? color : TaskColors.textMuted,
                        fontSize: 12,
                        fontWeight: isSelected
                            ? FontWeight.w700
                            : FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildDatePicker() {
    final dateStr = _selectedDueDate != null
        ? '${_selectedDueDate!.day}/${_selectedDueDate!.month}/${_selectedDueDate!.year}'
        : 'Select due date';

    return GestureDetector(
      onTap: _pickDueDate,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: TaskColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: TaskColors.divider),
        ),
        child: Row(
          children: [
            Icon(
              Icons.calendar_month_outlined,
              color: _selectedDueDate != null
                  ? TaskColors.primary
                  : TaskColors.textMuted,
              size: 20,
            ),
            const SizedBox(width: 12),
            Text(
              dateStr,
              style: TextStyle(
                color: _selectedDueDate != null
                    ? TaskColors.textPrimary
                    : TaskColors.textMuted,
                fontSize: 14,
              ),
            ),
            const Spacer(),
            const Icon(Icons.chevron_right_rounded,
                color: TaskColors.textMuted, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSubmitButton(bool isCreating) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: ElevatedButton(
        onPressed: isCreating ? null : _submit,
        style: ElevatedButton.styleFrom(
          backgroundColor: TaskColors.primary,
          foregroundColor: Colors.white,
          disabledBackgroundColor: TaskColors.primary.withOpacity(0.5),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          elevation: 0,
        ),
        child: isCreating
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                    strokeWidth: 2, color: Colors.white),
              )
            : const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.add_circle_outline_rounded, size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Create Task',
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
      ),
    );
  }

  IconData _priorityIcon(TaskPriority p) {
    switch (p) {
      case TaskPriority.high:
        return Icons.keyboard_double_arrow_up_rounded;
      case TaskPriority.medium:
        return Icons.remove_rounded;
      case TaskPriority.low:
        return Icons.keyboard_double_arrow_down_rounded;
    }
  }
}
