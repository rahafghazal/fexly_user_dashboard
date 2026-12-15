import 'package:flutter/material.dart';

import 'homeTech.dart';
import '8techProfile.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() {
    return _NotificationsScreenState();
  }
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool isRead = false;

  void markAsRead() {
    setState(() {
      isRead = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            whiteCard(
              const Text(
                'Notification',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF18354F),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: isRead ? null : markAsRead,
                child: const Text(
                  'mark all',
                  style: TextStyle(color: blue, fontSize: 12),
                ),
              ),
            ),
            notificationCard(),
          ],
        ),
      ),
      bottomNavigationBar: bottomBar(),
    );
  }

  Widget notificationCard() {
    return whiteCard(
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 23,
            backgroundColor: isRead
                ? const Color(0xFFF0F2F5)
                : const Color(0xFFD8E7FF),
            child: Icon(
              Icons.assignment_outlined,
              color: isRead ? grey : blue,
              size: 24,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        'New Task Assigned',
                        style: TextStyle(
                          fontWeight: isRead
                              ? FontWeight.normal
                              : FontWeight.bold,
                          color: const Color(0xFF18354F),
                        ),
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      '10 min ago',
                      style: TextStyle(fontSize: 11, color: grey),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                const Text(
                  'Task FIX-10457 has been assigned to you.',
                  style: TextStyle(fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget whiteCard(Widget content) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: content,
    );
  }

  Widget bottomBar() {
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
