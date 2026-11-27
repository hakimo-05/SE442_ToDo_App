# Lab 4 — Dependency Injection & Unit Testing in Flutter

**المقرر:** Mobile Application Development (SE442)  
**الطالب:** عبدالحكيم علي مبروك رحيل — **6815**  
**الجامعة:** جامعة بنغازي — كلية تقنية المعلومات — قسم هندسة البرمجيات  
**العام الجامعي:** 2026/2027  
**المستودع:** https://github.com/hakimo-05/6815_Lab  
**ترقيم الطالب:** Lab 4 — **الموضوع المرجعي عند الأستاذ:** Lab 6, *Decouple and Test* (.NET MAUI)

> **نطاق هذا التوثيق:** يصف امتداد مشروع Flutter To-Do وفحص `TaskViewModel` آليًا. يميز بين ما ثبت تنفيذه وبين مفاهيم Dependency Injection الواردة في تعليمات الأستاذ التي يلزم مطابقتها بالكود النهائي.

## 1. هدف المعمل (Objective)

الانتقال من اختبار السلوك يدويًا في **Lab 3 — MVVM** إلى اختبار منطق المهام بصورة آلية باستخدام **Unit Tests**، وفهم كيف يساعد فصل الاعتماديات (**Dependency Injection / DI**) على تقليل الترابط (**Coupling**) وزيادة قابلية الاختبار (**Testability**) والصيانة (**Maintainability**).

## 2. العلاقة بالمعامل السابقة


| المعمل حسب ترقيمي | الموضوع | علاقته بالعمل الحالي |
|---|---|---|
| Lab 1 | Application Lifecycle | مراقبة انتقال التطبيق بين حالات النظام |
| Lab 2 | UI & Navigation | ربط الشاشات والتنقل داخل التطبيق |
| Lab 3 | To-Do & MVVM | فصل بيانات المهام، منطقها، وعرضها باستخدام Provider |
| **Lab 4** | **DI & Unit Testing** | التحقق آليًا من سلوك `TaskViewModel` ومناقشة إدارة الاعتماديات |

يُستخدم **Flutter/Dart** بدل **.NET MAUI/C#**. ويعتمد المشروع على تطبيق **To-Do** وليس تطبيق **Profile** الوارد في دليل الأستاذ؛ لذلك لا يُدّعى التطابق الحرفي بين المشروعين.

## 3. الأجزاء المرتبطة بالمعمل (Relevant Components)

| الجزء | الوظيفة |
|---|---|
| `lib/models/task.dart` | تمثيل المهمة وبياناتها: `id`, `title`, `description`, `date`, `time`, `isCompleted` |
| `lib/viewmodels/task_viewmodel.dart` | إدارة المهام والتحقق من المدخلات والإشعار بالتغييرات عبر `ChangeNotifier` |
| `lib/views/` | الشاشات والـWidgets الخاصة بالإدخال والعرض والتنقل |
| `Provider` | إتاحة `TaskViewModel` للشاشات وربط التغييرات بالواجهة |
| `test/task_viewmodel_test.dart` | ملف اختبارات `TaskViewModel` الذي شُغّل بنجاح |

> هذه أهم المسارات الواردة في التوثيق السابق وسجلات العمل، وليست عرضًا لجميع ملفات مشروع Flutter. يجب مطابقة الهيكل مع النسخة الموجودة فعليًا في المستودع قبل التسليم.

## 4. MVVM وفصل المسؤوليات (Separation of Concerns)

- **Model (`Task`):** يحتفظ ببيانات المهمة، دون رسم الواجهة.
- **View:** تقرأ المدخلات، تعرض البيانات والرسائل، وتنفذ التفاعل البصري والتنقل.
- **ViewModel (`TaskViewModel`):** يحتفظ بقائمة المهام ويعالج الإضافة، التعديل، الحذف، والتحقق من المدخلات، ويستخدم `notifyListeners()` لإبلاغ الواجهة بالتغييرات.

### مثال لتدفق الإضافة

```text
Add Task button (View)
    -> addTaskFromInput(...) (ViewModel)
    -> validate title and create Task
    -> addTask(...) updates _tasks
    -> notifyListeners()
    -> listening UI rebuilds
```

وجود `TextEditingController` واختيار التاريخ/الوقت داخل الـView ليس إخلالًا تلقائيًا بـMVVM؛ فهذه **UI/Form State**. ولا يُعد استخدام `Provider` وحده إثباتًا لكل متطلبات DI في دليل الأستاذ.

## 5. Dependency Injection (DI)

**DI** يعني أن الكلاس يتلقى كائناته التي يعتمد عليها من الخارج، بدل إنشاء الاعتمادية داخليًا بصورة ثابتة. أما **Constructor Injection** فيعني تمرير تلك الاعتماديات من خلال `Constructor`.

