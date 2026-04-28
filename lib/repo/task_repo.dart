import '../models/task.dart';

class TaskRepo {
  final List<Task> _data = [];

  void save(String title) => _data.add(Task(title));
}