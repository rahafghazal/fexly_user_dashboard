import 'package:fixly_app/screens/companyDash/company_data.dart';
import 'package:fixly_app/screens/companyDash/c_notification.dart';
import 'package:fixly_app/screens/companyDash/c_order_page.dart';
import 'package:fixly_app/screens/companyDash/c_products_page.dart';
import 'package:fixly_app/screens/companyDash/c_profile_page.dart';
import 'package:fixly_app/screens/companyDash/c_widgets.dart';
import 'package:fixly_app/screens/userDash/home_screens/trackRequest.dart';
import 'package:fixly_app/screens/userDash/store/products.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:flutter/material.dart';

/// داشبورد الشركة: Home / Products / Orders / Profile
class CompanyDashboard extends StatefulWidget {
  const CompanyDashboard({super.key});

  @override
  State<CompanyDashboard> createState() => _CompanyDashboardState();
}

class _CompanyDashboardState extends State<CompanyDashboard> {
  int _index = 0;

  void _goTo(int i) => setState(() => _index = i);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kCompanyBg,
      body: IndexedStack(
        index: _index,
        children: [
          _CompanyHomeTab(onGoTo: _goTo),
          const CompanyProductsTab(),
          const CompanyOrdersTab(),
          const CompanyProfileTab(),
        ],
      ),
      bottomNavigationBar: ListenableBuilder(
        listenable: requestsStore,
        builder: (context, _) {
          // عدد الطلبات الجديدة اللي لسا ما انقبلت
          final newOrders = requestsStore.requests
              .where((r) => r.isStore && r.step <= 1)
              .length;
          return NavigationBar(
            selectedIndex: _index,
            backgroundColor: AppThemeConstants.backgroundWhite,
            indicatorColor: Colors.transparent,
            onDestinationSelected: _goTo,
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home_outlined, color: kCompanyBlue),
                label: 'Home',
              ),
              const NavigationDestination(
                icon: Icon(Icons.inventory_2_outlined),
                selectedIcon:
                    Icon(Icons.inventory_2_outlined, color: kCompanyBlue),
                label: 'Products',
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: newOrders > 0,
                  label: Text('$newOrders'),
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
                selectedIcon: Badge(
                  isLabelVisible: newOrders > 0,
                  label: Text('$newOrders'),
                  child: const Icon(Icons.shopping_cart_outlined,
                      color: kCompanyBlue),
                ),
                label: 'Orders',
              ),
              const NavigationDestination(
                icon: Icon(Icons.account_circle_outlined),
                selectedIcon:
                    Icon(Icons.account_circle_outlined, color: kCompanyBlue),
                label: 'Profile',
              ),
            ],
          );
        },
      ),
    );
  }
}

// ---------------- Home ----------------
class _CompanyHomeTab extends StatelessWidget {
  final ValueChanged<int> onGoTo;
  const _CompanyHomeTab({required this.onGoTo});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([
        requestsStore,
        storeData,
        companyProfile,
        companyNotifications,
      ]),
      builder: (context, _) {
        final orders = requestsStore.requests.where((r) => r.isStore).toList();
        final newOrders = orders.where((o) => o.step <= 1).length;
        final products = storeData.items;
        final inStock = products.where((p) => p.stock > 0).length;
        final outOfStock = products.where((p) => p.stock == 0).length;

        return ListView(
          padding: EdgeInsets.zero,
          children: [
            _header(context),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          icon: Icons.shopping_cart_outlined,
                          color: AppThemeConstants.vibrantOrange,
                          value: orders.length,
                          label: 'Total Orders',
                          onTap: () => onGoTo(2),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: _StatCard(
                          icon: Icons.inventory_2_outlined,
                          color: kCompanyBlue,
                          value: products.length,
                          label: 'Total Products',
                          onTap: () => onGoTo(1),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _StatCard(
                          icon: Icons.check_circle_outline,
                          color: const Color(0xFF20A56B),
                          value: inStock,
                          label: 'In Stock',
                          onTap: () => onGoTo(1),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: _StatCard(
                          icon: Icons.remove_shopping_cart_outlined,
                          color: kCompanyRed,
                          value: outOfStock,
                          label: 'Out of Stock',
                          onTap: () => onGoTo(1),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 28),
                  const Text(
                    'Manage Store',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppThemeConstants.navyBlue,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _QuickCard(
                          icon: Icons.inventory_2_outlined,
                          label: 'Products',
                          caption: '${products.length} items',
                          onTap: () => onGoTo(1),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: _QuickCard(
                          icon: Icons.receipt_long_outlined,
                          label: 'Orders',
                          caption: newOrders > 0
                              ? '$newOrders new'
                              : '${orders.length} total',
                          badge: newOrders,
                          onTap: () => onGoTo(2),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _header(BuildContext context) {
    final unread = companyNotifications.unreadCount;
    return Container(
      width: double.infinity,
      decoration: const BoxDecoration(
        color: kCompanyBlue,
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(22),
          bottomRight: Radius.circular(22),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 18, 16, 30),
          child: Row(
            children: [
              const CompanyLogo(size: 56),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Welcome back,',
                      style: TextStyle(color: Colors.white70, fontSize: 12),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${companyProfile.name} 👋',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              InkWell(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (_) => const CompanyNotificationsPage()),
                ),
                borderRadius: BorderRadius.circular(20),
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withValues(alpha: 0.18),
                  ),
                  child: Badge(
                    isLabelVisible: unread > 0,
                    label: Text('$unread'),
                    child: const Icon(Icons.notifications_none_rounded,
                        color: Colors.white, size: 22),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final Color color;
  final int value;
  final String label;
  final VoidCallback onTap;

  const _StatCard({
    required this.icon,
    required this.color,
    required this.value,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 104,
        padding: const EdgeInsets.all(12),
        decoration: companyCardDecoration(),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Icon(icon, color: color, size: 20),
            ),
            Align(
              alignment: Alignment.center,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '$value',
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.w800,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    label,
                    style: const TextStyle(
                        fontSize: 11.5, color: AppThemeConstants.subtitleGrey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String caption;
  final int badge;
  final VoidCallback onTap;

  const _QuickCard({
    required this.icon,
    required this.label,
    required this.caption,
    required this.onTap,
    this.badge = 0,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        height: 132,
        decoration: BoxDecoration(
          color: AppThemeConstants.backgroundWhite,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFD9DEE8)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Badge(
              isLabelVisible: badge > 0,
              label: Text('$badge'),
              child: Icon(icon,
                  size: 46, color: AppThemeConstants.vibrantOrange),
            ),
            const SizedBox(height: 10),
            Text(
              label,
              style: const TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w800,
                color: AppThemeConstants.navyBlue,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              caption,
              style: const TextStyle(
                  fontSize: 11, color: AppThemeConstants.subtitleGrey),
            ),
          ],
        ),
      ),
    );
  }
}
