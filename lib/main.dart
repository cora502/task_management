import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'constraints/app_theme.dart';
import 'BLoc/task/bloc/task_bloc.dart';
import 'BLoc/task/bloc/task_event.dart';
import 'BLoc/task/bloc/theme_cubit.dart';
import 'repositories/task_repository.dart';
import 'services/dio_service.dart';
import 'ui/screens/main_nav_screens.dart';

void main() {
  runApp(const TaskFlowApp());
}

class TaskFlowApp extends StatelessWidget {
  const TaskFlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    final dioService = DioService();
    final taskRepository = TaskRepository(dioService);

    return MultiBlocProvider(
      providers: [
        BlocProvider<TaskBloc>(
          create: (_) => TaskBloc(taskRepository)..add(FetchTasksEvent()),
        ),
        BlocProvider<ThemeCubit>(
          create: (_) => ThemeCubit(),
        ),
      ],
      child: BlocBuilder<ThemeCubit, ThemeMode>(
        builder: (context, themeMode) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            title: 'TaskFlow',
            theme: AppTheme.lightTheme,
            darkTheme: AppTheme.darkTheme,
            themeMode: themeMode,
            home: const MainNavScreen(),
          );
        },
      ),
    );
  }
}