import 'package:flutter/foundation.dart';

/// اليوزر عنده خيارين بس بصفحة الطوارئ.
enum EmergencyTarget {
  emergencyServices, // 911
  technicalCallCentre;

  String get label => switch (this) {
        EmergencyTarget.emergencyServices => 'Jordan Emergency Services (911)',
        EmergencyTarget.technicalCallCentre => 'Technical Call Centre',
      };

  /// وصف قصير لطلب اليوزر (بيظهر عند الأدمن).
  String get requestLabel => switch (this) {
        EmergencyTarget.emergencyServices => 'Called 911',
        EmergencyTarget.technicalCallCentre => 'Called Technical Call Centre',
      };
}

/// طلب طوارئ واحد: مين الكستمر وشو اختار.
class EmergencyCall {
  final String id;
  final String customerName;
  final String customerPhone;
  final EmergencyTarget target;
  final String number;
  final DateTime createdAt;

  EmergencyCall({
    required this.id,
    required this.customerName,
    required this.customerPhone,
    required this.target,
    required this.number,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
}

/// كل طلبات الطوارئ — مشتركة بين اليوزر (بيسجّل) والأدمن (بيشوف).
class EmergencyCallsStore extends ChangeNotifier {
  final List<EmergencyCall> _calls = [];
  int _counter = 0;

  /// الأحدث أولاً
  List<EmergencyCall> get calls => List.unmodifiable(_calls);

  int get count => _calls.length;

  EmergencyCall log({
    required String customerName,
    required String customerPhone,
    required EmergencyTarget target,
    required String number,
  }) {
    final call = EmergencyCall(
      id: 'EMG-${(++_counter).toString().padLeft(4, '0')}',
      customerName: customerName,
      customerPhone: customerPhone,
      target: target,
      number: number,
    );
    _calls.insert(0, call);
    notifyListeners();
    return call;
  }
}

final EmergencyCallsStore emergencyCallsStore = EmergencyCallsStore();
