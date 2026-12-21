import 'package:flutter/material.dart';
import 'package:fixly_app/theme/adminTheme.dart';

class AdminNotificationsPage extends StatefulWidget {
  const AdminNotificationsPage({super.key});

  @override
  State<AdminNotificationsPage> createState() => _AdminNotificationsPageState();
}

class _AdminNotificationsPageState extends State<AdminNotificationsPage> {
  final List<_AdminNotificationItem> _notifications = [
    _AdminNotificationItem(
      title: 'New Technician Verification',
      subtitle: 'Technician Ahmad Khaled has submitted documents for verification.',
      timeLabel: '10 min ago',
      type: _AdminNotificationType.verification,
      isRead: false,
    ),
    _AdminNotificationItem(
      title: 'New Complaint',
      subtitle: 'A customer has submitted a new complaint #CMP-1025.',
      timeLabel: '1 hour ago',
      type: _AdminNotificationType.complaint,
      isRead: false,
    ),
    _AdminNotificationItem(
      title: 'New Store Order',
      subtitle: 'A new store order #ORD-1052 has been placed.',
      timeLabel: 'Yesterday',
      type: _AdminNotificationType.order,
      isRead: false,
    ),
  ];

  void _markAllAsRead() {
    setState(() {
      for (final item in _notifications) {
        item.isRead = true;
      }
    });
  }

  void _toggleRead(int index) {
    setState(() {
      _notifications[index].isRead = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: Column(
        children: [
          // الهيدر العلوي
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppThemeConstants.backgroundWhite,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(18),
                bottomRight: Radius.circular(18),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppThemeConstants.shadowColor,
                  blurRadius: 8,
                  offset: Offset(0, 3),
                ),
              ],
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppThemeConstants.horizontalPadding,
                  vertical: 16,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Notification',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppThemeConstants.navyBlue,
                      ),
                    ),
                    InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      borderRadius: BorderRadius.circular(16),
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(
                          Icons.close,
                          size: 20,
                          color: AppThemeConstants.navyBlue,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // زر mark all وقائمة الإشعارات
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppThemeConstants.horizontalPadding,
                12,
                AppThemeConstants.horizontalPadding,
                24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: InkWell(
                      onTap: _markAllAsRead,
                      borderRadius: BorderRadius.circular(6),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                        child: Text(
                          'mark all',
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF2563EB),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...List.generate(_notifications.length, (index) {
                    final item = _notifications[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 14),
                      child: InkWell(
                        onTap: () => _toggleRead(index),
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(14, 14, 14, 14),
                          decoration: BoxDecoration(
                            color: item.isRead
                                ? const Color(0xFFF0F3F8)
                                : AppThemeConstants.backgroundWhite,
                            borderRadius: BorderRadius.circular(14),
                            boxShadow: const [
                              BoxShadow(
                                color: AppThemeConstants.shadowColor,
                                blurRadius: 8,
                                offset: Offset(0, 3),
                              ),
                            ],
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _NotificationLeadingIcon(type: item.type),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          child: Text(
                                            item.title,
                                            style: const TextStyle(
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w700,
                                              color: AppThemeConstants.navyBlue,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        Text(
                                          item.timeLabel,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            color: AppThemeConstants.subtitleGrey,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      item.subtitle,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        height: 1.35,
                                        color: AppThemeConstants.subtitleGrey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

enum _AdminNotificationType {
  verification,
  complaint,
  order,
}

class _NotificationLeadingIcon extends StatelessWidget {
  final _AdminNotificationType type;

  const _NotificationLeadingIcon({required this.type});

  @override
  Widget build(BuildContext context) {
    late final Color circleColor;
    late final Color iconColor;
    late final IconData icon;

    switch (type) {
      case _AdminNotificationType.verification:
        circleColor = const Color(0xFFDBEAFE);
        iconColor = const Color(0xFF1D4ED8);
        icon = Icons.verified_user_outlined;
      case _AdminNotificationType.complaint:
        circleColor = const Color(0xFFFEE2E2);
        iconColor = const Color(0xFFB91C1C);
        icon = Icons.sms_failed_outlined;
      case _AdminNotificationType.order:
        circleColor = const Color(0xFFE0E7FF);
        iconColor = const Color(0xFF1D4ED8);
        icon = Icons.shopping_cart_outlined;
    }

    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: circleColor,
      ),
      alignment: Alignment.center,
      child: Icon(
        icon,
        size: 22,
        color: iconColor,
      ),
    );
  }
}

class _AdminNotificationItem {
  final String title;
  final String subtitle;
  final String timeLabel;
  final _AdminNotificationType type;
  bool isRead;

  _AdminNotificationItem({
    required this.title,
    required this.subtitle,
    required this.timeLabel,
    required this.type,
    this.isRead = false,
  });
}