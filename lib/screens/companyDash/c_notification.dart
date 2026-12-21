import 'package:fixly_app/screens/companyDash/company_data.dart';
import 'package:fixly_app/screens/companyDash/c_widgets.dart';
import 'package:fixly_app/screens/userDash/home_screens/trackRequest.dart';
import 'package:fixly_app/screens/userDash/store/products.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:flutter/material.dart';

/// إشعارات الشركة: طلبات جديدة وتنبيهات المخزون.
class CompanyNotificationsPage extends StatelessWidget {
  const CompanyNotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kCompanyBg,
      body: Column(
        children: [
          CompanyHeader(
            title: 'Notification',
            trailing: InkWell(
              onTap: () => Navigator.of(context).pop(),
              borderRadius: BorderRadius.circular(16),
              child: const Padding(
                padding: EdgeInsets.all(4),
                child: Icon(Icons.close,
                    size: 20, color: AppThemeConstants.navyBlue),
              ),
            ),
          ),
          Expanded(
            child: ListenableBuilder(
              listenable: Listenable.merge(
                  [requestsStore, storeData, companyNotifications]),
              builder: (context, _) {
                final items = companyNotifications.build();
                return ListView(
                  padding: const EdgeInsets.fromLTRB(
                    AppThemeConstants.horizontalPadding,
                    12,
                    AppThemeConstants.horizontalPadding,
                    24,
                  ),
                  children: [
                    Align(
                      alignment: Alignment.centerRight,
                      child: InkWell(
                        onTap: companyNotifications.markAll,
                        borderRadius: BorderRadius.circular(6),
                        child: const Padding(
                          padding:
                              EdgeInsets.symmetric(horizontal: 4, vertical: 2),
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
                    if (items.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 60),
                        child: Center(
                          child: Text('No notifications.',
                              style: TextStyle(
                                  color: AppThemeConstants.subtitleGrey)),
                        ),
                      ),
                    for (final n in items) _NotificationTile(item: n),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  final CompanyNotification item;
  const _NotificationTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final read = companyNotifications.isRead(item.key);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        onTap: () => companyNotifications.markRead(item.key),
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: companyCardDecoration(14).copyWith(
            color: read
                ? const Color(0xFFF0F3F8)
                : AppThemeConstants.backgroundWhite,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _LeadingIcon(type: item.type),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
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
                              color: AppThemeConstants.subtitleGrey),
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
  }
}

class _LeadingIcon extends StatelessWidget {
  final CompanyNotificationType type;
  const _LeadingIcon({required this.type});

  @override
  Widget build(BuildContext context) {
    final (Color circle, Color color, IconData icon) = switch (type) {
      CompanyNotificationType.newOrder => (
          const Color(0xFFE0E7FF),
          const Color(0xFF1D4ED8),
          Icons.shopping_cart_outlined
        ),
      CompanyNotificationType.lowStock => (
          const Color(0xFFFEF3C7),
          const Color(0xFFB45309),
          Icons.warning_amber_rounded
        ),
      CompanyNotificationType.outOfStock => (
          const Color(0xFFFEE2E2),
          const Color(0xFFB91C1C),
          Icons.remove_shopping_cart_outlined
        ),
    };
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(shape: BoxShape.circle, color: circle),
      alignment: Alignment.center,
      child: Icon(icon, size: 22, color: color),
    );
  }
}
