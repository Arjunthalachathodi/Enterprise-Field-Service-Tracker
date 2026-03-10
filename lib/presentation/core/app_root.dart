import 'package:flutter/material.dart';
import 'package:flutter_application_1/presentation/task/screens/task_list_screen.dart';

/// App entry widget.
/// Routes immediately to the [TaskListScreen]. The TaskBloc is injected by
/// [MyApp] above this widget in the tree, so it is accessible to all screens.
class AppRoot extends StatelessWidget {
  const AppRoot({super.key});

  static const routeName = 'app-root';

  @override
  Widget build(BuildContext context) {
    return const TaskListScreen();
  }
}
