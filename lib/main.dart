
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:mobile_app_devolpment/views/screens/mytask_screen.dart';

import 'utils/lifecycle_observer.dart';
import 'viewmodels/task_viewmodel.dart';

// استيراد العقد المسؤول عن إدارة بيانات المهام
import 'repositories/task_repository.dart';

// استيراد الكلاس الذي ينفذ تخزين المهام في الذاكرة
import 'repositories/in_memory_task_repository.dart';

void main() {
  runApp(
    const AppLifecycleObserver(
      child: MyApp(),
    ),
  );

}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    // توفير Repository و ViewModel للتطبيق
    return MultiProvider(
      providers: [

        // إنشاء Repository واحد لتخزين المهام مؤقتًا
        Provider<TaskRepository>(
          create: (context) => InMemoryTaskRepository(),
        ),

        // إنشاء ViewModel وحقن Repository بداخله
        ChangeNotifierProvider<TaskViewModel>(
          create: (context) => TaskViewModel(
            context.read<TaskRepository>(),
          ),
        ),
      ],

      // واجهة التطبيق الرئيسية
      child: MaterialApp(
        title: 'My Tasks',
        debugShowCheckedModeBanner: false,
        home: const MytaskScreen(),
      ),
    );
  }
}
