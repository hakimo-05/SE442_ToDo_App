
import 'package:mobile_app_devolpment/models/task.dart';
import 'package:mobile_app_devolpment/repositories/task_repository.dart';

// Repository وهمي نستخدمه في Unit Testing
class FakeTaskRepository implements TaskRepository {

  // قائمة لتخزين المهام أثناء الاختبار
  final List<Task> _tasks = [];

  // عداد لمعرفة عدد مرات استدعاء الإضافة
  int addCalls = 0;

  // عداد لمعرفة عدد مرات استدعاء الحذف
  int deleteCalls = 0;

  // إرجاع قائمة المهام
  @override
  List<Task> getTasks() {
    return List.unmodifiable(_tasks);
  }

  // إضافة مهمة وتسجيل الاستدعاء
  @override
  void addTask(Task task) {
    addCalls++;
    _tasks.add(task);
  }

  // تعديل مهمة موجودة
  @override
  void updateTask(Task updatedTask) {
    final index = _tasks.indexWhere(
          (task) => task.id == updatedTask.id,
    );

    if (index != -1) {
      _tasks[index] = updatedTask;
    }
  }

  // حذف مهمة وتسجيل الاستدعاء
  @override
  void deleteTask(String id) {
    deleteCalls++;
    _tasks.removeWhere(
          (task) => task.id == id,
    );
  }

  // حذف جميع المهام
  @override
  void deleteAllTasks() {
    _tasks.clear();
  }
}
