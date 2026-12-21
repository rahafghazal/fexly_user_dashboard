import 'package:fixly_app/screens/userDash/home_screens/trackRequest.dart';
import 'package:fixly_app/screens/userDash/store/products.dart';
import 'package:flutter/material.dart';

/// بيانات حساب الشركة (بتتعدل من Edit Profile).
class CompanyProfile extends ChangeNotifier {
  String name = 'Al Noor Company';
  String phone = '+962 79 123 4567';
  String email = 'info@alnoor.jo';
  String address = 'Amman, Jordan';

  void update({
    required String name,
    required String phone,
    required String email,
    required String address,
  }) {
    this.name = name;
    this.phone = phone;
    this.email = email;
    this.address = address;
    notifyListeners();
  }
}

final CompanyProfile companyProfile = CompanyProfile();

enum CompanyNotificationType { newOrder, lowStock, outOfStock }

class CompanyNotification {
  final String key;
  final String title;
  final String subtitle;
  final String timeLabel;
  final CompanyNotificationType type;

  const CompanyNotification({
    required this.key,
    required this.title,
    required this.subtitle,
    required this.timeLabel,
    required this.type,
  });
}

String timeAgo(DateTime d) {
  final diff = DateTime.now().difference(d);
  if (diff.inMinutes < 1) return 'Just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes} min ago';
  if (diff.inHours < 24) return '${diff.inHours} hour${diff.inHours == 1 ? '' : 's'} ago';
  if (diff.inDays == 1) return 'Yesterday';
  return '${diff.inDays} days ago';
}

String formatDateTime(DateTime d) {
  const months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];
  final hour = d.hour % 12 == 0 ? 12 : d.hour % 12;
  final minute = d.minute.toString().padLeft(2, '0');
  final ampm = d.hour >= 12 ? 'PM' : 'AM';
  return '${d.day} ${months[d.month - 1]} ${d.year} · $hour:$minute $ampm';
}

/// إشعارات الشركة: بتنحسب من الطلبات والمخزون الحاليين.
/// حالة "مقروء" محفوظة هون بالمفتاح.
class CompanyNotifications extends ChangeNotifier {
  final Set<String> _read = {};

  List<CompanyNotification> build() {
    final list = <CompanyNotification>[];

    // طلبات جديدة بانتظار الموافقة
    for (final o in requestsStore.requests) {
      if (o.isStore && o.step <= 1) {
        list.add(CompanyNotification(
          key: 'order-${o.id}',
          title: 'New Store Order',
          subtitle: 'Order #${o.id} (${o.amount}) is waiting for your approval.',
          timeLabel: timeAgo(o.createdAt),
          type: CompanyNotificationType.newOrder,
        ));
      }
    }

    // تنبيهات المخزون
    for (final p in storeData.items) {
      if (p.stock == 0) {
        list.add(CompanyNotification(
          key: 'out-${p.id}',
          title: 'Out of Stock',
          subtitle: '${p.name} is out of stock.',
          timeLabel: 'Now',
          type: CompanyNotificationType.outOfStock,
        ));
      } else if (p.stock <= 3) {
        list.add(CompanyNotification(
          key: 'low-${p.id}-${p.stock}',
          title: 'Low Stock',
          subtitle: 'Only ${p.stock} left of ${p.name}.',
          timeLabel: 'Now',
          type: CompanyNotificationType.lowStock,
        ));
      }
    }
    return list;
  }

  bool isRead(String key) => _read.contains(key);

  int get unreadCount => build().where((n) => !isRead(n.key)).length;

  void markRead(String key) {
    if (_read.add(key)) notifyListeners();
  }

  void markAll() {
    _read.addAll(build().map((n) => n.key));
    notifyListeners();
  }
}

final CompanyNotifications companyNotifications = CompanyNotifications();
