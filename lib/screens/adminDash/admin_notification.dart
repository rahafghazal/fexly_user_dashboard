import 'package:flutter/material.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:fixly_app/widgets/notifications_view.dart';
import 'package:fixly_app/screens/adminDash/manage_complaints_page.dart';
import 'package:fixly_app/screens/adminDash/technician_verification_page.dart';
import 'package:fixly_app/screens/companyDash/company_data.dart' show timeAgo;
import 'package:fixly_app/screens/userDash/home_screens/trackRequest.dart';
import 'package:fixly_app/screens/userDash/profile/complaints.dart';

List<AppNotification> _buildAdminNotifications() {
  return [
    // طلبات المتجر والصيانة الجديدة
    for (final r in requestsStore.requests)
      if (r.step <= 1 && r.flag == null)
        AppNotification(
          key: 'admin-${r.id}',
          title: r.isStore ? 'New Store Order' : 'New Maintenance Request',
          subtitle: r.isStore
              ? 'A new store order #${r.id} (${r.amount}) has been placed.'
              : '${r.service} request #${r.id} is pending.',
          timeLabel: timeAgo(r.createdAt),
          icon: r.isStore
              ? Icons.shopping_cart_outlined
              : Icons.build_outlined,
          color: const Color(0xFF1D4ED8),
        ),
    for (final name in pendingTechnicianNames())
      AppNotification(
        key: 'verify-$name',
        title: 'New Technician Verification',
        subtitle: 'Technician $name has submitted documents for verification.',
        timeLabel: 'Pending',
        icon: Icons.verified_user_outlined,
        color: const Color(0xFF1D4ED8),
      ),
    for (final c in openComplaints())
      AppNotification(
        key: 'complaint-${c.code}',
        title: 'New Complaint',
        subtitle: '${c.author} submitted complaint #${c.code}.',
        timeLabel: c.date,
        icon: Icons.sms_failed_outlined,
        color: const Color(0xFFB91C1C),
      ),
  ];
}

final NotificationCenter adminNotifications =
    NotificationCenter(_buildAdminNotifications);

class AdminNotificationsPage extends StatelessWidget {
  const AdminNotificationsPage({super.key});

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
            child: NotificationList(
              center: adminNotifications,
              source: Listenable.merge([requestsStore, complaintsStore]),
            ),
          ),
        ],
      ),
    );
  }
}
