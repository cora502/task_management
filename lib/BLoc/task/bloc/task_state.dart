import '../../../models/task_model.dart';

abstract class TaskState {}

class TaskInitial extends TaskState {}

class TaskLoading extends TaskState {}

class TaskLoaded extends TaskState {
  final List<TaskModel> tasks;

  TaskLoaded(this.tasks);

  int get completedCount => tasks.where((t) => t.isCompleted).length;

  double get completionRate =>
      tasks.isEmpty ? 0.0 : completedCount / tasks.length;
}

class TaskError extends TaskState {
  final String message;
  TaskError(this.message);
}