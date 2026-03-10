import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/application/bloc/task/task_bloc.dart';
import 'package:flutter_application_1/application/core/app_details.dart';
import 'package:flutter_application_1/application/core/route/app_route.dart';
import 'package:flutter_application_1/application/core/serveice/task_remote_data_source.dart';
import 'package:flutter_application_1/application/core/serveice/task_repository_impl.dart';
import 'package:flutter_application_1/application/core/theme/app_theme.dart';
import 'package:flutter_application_1/application/core/theme/theme/theme_cubit.dart';
import 'package:flutter_application_1/application/core/utils/enums.dart';
import 'package:flutter_application_1/domain/core/di/injection.dart';
import 'package:flutter_application_1/presentation/core/app_root.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dropdown_alert/dropdown_alert.dart';
import 'package:injectable/injectable.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await configureDependency(env: Environment.test);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dio = sl<Dio>();
    final dataSource = TaskRemoteDataSource(dio);
    final repository = TaskRepositoryImpl(dataSource);

    AppDetails.screenSize = MediaQuery.sizeOf(context);

    return MultiBlocProvider(
      providers: [
        BlocProvider<ThemeCubit>(
          create: (_) => ThemeCubit(),
        ),
        BlocProvider<TaskBloc>(
          create: (_) => TaskBloc(repository),
          lazy: false,
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, state) {
          return MaterialApp(
            navigatorKey: AppDetails.globalNavigatorKey,
            debugShowCheckedModeBanner: false,
            title: 'Field Service Tracker',
            onGenerateRoute: AppRoute.onGenerateRoute,
            initialRoute: AppRoot.routeName,
            theme: AppTheme.getTheme(AppThemeMode.light),
            darkTheme: AppTheme.getTheme(AppThemeMode.dark),
            themeMode: ThemeMode.dark,
            builder: (context, child) => Stack(
              children: [
                child!,
                const DropdownAlert(),
              ],
            ),
          );
        },
      ),
    );
  }
}
