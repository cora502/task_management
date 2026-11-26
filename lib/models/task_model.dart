class TaskModel {
  final int id;
  final String title;
  final String category;
  final String time;
  final bool isCompleted;

  TaskModel({
    required this.id,
    required this.title,
    this.category = 'UI/UX Design',
    this.time = '10:00 AM',
    required this.isCompleted,
  });

  factory TaskModel.fromJson(Map<String, dynamic> json) {
    final categories = ['Mobile App', 'UI/UX Design', 'Backend API', 'Research'];
    final times = ['09:30 AM', '11:00 AM', '02:15 PM', '04:45 PM'];
    final int id = json['id'] ?? 1;

    return TaskModel(
      id: id,
      title: json['todo'] ?? 'Untitled Task',
      category: categories[id % categories.length],
      time: times[id % times.length],
      isCompleted: json['completed'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'todo': title,
      'completed': isCompleted,
    };
  }

  TaskModel copyWith({
    int? id,
    String? title,
    String? category,
    String? time,
    bool? isCompleted,
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      time: time ?? this.time,
      isCompleted: isCompleted ?? this.isCompleted,
    );
  }
}