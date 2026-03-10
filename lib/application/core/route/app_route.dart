import 'package:flutter/material.dart';
import 'package:flutter_application_1/application/core/utils/logger.dart';
import 'package:flutter_application_1/presentation/core/app_root.dart';
import 'package:flutter_application_1/presentation/task/screens/task_list_screen.dart';
import 'package:flutter_application_1/presentation/task/screens/task_detail_screen.dart';
import 'package:flutter_application_1/presentation/task/screens/add_task_screen.dart';
import 'package:page_transition/page_transition.dart';

class AppRoute {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    Logger.logWarning(
      'Route Name: ${settings.name},  Arguments: ${settings.arguments}',
    );

    switch (settings.name) {
      case TaskListScreen.routeName:
        return pushRoute(settings, const TaskListScreen());
      case TaskDetailScreen.routeName:
        return pushRoute(settings, const TaskDetailScreen());
      case AddTaskScreen.routeName:
        return pushRoute(settings, const AddTaskScreen());
      case AppRoot.routeName:
      default:
        return pushRoute(settings, const AppRoot());
    }
  }

  static Route<dynamic> pushRoute(RouteSettings settings, Widget screen) {
    return PageTransition(
      settings: settings,
      child: screen,
      curve: Curves.easeInOut,
      duration: const Duration(milliseconds: 300),
      type: PageTransitionType.rightToLeft,
    );
  }
}
