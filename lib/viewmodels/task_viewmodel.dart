
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

import '../models/task.dart';
import '../repositories/task_repository.dart';

// هذا الكلاس مسؤول عن منطق إدارة المهام
// ويستقبل Repository عن طريق Dependency Injection
class TaskViewModel extends ChangeNotifier {

  // الاعتمادية المسؤولة عن تخزين وإدارة المهام
  final TaskRepository _repository;

  // Constructor Injection
  // نستقبل Repository من الخارج بدل إنشائه داخل الكلاس
  TaskViewModel(this._repository);

  // الحصول على قائمة المهام من Repository
  List<Task> get tasks => _repository.getTasks();

  // 1. إضافة مهمة جديدة
  void addTask(Task task) {

    // نطلب من Repository إضافة المهمة
    _repository.addTask(task);

    // إشعار واجهة المستخدم بالتغيير
    notifyListeners();
  }

  // 2. تعديل مهمة موجودة
  void updateTask(Task updatedTask) {

    // إرسال المهمة المعدلة إلى Repository
    _repository.updateTask(updatedTask);

    // إشعار واجهة المستخدم بالتعديل
    notifyListeners();
  }

  // 3. حذف مهمة باستخدام ID
  void deleteTask(String id) {

    // طلب حذف المهمة من Repository
    _repository.deleteTask(id);

    // إشعار واجهة المستخدم بالحذف
    notifyListeners();
  }

  // 4. حذف جميع المهام
  void deleteAllTasks() {

    // تفريغ المهام الموجودة داخل Repository
    _repository.deleteAllTasks();

    // إشعار واجهة المستخدم
    notifyListeners();
  }

  // 5. تغيير حالة اكتمال المهمة
  void toggleTaskCompletion(String id) {

    // الحصول على المهام من Repository
    final tasks = _repository.getTasks();

    // البحث عن المهمة بواسطة ID
    final index = tasks.indexWhere(
          (task) => task.id == id,
    );

    // التأكد من وجود المهمة
    if (index != -1) {

      // الحصول على المهمة المطلوبة
      final task = tasks[index];

      // تغيير حالة اكتمال المهمة
      task.isCompleted = !task.isCompleted;

      // تحديث المهمة داخل Repository
      _repository.updateTask(task);

      // إشعار واجهة المستخدم
      notifyListeners();
    }
  }

  // 6. الحصول على عدد المهام

  // العدد الإجمالي للمهام
  int get totalTasks => tasks.length;

  // عدد المهام المكتملة
  int get completedTasks =>
      tasks.where((task) => task.isCompleted).length;

  // عدد المهام غير المكتملة
  int get pendingTasks =>
      tasks.where((task) => !task.isCompleted).length;

  // 7. التحقق من البيانات وإضافة مهمة جديدة
  bool addTaskFromInput({
    required String title,
    required String description,
    required DateTime date,
    required TimeOfDay time,
  }) {

    // إزالة المسافات الزائدة من العنوان
    final cleanTitle = title.trim();

    // منع إضافة مهمة دون عنوان
    if (cleanTitle.isEmpty) {
      return false;
    }

    // إنشاء المهمة باستخدام Model
    final task = Task.create(
      title: cleanTitle,
      description: description.trim(),
      date: date,
      time: time,
    );

    // استدعاء دالة الإضافة
    addTask(task);

    return true;
  }

  // 8. التحقق من البيانات وتحديث مهمة موجودة
  bool updateTaskFromInput({
    required Task oldTask,
    required String title,
    required String description,
    required DateTime date,
    required TimeOfDay time,
  }) {

    // إزالة المسافات الزائدة
    final cleanTitle = title.trim();

    // التأكد من صحة العنوان
    if (cleanTitle.isEmpty) {
      return false;
    }

    // الحصول على قائمة المهام من Repository
    final tasks = _repository.getTasks();

    // البحث عن المهمة باستخدام ID
    final index = tasks.indexWhere(
          (task) => task.id == oldTask.id,
    );

    // إذا لم توجد المهمة، نوقف التعديل
    if (index == -1) {
      return false;
    }

    // الحصول على المهمة الحالية
    final existingTask = tasks[index];

    // إنشاء نسخة جديدة بالبيانات المعدلة
    final updatedTask = Task(
      id: existingTask.id,
      title: cleanTitle,
      description: description.trim(),
      date: date,
      time: time,

      // الاحتفاظ بحالة اكتمال المهمة
      isCompleted: existingTask.isCompleted,
    );

    // إرسال المهمة المعدلة إلى Repository
    updateTask(updatedTask);

    return true;
  }
}
