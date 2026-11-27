
import '../models/task.dart';
import 'task_repository.dart';

// هذا الكلاس ينفذ العمليات المحددة في TaskRepository
// ويخزن المهام مؤقتًا في الذاكرة دون Database
class InMemoryTaskRepository implements TaskRepository {

  // قائمة خاصة لتخزين المهام
  final List<Task> _tasks = [];

  // يرد بقائمة المهام
  @override
  List<Task> getTasks() {
    return List.unmodifiable(_tasks);
  }

  // إضافة مهمة جديدة
  @override
  void addTask(Task task) {
    _tasks.add(task);
  }

  // تعديل مهمة موجودة باستخدام ID
  @override
  void updateTask(Task updatedTask) {

    // البحث عن موقع المهمة
    final index = _tasks.indexWhere(
          (task) => task.id == updatedTask.id,
    );

    // إذا وجدنا المهمة، نستبدلها بالمهمة المعدلة
    if (index != -1) {
      _tasks[index] = updatedTask;
    }
  }

  // حذف مهمة معينة باستخدام ID
  @override
  void deleteTask(String id) {
    _tasks.removeWhere(
          (task) => task.id == id,
    );
  }

  // حذف جميع المهام من القائمة
  @override
  void deleteAllTasks() {
    _tasks.clear();
  }
}