في Flutter يمكن توفير كائن للـWidget tree عبر `Provider`، ثم الحصول عليه باستخدام `context.read<T>()` أو `context.watch<T>()`. وهذا يساعد على فصل مصدر الحالة عن الـWidgets، لكنه **لا يثبت بمفرده** أن `TaskViewModel` أصبح يستقبل واجهة تخزين أو خدمة تنقل عبر `Constructor`.

**الحالة الموثقة في المشروع:** استخدام `Provider` و`ChangeNotifier` وربط الواجهة بـ`TaskViewModel`. **غير مثبت من الملفات المرسلة:** إنشاء `ITaskRepository`/`TaskRepository` أو طبقة خدمات بديلة وإدخالها في `TaskViewModel` بواسطة `Constructor Injection`. لذلك لم ندرجها ضمن الميزات المنفذة.

## 6. Unit Testing — الاختبار الآلي المنفذ

تم تشغيل الأمر التالي محليًا، وأُبلغ عن نجاحه في جلسة العمل:

```powershell
flutter test test/task_viewmodel_test.dart
```

**آخر نتيجة موثقة بتاريخ 14 نوفمبر 2026:**

```text
00:02 +5: All tests passed!
```

هذا يعني نجاح **خمسة اختبارات** في الملف المذكور عند التنفيذ، وليس نجاح جميع اختبارات التطبيق أو إثبات **100% Code Coverage**. أسماء الحالات الخمس وتفاصيل الـAssertions ليست مرفقة بملفات التوثيق، ولذلك لم نخترع أسماء أو نتائج تفصيلية لها.

### تشغيل المعمل على جهاز آخر

من داخل **مجلد مشروع Flutter الفعلي** الذي يحتوي على `pubspec.yaml`:

```powershell
flutter pub get
flutter test test/task_viewmodel_test.dart
```

لتشغيل التطبيق نفسه (عند الحاجة):

```powershell
flutter run
```

يُشترط توافر Flutter SDK وبيئة تشغيل مناسبة؛ تشغيل Unit Tests الخاصة بالـViewModel لا يتطلب بالضرورة تشغيل Android Emulator.

## 7. ما الذي يثبته الاختبار وما الذي لا يثبته؟

| الدليل | الاستنتاج المسموح |
|---|---|
| `+5: All tests passed!` | ملف الاختبار شغّل خمسة اختبارات بنجاح في تلك الجلسة |
| نجاح اختبارات `TaskViewModel` | تحقُّق آلي من السلوكيات التي غطّتها Assertions فعلًا |
| لا توجد أسماء/كود الحالات في المرفقات | لا يمكن تحديد وظيفة كل اختبار أو تأكيد تغطية كل حالة حدّية |
| لم ترد نتائج Widget/Integration Tests | لا ينبغي وصف جميع الشاشات أو دورة التطبيق بأنها اختُبرت آليًا |

## 8. حدود المشروع الحالية (Scope and Limitations)

- بيانات المهام داخل الذاكرة؛ **لا توجد Database أو Persistence** مثبتة في هذه النسخة.
- لا توجد أدلة مرفقة على استخدام **Fake Repository** أو **Mock Navigation** أو تسجيل `Singleton`/`Transient` في DI Container.
- لا توجد نتيجة موثقة لـ`flutter analyze` أو لقياس **Code Coverage** ضمن هذه الملفات.
- الاختبارات اليدوية المنفذة لوظائف To-Do موثقة في **Lab 3**، بينما Lab 4 يركز على الاختبارات الآلية ومناقشة DI.

## 9. التوثيق المطلوب للأستاذ

- **`README.md` (هذا الملف):** الهدف، هيكل المشروع، التنفيذ، طريقة التشغيل ونتائج الاختبار المثبتة.
- **`NOTES.md`:** مقارنة تصميم الاعتماديات، توضيح **Service Lifetimes**، ملخص الاختبارات، وموضوع **Code Review**، مع التفريق بين الشرح النظري والتنفيذ الفعلي.

دليل الأستاذ لـ**Lab 6** يطلب أيضًا `Pull Request` ومراجعة من فريق آخر. لا تتضمن المستندات الحالية دليلًا على إتمام هذه الخطوات، لذا تُترك حالة المراجعة **غير موثقة** حتى تتوافر تفاصيلها.

## 10. مراجع

- [Flutter — Testing](https://docs.flutter.dev/testing/overview)
- [Flutter — State Management](https://docs.flutter.dev/data-and-backend/state-mgmt/intro)
- [Provider package](https://pub.dev/packages/provider)
- دليل الأستاذ: **Lab 6 — Decouple and Test** (الملف المرفق بالمقرر)
