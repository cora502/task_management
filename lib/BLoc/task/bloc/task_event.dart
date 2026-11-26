abstract class TaskEvent {}

class FetchTasksEvent extends TaskEvent {}

class ToggleTaskEvent extends TaskEvent {
  final int taskId;
  ToggleTaskEvent(this.taskId);
}

class AddTaskEvent extends TaskEvent {
  final String title;
  final String category;
  AddTaskEvent({required this.title, required this.category});
}