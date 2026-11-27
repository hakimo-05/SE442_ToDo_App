
import '../models/task.dart';

// كلاس  يحدد عمليات تخزين المهام
abstract class TaskRepository {

  // الحصول على قائمة المهام
  List<Task> getTasks();

  // إضافة مهمة
  void addTask(Task task);

  // تعديل مهمة
  void updateTask(Task updatedTask);

  // حذف مهمة
  void deleteTask(String id);

  // حذف جميع المهام
  void deleteAllTasks();

}
