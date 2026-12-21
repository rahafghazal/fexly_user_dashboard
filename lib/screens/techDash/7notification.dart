import 'package:flutter/material.dart';
import 'package:fixly_app/screens/userDash/home_screens/trackRequest.dart';
import 'package:fixly_app/widgets/notifications_view.dart';
import 'homeTech.dart';
import '8techProfile.dart';

List<AppNotification> _buildTechNotifications() {
  return [
    for (final r in techRequests)
      if (r.status == 'Pending')
        AppNotification(
          key: 'task-${r.id}',
          title: 'New Task Assigned',
          subtitle: 'Task ${r.id} (${r.service}) has been assigned to you.',
          timeLabel: r.date,
          icon: Icons.assignment_outlined,
          color: blue,
        ),
    for (final r in techRequests)
      if (r.rating != null)
        AppNotification(
          key: 'rating-${r.id}-${r.rating}',
          title: 'New Rating',
          subtitle: 'Task ${r.id} was rated ${r.rating}/5.',
          timeLabel: r.date,
          icon: Icons.star_outline,
          color: orange,
        ),
  ];
}

final NotificationCenter techNotifications =
    NotificationCenter(_buildTechNotifications);

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text('Notification'),
      ),
      body: NotificationList(center: techNotifications, source: requestsStore),
      bottomNavigationBar: bottomBar(context),
    );
  }

  Widget bottomBar(BuildContext context) {
    return NavigationBar(
      backgroundColor: Colors.white,
      selectedIndex: 2,
      onDestinationSelected: (index) {
        if (index == 0) {
          Navigator.pop(context);
        } else if (index == 1) {
          Navigator.pop(context, true);
        } else if (index == 2) {
          // الصفحة الحالية
        } else if (index == 3) {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ProfileScreen()),
          );
        }
      },
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
        NavigationDestination(
          icon: Icon(Icons.assignment_outlined),
          label: 'Requests',
        ),
        NavigationDestination(
          icon: Icon(Icons.notifications_none),
          selectedIcon: Icon(Icons.notifications_none, color: blue),
          label: 'Notification',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          label: 'Profile',
        ),
      ],
    );
  }
}
