import 'package:flutter/foundation.dart';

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

  TrackedRequest({
    required this.id,
    required this.service,
    this.technician = '',
    this.description = '',
    this.location = 'Amman, Jordan',
    this.kind = RequestKind.maintenance,
    this.amount = '',
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();

  bool get isEmergency => kind == RequestKind.emergency;
  bool get isStore => kind == RequestKind.store;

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
}

final RequestsStore requestsStore = RequestsStore();
