import 'package:flutter/foundation.dart';
import 'package:fixly_app/screens/userDash/store/products.dart';

enum RequestKind { maintenance, emergency, store }

/// بيانات الطلب اللي بتنعرض في صفحة الكونفيرميشن وصفحة التتبع وصفحة My Requests.
class TrackedRequest {
  final String id;
  final String service; // اسم الخدمة، أو عنوان الطلب للمتجر
  final String description;
  final String location;
  final String technician;
  final RequestKind kind;
  final String amount; // مثلاً "25.00 JD" (للمتجر)
  final DateTime createdAt;
  final Map<String, int> items; // للمتجر: id المنتج -> الكمية
  bool stockTaken = false; // انخصم المخزون لهالطلب؟
  int step; // المرحلة الحالية بالتتبع (0..4)
  late final Map<int, DateTime> stepTimes = {step: createdAt}; // للإشعارات

  String? flag; // 'On Hold' أو 'Cancelled' من الفني
  DateTime? flagTime;
  bool cancelledByUser = false; // بتختفي من عند الفني

  /// الإلغاء مسموح لطلب الصيانة طالما لسا Pending.
  bool get canCancel => !isStore && flag == null && step <= 1;

  TrackedRequest({
    required this.id,
    required this.service,
    this.technician = '',
    this.description = '',
    this.location = 'Amman, Jordan',
    this.kind = RequestKind.maintenance,
    this.amount = '',
    this.items = const {},
    this.step = 1,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  bool get isEmergency => kind == RequestKind.emergency;
  bool get isStore => kind == RequestKind.store;

  String get status => flag ?? switch (step) {
        <= 1 => 'Pending',
        2 => isStore ? 'Preparing' : 'Assigned',
        3 => isStore ? 'On the way' : 'In Progress',
        _ => isStore ? 'Delivered' : 'Completed',
      };

  /// السطر الصغير تحت العنوان
  String get subtitle => isStore
      ? [description, amount].where((s) => s.isNotEmpty).join(' · ')
      : '$technician · $location';

  static int _counter = 1024;

  /// رقم الطلب التالي بالشكل #FLX1025
  static String nextId() => 'FLX${++_counter}';
}

/// كل الطلبات (صيانة + طوارئ + متجر) — مشتركة بكل التطبيق.
class RequestsStore extends ChangeNotifier {
  final List<TrackedRequest> _requests = [];

  /// الأحدث أولاً
  List<TrackedRequest> get requests => List.unmodifiable(_requests);

  void add(TrackedRequest request) {
    _requests.insert(0, request);
    notifyListeners();
  }

  /// الشركة بتغيّر مرحلة الطلب (اليوزر بيشوف التغيير فوراً).
  /// أول مرة بيتخطى فيها مرحلة الانتظار بينخصم المخزون.
  /// بيرجع false إذا المخزون ما بكفي.
  bool setStep(TrackedRequest r, int step) {
    if (step >= 2 && !r.stockTaken) {
      if (!storeData.canFill(r.items)) return false;
      storeData.take(r.items);
      r.stockTaken = true;
    }
    final next = step.clamp(1, 4);
    r.stepTimes.removeWhere((s, _) => s > next); // رجوع لمرحلة سابقة
    r.stepTimes.putIfAbsent(next, DateTime.now);
    r.step = next;
    r.flag = null;
    notifyListeners();
    return true;
  }

  /// الفني بيغيّر حالة طلب صيانة (بتوصل لليوزر والأدمن).
  void setTechStatus(TrackedRequest r, String status) {
    switch (status) {
      case 'Active':
        setStep(r, 3);
      case 'Completed':
        setStep(r, 4);
      default: // On Hold / Cancelled
        r.flag = status;
        r.flagTime = DateTime.now();
        notifyListeners();
    }
  }

  void cancelByUser(TrackedRequest r) {
    if (!r.canCancel) return;
    r.cancelledByUser = true;
    setTechStatus(r, 'Cancelled');
  }

  bool advance(TrackedRequest r) => setStep(r, r.step + 1);
}

final RequestsStore requestsStore = RequestsStore();
