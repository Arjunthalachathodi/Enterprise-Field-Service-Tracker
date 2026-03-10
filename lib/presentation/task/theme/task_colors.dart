import 'package:flutter/material.dart';
import 'package:flutter_application_1/domain/task/entities/task_enums.dart';

/// Centralised colour palette for task-specific UI components.
/// Using a dedicated class keeps colour decisions auditable and prevents
/// ad-hoc Color(...) literals from scattering across widget files.
class TaskColors {
  // Brand palette
  static const Color primary = Color(0xFF1A56DB);
  static const Color primaryLight = Color(0xFF3B82F6);
  static const Color primaryDark = Color(0xFF1E3A8A);
  static const Color accent = Color(0xFF06B6D4);

  // Surface & background
  static const Color background = Color(0xFF0F172A);
  static const Color surface = Color(0xFF1E293B);
  static const Color surfaceElevated = Color(0xFF273549);
  static const Color divider = Color(0xFF334155);

  // Text
  static const Color textPrimary = Color(0xFFF1F5F9);
  static const Color textSecondary = Color(0xFF94A3B8);
  static const Color textMuted = Color(0xFF64748B);

  // Status colours
  static const Color pending = Color(0xFFF59E0B);
  static const Color pendingBg = Color(0xFF1C1708);
  static const Color inProgress = Color(0xFF3B82F6);
  static const Color inProgressBg = Color(0xFF0B1628);
  static const Color completed = Color(0xFF10B981);
  static const Color completedBg = Color(0xFF062016);

  // Priority colours
  static const Color priorityLow = Color(0xFF34D399);
  static const Color priorityMedium = Color(0xFFF59E0B);
  static const Color priorityHigh = Color(0xFFEF4444);

  // Utility
  static const Color error = Color(0xFFEF4444);
  static const Color errorBg = Color(0xFF1F0A0A);
  static const Color success = Color(0xFF10B981);

  // ── Semantic helpers ───────────────────────────────────────────────────

  static Color statusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        return pending;
      case TaskStatus.inProgress:
        return inProgress;
      case TaskStatus.completed:
        return completed;
    }
  }

  static Color statusBgColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.pending:
        return pendingBg;
      case TaskStatus.inProgress:
        return inProgressBg;
      case TaskStatus.completed:
        return completedBg;
    }
  }

  static Color priorityColor(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.low:
        return priorityLow;
      case TaskPriority.medium:
        return priorityMedium;
      case TaskPriority.high:
        return priorityHigh;
    }
  }
}
