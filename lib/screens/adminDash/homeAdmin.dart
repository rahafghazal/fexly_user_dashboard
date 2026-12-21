import 'package:flutter/material.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:fixly_app/screens/adminDash/technician_verification_page.dart';
import 'package:fixly_app/screens/adminDash/maintainance_request_page.dart';
import 'package:fixly_app/screens/adminDash/a_emergency_request_page.dart';
import 'package:fixly_app/screens/adminDash/manage_complaints_page.dart';
import 'package:fixly_app/screens/adminDash/store_orders_page.dart';
import 'package:fixly_app/screens/adminDash/admin_profile_page.dart';
import 'package:fixly_app/screens/adminDash/admin_notification.dart';
import 'package:fixly_app/screens/userDash/home_screens/trackRequest.dart';
import 'package:fixly_app/screens/userDash/home_screens/emergency/emergency_store.dart';
import 'package:fixly_app/screens/userDash/profile/complaints.dart';

class AdminHomePage extends StatefulWidget {
  const AdminHomePage({super.key});

  @override
  State<AdminHomePage> createState() => _AdminHomePageState();
}

class _AdminHomePageState extends State<AdminHomePage> {
  final int _selectedNavIndex = 0;

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _openVerificationPage() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const TechnicianVerificationPage()),
    );
  }

  void _openMaintenanceRequestsPage() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const MaintenanceRequestsPage()),
    );
  }

  void _openEmergencyRequestsPage() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const EmergencyRequestsPage()),
    );
  }

  void _openManageComplaintsPage() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const ManageComplaintsPage()),
    );
  }

  void _openStoreOrdersPage() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const StoreOrdersPage()),
    );
  }

  void _openProfilePage() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const AdminProfilePage()),
    );
  }

  void _openNotificationsPage() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const AdminNotificationsPage()),
    );
  }

  void _onNavSelected(int index) {
    debugPrint('AdminHomePage nav tapped: $index');
    if (index == _selectedNavIndex) return;
    if (index == 1) {
      _openVerificationPage();
      return;
    }
    if (index == 2) {
      _openMaintenanceRequestsPage();
      return;
    }
    if (index == 3) {
      _openProfilePage();
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // الهيدر الأزرق مع تداخل الصف الأول من البطاقات
                  Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.fromLTRB(
                          AppThemeConstants.horizontalPadding,
                          0,
                          AppThemeConstants.horizontalPadding,
                          76,
                        ),
                        decoration: const BoxDecoration(
                          color: AppThemeConstants.royalBlue,
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(24),
                            bottomRight: Radius.circular(24),
                          ),
                        ),
                        child: SafeArea(
                          bottom: false,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 14),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Container(
                                  width: 56,
                                  height: 56,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: AppThemeConstants.navyBlue
                                        .withValues(alpha: 0.55),
                                  ),
                                  alignment: Alignment.center,
                                  child: const Text(
                                    'A',
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w700,
                                      color: AppThemeConstants.backgroundWhite,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                const Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'Welcome back,',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w500,
                                          color: Color(0xFFE0E7FF),
                                        ),
                                      ),
                                      SizedBox(height: 2),
                                      Text(
                                        'Admin 👋',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w700,
                                          color:
                                              AppThemeConstants.backgroundWhite,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                InkWell(
                                  onTap: _openNotificationsPage,
                                  borderRadius: BorderRadius.circular(20),
                                  child: Container(
                                    width: 38,
                                    height: 38,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: AppThemeConstants.navyBlue
                                          .withValues(alpha: 0.55),
                                    ),
                                    child: ListenableBuilder(
                                      listenable: Listenable.merge(
                                          [requestsStore, complaintsStore, adminNotifications]),
                                      builder: (context, _) {
                                        final unread =
                                            adminNotifications.unreadCount;
                                        return Center(
                                          child: Badge(
                                            isLabelVisible: unread > 0,
                                            label: Text('$unread'),
                                            child: const Icon(
                                              Icons.notifications_none_rounded,
                                              size: 20,
                                              color: AppThemeConstants
                                                  .backgroundWhite,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        left: AppThemeConstants.horizontalPadding,
                        right: AppThemeConstants.horizontalPadding,
                        bottom: -56,
                        child: Row(
                          children: [
                            Expanded(
                              child: _AdminStatCard(
                                icon: Icons.people_outline_rounded,
                                iconColor: AppThemeConstants.vibrantOrange,
                                count: '1,284',
                                label: 'Total Customers',
                                onTap: () =>
                                    _showSnack('Total Customers: 1,284'),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: _AdminStatCard(
                                icon: Icons.handyman_outlined,
                                iconColor: AppThemeConstants.royalBlue,
                                count: '216',
                                label: 'Total Technicians',
                                onTap: () =>
                                    _showSnack('Total Technicians: 216'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 70),

                  // الصف الثاني من بطاقات الإحصائيات
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppThemeConstants.horizontalPadding,
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: _AdminStatCard(
                            icon: Icons.check_circle_outline_rounded,
                            iconColor: const Color(0xFF16A34A),
                            count: '3',
                            label: 'Pending Verifications',
                            onTap: _openVerificationPage,
                          ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: _AdminStatCard(
                            icon: Icons.assignment_outlined,
                            iconColor: AppThemeConstants.royalBlue,
                            count: '3420',
                            label: 'Total Requests',
                            onTap: _openMaintenanceRequestsPage,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // بانر طلبات الطوارئ الأحمر
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppThemeConstants.horizontalPadding,
                    ),
                    child: InkWell(
                      onTap: _openEmergencyRequestsPage,
                      borderRadius: BorderRadius.circular(14),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 14,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE04848),
                          borderRadius: BorderRadius.circular(14),
                          boxShadow: const [
                            BoxShadow(
                              color: AppThemeConstants.shadowColor,
                              blurRadius: 8,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                        child: ListenableBuilder(
                          listenable: emergencyCallsStore,
                          builder: (context, _) {
                            final n = emergencyCallsStore.count;
                            return Row(
                              children: [
                                const Icon(
                                  Icons.campaign_outlined,
                                  size: 22,
                                  color: AppThemeConstants.backgroundWhite,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    n == 0
                                        ? 'No emergency requests'
                                        : '$n emergency request${n == 1 ? '' : 's'}',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: AppThemeConstants.backgroundWhite,
                                    ),
                                  ),
                                ),
                                const Icon(
                                  Icons.chevron_right_rounded,
                                  size: 22,
                                  color: AppThemeConstants.backgroundWhite,
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 22),

                  // قسم Quick Actions
                  const Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppThemeConstants.horizontalPadding,
                    ),
                    child: Text(
                      'Quick Actions',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppThemeConstants.navyBlue,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppThemeConstants.horizontalPadding,
                    ),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: _QuickActionCard(
                                icon: Icons.person_search_outlined,
                                label: 'Verify Technicians',
                                onTap: _openVerificationPage,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _QuickActionCard(
                                icon: Icons.assignment_turned_in_outlined,
                                label: 'Maintenance Requests',
                                onTap: _openMaintenanceRequestsPage,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: _QuickActionCard(
                                icon: Icons.chat_bubble_outline_rounded,
                                label: 'Manage Complaints',
                                onTap: _openManageComplaintsPage,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              width: 112,
                              child: _QuickActionCard(
                                icon: Icons.shopping_bag_outlined,
                                label: 'Store Orders',
                                onTap: _openStoreOrdersPage,
                              ),
                            ),
                            const SizedBox(width: 14),
                            SizedBox(
                              width: 112,
                              child: _QuickActionCard(
                                icon: Icons.emergency_outlined,
                                label: 'Emergency Requests',
                                onTap: _openEmergencyRequestsPage,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // شريط التنقل السفلي
          SafeArea(
            top: false,
            child: NavigationBar(
              selectedIndex: _selectedNavIndex,
              backgroundColor: AppThemeConstants.backgroundWhite,
              indicatorColor: Colors.transparent,
              onDestinationSelected: _onNavSelected,
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(
                    Icons.home_outlined,
                    color: AppThemeConstants.royalBlue,
                  ),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.group_outlined),
                  selectedIcon: Icon(
                    Icons.group_outlined,
                    color: AppThemeConstants.royalBlue,
                  ),
                  label: 'Technicians',
                ),
                NavigationDestination(
                  icon: Icon(Icons.assignment_outlined),
                  selectedIcon: Icon(
                    Icons.assignment_outlined,
                    color: AppThemeConstants.royalBlue,
                  ),
                  label: 'Requests',
                ),
                NavigationDestination(
                  icon: Icon(Icons.account_circle_outlined),
                  selectedIcon: Icon(
                    Icons.account_circle_outlined,
                    color: AppThemeConstants.royalBlue,
                  ),
                  label: 'Profile',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AdminStatCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String count;
  final String label;
  final VoidCallback onTap;

  const _AdminStatCard({
    required this.icon,
    required this.iconColor,
    required this.count,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 118,
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        decoration: BoxDecoration(
          color: AppThemeConstants.backgroundWhite,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              color: AppThemeConstants.shadowColor,
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(icon, size: 22, color: iconColor),
            Center(
              child: Text(
                count,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w800,
                  color: AppThemeConstants.navyBlue,
                ),
              ),
            ),
            Center(
              child: Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  color: AppThemeConstants.subtitleGrey,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _QuickActionCard({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        height: 82,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        decoration: BoxDecoration(
          color: AppThemeConstants.backgroundWhite,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              color: AppThemeConstants.shadowColor,
              blurRadius: 8,
              offset: Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 26,
              color: AppThemeConstants.vibrantOrange,
            ),
            const SizedBox(height: 6),
            Text(
              label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 9.5,
                fontWeight: FontWeight.w600,
                color: AppThemeConstants.navyBlue,
              ),
            ),
          ],
        ),
      ),
    );
  }
}