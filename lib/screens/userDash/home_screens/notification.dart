import 'package:fixly_app/screens/companyDash/company_data.dart' show timeAgo;
import 'package:fixly_app/screens/userDash/home_screens/trackRequest.dart';
import 'package:fixly_app/widgets/notifications_view.dart';
import 'package:flutter/material.dart';

List<AppNotification> _buildUserNotifications() {
  final list = <(DateTime, AppNotification)>[];

  for (final r in requestsStore.requests) {
    for (final entry in r.stepTimes.entries) {
      final (title, text, icon, color) = switch (entry.key) {
        <= 1 => r.isStore
            ? ('Order Placed', 'was placed and is waiting for the store.',
                Icons.shopping_cart_outlined, Colors.blue)
            : ('Request Sent', 'was sent and is pending.',
                Icons.build_outlined, Colors.blue),
        2 => r.isStore
            ? ('Store is Preparing Your Order', 'is being prepared.',
                Icons.inventory_2_outlined, Colors.orange)
            : ('Technician Assigned', 'has been assigned to a technician.',
                Icons.engineering_outlined, Colors.orange),
        3 => r.isStore
            ? ('Order On the Way', 'is out for delivery.',
                Icons.local_shipping_outlined, Colors.indigo)
            : ('Work In Progress', 'is in progress.',
                Icons.handyman_outlined, Colors.indigo),
        _ => r.isStore
            ? ('Order Arrived', 'has been delivered.',
                Icons.check_circle_outline, Colors.teal)
            : ('Request Completed', 'has been completed.',
                Icons.check_circle_outline, Colors.teal),
      };
      final label = r.isStore ? 'Your order' : 'Your ${r.service} request';
      list.add((
        entry.value,
        AppNotification(
          key: 'user-${r.id}-${entry.key}',
          title: title,
          subtitle: '$label #${r.id} $text',
          timeLabel: timeAgo(entry.value),
          icon: icon,
          color: color,
        ),
      ));
    }
  }

  for (final r in requestsStore.requests) {
    final flag = r.flag;
    if (flag == null) continue;
    final cancelled = flag == 'Cancelled';
    list.add((
      r.flagTime!,
      AppNotification(
        key: 'user-${r.id}-$flag',
        title: cancelled ? 'Request Cancelled' : 'Request On Hold',
        subtitle: 'Your ${r.service} request #${r.id} is now $flag.',
        timeLabel: timeAgo(r.flagTime!),
        icon: cancelled ? Icons.cancel_outlined : Icons.pause_circle_outline,
        color: Colors.red,
      ),
    ));
  }

  list.sort((a, b) => b.$1.compareTo(a.$1));
  return [for (final e in list) e.$2];
}

final NotificationCenter userNotifications =
    NotificationCenter(_buildUserNotifications);

class NotificationPage extends StatelessWidget {
  const NotificationPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),
      appBar: AppBar(title: const Text('Notification')),
      body: NotificationList(center: userNotifications, source: requestsStore),
    );
  }
}
