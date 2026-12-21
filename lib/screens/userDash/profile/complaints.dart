import 'package:flutter/foundation.dart';

/// حالات الشكوى — الأدمن بيغيّرها واليوزر بيشوفها.
class ComplaintStatus {
  ComplaintStatus._();

  static const open = 'Open';
  static const underReview = 'Under Review';
  static const inProgress = 'In Progress';
  static const resolved = 'Resolved';
}

/// شكوى واحدة. اللي بيجي من اليوزر بيكون إله requestId (طلب التقييم).
class Complaint {
  final String code;
  final String requestId; // فاضي للشكاوى التجريبية القديمة
  final String author;
  final String message;
  final String date;
  final String status;
  final String response;

  const Complaint({
    required this.code,
    required this.author,
    required this.message,
    required this.date,
    required this.status,
    required this.response,
    this.requestId = '',
  });

  Complaint copyWith({String? status, String? response}) => Complaint(
        code: code,
        requestId: requestId,
        author: author,
        message: message,
        date: date,
        status: status ?? this.status,
        response: response ?? this.response,
      );
}

/// كل الشكاوى — مشتركة: اليوزر بيرسل من Ratings، والأدمن بيدير من Manage Complaints.
class ComplaintsStore extends ChangeNotifier {
  ComplaintsStore() : _complaints = List.of(_seed);

  final List<Complaint> _complaints;
  int _counter = 211;

  // بيانات تجريبية (CMP-211 مربوطة بالتقييم التجريبي FLX1026 بصفحة Ratings).
  static const List<Complaint> _seed = [
    Complaint(
      code: 'CMP-211',
      requestId: 'FLX1026',
      author: 'Rahaf Ghazal',
      message: 'Late arrival — Arrived 2 hours after the agreed time.',
      date: '2026-12-10',
      status: ComplaintStatus.underReview,
      response: 'We are looking into this with the technician.',
    ),
    Complaint(
      code: 'CMP-210',
      author: 'Rania Odeh',
      message: 'The technician arrived two hours late without notice',
      date: '2026-11-04',
      status: ComplaintStatus.open,
      response:
          "We're sorry for the delay. We'll look into the issue and make sure it doesn't happen again.",
    ),
    Complaint(
      code: 'CMP-209',
      author: 'Mohammad Ahmad',
      message: 'Was charged more than the quoted price for diagnostics.',
      date: '2026-11-03',
      status: ComplaintStatus.resolved,
      response:
          'We have reviewed the invoice and refunded the difference to your account.',
    ),
    Complaint(
      code: 'CMP-207',
      author: 'Hasan Tamimi',
      message: 'The ordered air filter arrived damaged.',
      date: '2026-10-30',
      status: ComplaintStatus.underReview,
      response:
          'Our store team is checking the shipment and will arrange a replacement.',
    ),
  ];

  /// الأحدث أولاً
  List<Complaint> get complaints => List.unmodifiable(_complaints);

  Complaint? forRequest(String requestId) {
    for (final c in _complaints) {
      if (c.requestId == requestId) return c;
    }
    return null;
  }

  /// اليوزر بيرسل شكوى جديدة (بتبدأ Open).
  Complaint submit({
    required String requestId,
    required String author,
    required String message,
  }) {
    final now = DateTime.now();
    String two(int n) => n.toString().padLeft(2, '0');
    final complaint = Complaint(
      code: 'CMP-${++_counter}',
      requestId: requestId,
      author: author,
      message: message,
      date: '${now.year}-${two(now.month)}-${two(now.day)}',
      status: ComplaintStatus.open,
      response: '',
    );
    _complaints.insert(0, complaint);
    notifyListeners();
    return complaint;
  }

  /// الأدمن بيغيّر الحالة / الرد، واليوزر بيشوفها فوراً.
  void update(String code, {required String status, required String response}) {
    final i = _complaints.indexWhere((c) => c.code == code);
    if (i < 0) return;
    _complaints[i] = _complaints[i].copyWith(status: status, response: response);
    notifyListeners();
  }
}

final ComplaintsStore complaintsStore = ComplaintsStore();
