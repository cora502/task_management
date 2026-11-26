import 'package:dio/dio.dart';
import '../constraints/api_constraints.dart';
import '../models/task_model.dart';
import '../services/dio_service.dart';

class TaskRepository {
  final DioService _dioService;

  TaskRepository(this._dioService);

  Future<List<TaskModel>> fetchTasks({int limit = 8}) async {
    try {
      final Response response = await _dioService.dio.get(
        ApiConstants.todosEndpoint,
        queryParameters: {'limit': limit},
      );

      final List<dynamic> todos = response.data['todos'] ?? [];
      return todos.map((item) => TaskModel.fromJson(item)).toList();
    } on DioException catch (e) {
      throw Exception(e.message ?? 'Network error while fetching tasks');
    }
  }
}