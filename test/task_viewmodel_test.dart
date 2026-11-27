
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:mobile_app_devolpment/models/task.dart';
import 'package:mobile_app_devolpment/viewmodels/task_viewmodel.dart';

import 'fakes/fake_task_repository.dart';

void main() {

  // اختبار إضافة مهمة جديدة
  test('Add Task Test', () {

    // إنشاء Repository وهمي للاختبار
    final fakeRepository = FakeTaskRepository();

    // إنشاء ViewModel وحقن Repository الوهمي بداخله
    final viewModel = TaskViewModel(fakeRepository);

    // إنشاء مهمة لاستخدامها في الاختبار
    final task = Task.create(
      title: 'Study Flutter',
      description: 'Learn Dependency Injection',
      date: DateTime(2026, 11, 14),
      time: const TimeOfDay(hour: 10, minute: 30),
    );

    // استدعاء دالة إضافة المهمة
    viewModel.addTask(task);

    // التأكد من أن Repository استقبل طلب الإضافة مرة واحدة
    expect(fakeRepository.addCalls, 1);

    // التأكد من وجود مهمة واحدة داخل ViewModel
    expect(viewModel.tasks.length, 1);

    // التأكد من أن عنوان المهمة صحيح
    expect(viewModel.tasks.first.title, 'Study Flutter');

  });

  // اختبار حذف مهمة موجودة
  test('Delete Task Test', () {

    // إنشاء Repository وهمي
    final fakeRepository = FakeTaskRepository();

    // حقن Repository داخل ViewModel
    final viewModel = TaskViewModel(fakeRepository);

    // إنشاء مهمة تجريبية
    final task = Task.create(
      title: 'Study Flutter',
      description: 'Unit Testing',
      date: DateTime(2026, 11, 14),
      time: const TimeOfDay(hour: 10, minute: 30),
    );

    // إضافة المهمة أولاً
    viewModel.addTask(task);

    // حذف المهمة باستخدام ID
    viewModel.deleteTask(task.id);

    // التأكد من استدعاء دالة الحذف مرة واحدة
    expect(fakeRepository.deleteCalls, 1);

    // التأكد من أن القائمة أصبحت فارغة
    expect(viewModel.tasks.length, 0);

  });


  // اختبار منع إضافة مهمة بعنوان فارغ
  test('Empty Title Validation Test', () {

    // إنشاء Repository وهمي
    final fakeRepository = FakeTaskRepository();

    // حقن Repository الوهمي داخل ViewModel
    final viewModel = TaskViewModel(fakeRepository);

    // محاولة إضافة مهمة بعنوان يحتوي على مسافات فقط
    final result = viewModel.addTaskFromInput(
      title: '   ',
      description: 'Learn Unit Testing',
      date: DateTime(2026, 11, 14),
      time: const TimeOfDay(hour: 10, minute: 30),
    );

    // التأكد من أن الإضافة فشلت
    expect(result, false);

    // التأكد من عدم استدعاء دالة الحفظ
    expect(fakeRepository.addCalls, 0);

    // التأكد من بقاء قائمة المهام فارغة
    expect(viewModel.tasks.length, 0);
  });


  // اختبار تعديل مهمة موجودة
  test('Update Task Test', () {

    // إنشاء Repository وهمي
    final fakeRepository = FakeTaskRepository();

    // حقن Repository داخل ViewModel
    final viewModel = TaskViewModel(fakeRepository);

    // إنشاء مهمة بالبيانات القديمة
    final task = Task.create(
      title: 'Study Flutter',
      description: 'Old Description',
      date: DateTime(2026, 11, 14),
      time: const TimeOfDay(hour: 10, minute: 30),
    );

    // إضافة المهمة إلى القائمة
    viewModel.addTask(task);

    // تعديل المهمة مع المحافظة على ID
    final updatedTask = Task(
      id: task.id,
      title: 'Learn Dependency Injection',
      description: 'New Description',
      date: task.date,
      time: task.time,
      isCompleted: task.isCompleted,
    );

    // تنفيذ عملية التعديل
    viewModel.updateTask(updatedTask);

    // التأكد من أن القائمة لا تزال تحتوي على مهمة واحدة
    expect(viewModel.tasks.length, 1);

    // التأكد من تحديث عنوان المهمة
    expect(
      viewModel.tasks.first.title,
      'Learn Dependency Injection',
    );

    // التأكد من تحديث الوصف
    expect(
      viewModel.tasks.first.description,
      'New Description',
    );

    // التأكد من أن ID لم يتغير
    expect(viewModel.tasks.first.id, task.id);
  });


  // اختبار تغيير حالة المهمة من غير مكتملة إلى مكتملة
  test('Toggle Task Completion Test', () {

    // إنشاء Repository وهمي
    final fakeRepository = FakeTaskRepository();

    // حقن Repository داخل ViewModel
    final viewModel = TaskViewModel(fakeRepository);

    // إنشاء مهمة جديدة حالتها الافتراضية غير مكتملة
    final task = Task.create(
      title: 'Study Flutter',
      description: 'Learn Unit Testing',
      date: DateTime(2026, 11, 14),
      time: const TimeOfDay(hour: 10, minute: 30),
    );

    // إضافة المهمة إلى القائمة
    viewModel.addTask(task);

    // التأكد أن المهمة غير مكتملة قبل التغيير
    expect(viewModel.tasks.first.isCompleted, false);

    // تغيير حالة اكتمال المهمة باستخدام ID
    viewModel.toggleTaskCompletion(task.id);

    // التأكد أن المهمة أصبحت مكتملة
    expect(viewModel.tasks.first.isCompleted, true);

    // التأكد من تحديث عدد المهام المكتملة
    expect(viewModel.completedTasks, 1);

    // التأكد من عدم وجود مهام غير مكتملة
    expect(viewModel.pendingTasks, 0);
  });

}
