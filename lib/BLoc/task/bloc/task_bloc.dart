import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../models/task_model.dart';
import '../../../repositories/task_repository.dart';
import 'task_event.dart';
import 'task_state.dart';

class TaskBloc extends Bloc<TaskEvent, TaskState> {
  final TaskRepository repository;

  TaskBloc(this.repository) : super(TaskInitial()) {
    on<FetchTasksEvent>(_onFetchTasks);
    on<ToggleTaskEvent>(_onToggleTask);
    on<AddTaskEvent>(_onAddTask);
  }

  Future<void> _onFetchTasks(
    FetchTasksEvent event,
    Emitter<TaskState> emit,
  ) async {
    emit(TaskLoading());
    try {
      final tasks = await repository.fetchTasks();
      emit(TaskLoaded(tasks));
    } catch (e) {
      emit(TaskError(e.toString()));
    }
  }

  void _onToggleTask(
    ToggleTaskEvent event,
    Emitter<TaskState> emit,
  ) {
    if (state is TaskLoaded) {
      final currentTasks = (state as TaskLoaded).tasks;
      final updatedTasks = currentTasks.map((task) {
        if (task.id == event.taskId) {
          return task.copyWith(isCompleted: !task.isCompleted);
        }
        return task;
      }).toList();
      emit(TaskLoaded(updatedTasks));
    }
  }

  void _onAddTask(
    AddTaskEvent event,
    Emitter<TaskState> emit,
  ) {
    if (state is TaskLoaded) {
      final currentTasks = (state as TaskLoaded).tasks;
      final newTask = TaskModel(
        id: DateTime.now().millisecondsSinceEpoch,
        title: event.title,
        category: event.category,
        time: 'Just now',
        isCompleted: false,
      );
      emit(TaskLoaded([newTask, ...currentTasks]));
    }
  }
}