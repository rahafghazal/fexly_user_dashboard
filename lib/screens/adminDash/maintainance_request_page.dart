import 'package:flutter/material.dart';
import 'package:fixly_app/screens/companyDash/company_data.dart' show formatDateTime;
import 'package:fixly_app/screens/userDash/home_screens/maintenance_model.dart' show automotiveServices;
import 'package:fixly_app/screens/userDash/home_screens/trackRequest.dart';
import 'package:fixly_app/screens/userDash/profile/profile_page.dart' show userProfile;
import 'package:fixly_app/screens/adminDash/homeAdmin.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:fixly_app/screens/adminDash/technician_verification_page.dart';
import 'package:fixly_app/screens/adminDash/maintenance_request_details.dart';
import 'package:fixly_app/screens/adminDash/a_emergency_request_page.dart';
import 'package:fixly_app/screens/adminDash/admin_profile_page.dart';

class MaintenanceRequestsPage extends StatefulWidget {
  const MaintenanceRequestsPage({super.key});

  @override
  State<MaintenanceRequestsPage> createState() =>
      _MaintenanceRequestsPageState();
}

class _MaintenanceRequestsPageState extends State<MaintenanceRequestsPage> {
  final int _selectedNavIndex = 2;
  String _selectedStatus = 'All';
  String _selectedCategory = 'All';

  static const List<String> _statusFilters = [
    'All',
    'Pending',
    'Accepted',
    'In Progress',
    'Completed',
    'Cancelled',
  ];

  static const List<String> _categoryFilters = [
    'All',
    'Home',
    'Automotive',
  ];

  final List<_MaintenanceRequestItem> _demoRequests = [
    const _MaintenanceRequestItem(
      title: 'Electrical wiring repair',
      categoryLabel: 'Home Maintenance',
      categoryFilter: 'Home',
      service: 'Electrical wiring repair',
      description: 'Inspect circuit breaker and repair faulty wall wiring.',
      customerName: 'Lina Khalil',
      date: '2026-11-05',
      preferredDateTime: '2026-11-05, 02:00 PM',
      estimatedPrice: '25 JOD',
      location: 'Khalda, Amman',
      technicianName: 'Sami Qasem',
      status: 'In Progress',
    ),
    const _MaintenanceRequestItem(
      title: 'Engine diagnostics',
      categoryLabel: 'Automotive Maintenance',
      categoryFilter: 'Automotive',
      service: 'Engine diagnostics',
      description: 'Check engine light is on and engine shakes at idle',
      customerName: 'Mohammad Saleh',
      date: '2026-11-04',
      preferredDateTime: '2026-11-06, 10:00 AM',
      estimatedPrice: '35 JOD',
      location: 'Sweileh, Amman',
      technicianName: 'Ahmad Jaber',
      status: 'Completed',
    ),
    const _MaintenanceRequestItem(
      title: 'Water leak fix',
      categoryLabel: 'Home Maintenance',
      categoryFilter: 'Home',
      service: 'Water leak fix',
      description: 'Repair kitchen sink pipe leak and replace worn seal.',
      customerName: 'Rania Odeh',
      date: '2026-11-04',
      preferredDateTime: '2026-11-04, 12:30 PM',
      estimatedPrice: '20 JOD',
      location: 'Irbid',
      technicianName: 'Ahmad Ahmad',
      status: 'In Progress',
    ),
    const _MaintenanceRequestItem(
      title: 'Electrical wiring repair',
      categoryLabel: 'Home Maintenance',
      categoryFilter: 'Home',
      service: 'Electrical wiring repair',
      description: 'Replace damaged outlet and check apartment panel load.',
      customerName: 'Lina Khalil',
      date: '2026-11-05',
      preferredDateTime: '2026-11-05, 04:00 PM',
      estimatedPrice: '25 JOD',
      location: 'Khalda, Amman',
      technicianName: 'Sami Qasem',
      status: 'Cancelled',
    ),
  ];

  void _onNavSelected(int index) {
    if (index == _selectedNavIndex) return;
    if (index == 0) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const AdminHomePage()),
      );
      return;
    }
    if (index == 1) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const TechnicianVerificationPage()),
      );
      return;
    }
    if (index == 3) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const AdminProfilePage()),
      );
      return;
    }
  }

  _MaintenanceRequestItem _fromUser(TrackedRequest r) {
    final automotive = automotiveServices
        .any((s) => s.title == r.service);
    return _MaintenanceRequestItem(
      title: r.service,
      categoryLabel:
          automotive ? 'Automotive Maintenance' : 'Home Maintenance',
      categoryFilter: automotive ? 'Automotive' : 'Home',
      service: r.service,
      description: r.description,
      customerName: userProfile.name,
      date: formatDateTime(r.createdAt),
      preferredDateTime: formatDateTime(r.createdAt),
      estimatedPrice: '-',
      location: r.location,
      technicianName: r.technician,
      status: switch (r.status) {
        'Assigned' => 'Accepted',
        final other => other,
      },
    );
  }

  void _openRequestDetails(_MaintenanceRequestItem item) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => MaintenanceRequestDetailsPage(
          request: MaintenanceRequestDetailData(
            title: item.title,
            status: item.status,
            description: item.description,
            customerName: item.customerName,
            category: item.categoryLabel,
            service: item.service,
            technicianName: item.technicianName,
            preferredDateTime: item.preferredDateTime,
            estimatedPrice: item.estimatedPrice,
            location: item.location,
          ),
        ),
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Completed':
        return const Color(0xFF16A34A);
      case 'Cancelled':
        return const Color(0xFFDC3545);
      case 'In Progress':
      case 'Pending':
      case 'Accepted':
      default:
        return AppThemeConstants.vibrantOrange;
    }
  }

  @override
  Widget build(BuildContext context) {
    final allRequests = [
      for (final r in requestsStore.requests)
        if (!r.isStore) _fromUser(r),
      ..._demoRequests,
    ];
    final filteredRequests = allRequests.where((item) {
      final matchesStatus =
          _selectedStatus == 'All' || item.status == _selectedStatus;
      final matchesCategory = _selectedCategory == 'All' ||
          item.categoryFilter == _selectedCategory;
      return matchesStatus && matchesCategory;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: Column(
        children: [
          // الهيدر العلوي مع زر Emergency
          Container(
            width: double.infinity,
            color: AppThemeConstants.backgroundWhite,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppThemeConstants.horizontalPadding,
                  vertical: 14,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Maintenance Requests',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppThemeConstants.navyBlue,
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const EmergencyRequestsPage(),
                          ),
                        );
                      },
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE04848),
                          borderRadius: BorderRadius.circular(18),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.campaign_outlined,
                              size: 16,
                              color: AppThemeConstants.backgroundWhite,
                            ),
                            SizedBox(width: 5),
                            Text(
                              'Emergency',
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: AppThemeConstants.backgroundWhite,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppThemeConstants.horizontalPadding,
                12,
                AppThemeConstants.horizontalPadding,
                20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [

                  Wrap(
                    spacing: 7,
                    runSpacing: 7,
                    children: _statusFilters.map((status) {
                      final isSelected = _selectedStatus == status;
                      return _FilterChipPill(
                        label: status,
                        isSelected: isSelected,
                        onTap: () => setState(() => _selectedStatus = status),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 8),

                  Wrap(
                    spacing: 7,
                    runSpacing: 7,
                    children: _categoryFilters.map((category) {
                      final isSelected = _selectedCategory == category;
                      return _FilterChipPill(
                        label: category,
                        isSelected: isSelected,
                        onTap: () =>
                            setState(() => _selectedCategory = category),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 14),

                  // بطاقات الطلبات
                  if (filteredRequests.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppThemeConstants.backgroundWhite,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Center(
                        child: Text(
                          'No maintenance requests match the selected filters',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12,
                            color: AppThemeConstants.subtitleGrey,
                          ),
                        ),
                      ),
                    )
                  else
                    ...filteredRequests.map((item) {
                      final badgeColor = _statusColor(item.status);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 12),
                        child: InkWell(
                          onTap: () => _openRequestDetails(item),
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(14, 14, 14, 12),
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.title,
                                            style: const TextStyle(
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w700,
                                              color: AppThemeConstants.navyBlue,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            item.categoryLabel,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              color:
                                                  AppThemeConstants.subtitleGrey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppThemeConstants.backgroundWhite,
                                        borderRadius: BorderRadius.circular(14),
                                        border: Border.all(
                                          color: badgeColor,
                                          width: 1,
                                        ),
                                      ),
                                      child: Text(
                                        item.status,
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: badgeColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 8),

                                _RequestMetaRow(
                                  icon: Icons.person_pin_outlined,
                                  text: item.customerName,
                                ),
                                const SizedBox(height: 3),
                                _RequestMetaRow(
                                  icon: Icons.calendar_today_outlined,
                                  text: item.date,
                                ),
                                const SizedBox(height: 3),
                                _RequestMetaRow(
                                  icon: Icons.location_on_outlined,
                                  text: item.location,
                                ),
                                const SizedBox(height: 3),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Text(
                                        'Technician: ${item.technicianName}',
                                        style: const TextStyle(
                                          fontSize: 10.5,
                                          color: AppThemeConstants.subtitleGrey,
                                        ),
                                      ),
                                    ),
                                    const Icon(
                                      Icons.chevron_right_rounded,
                                      size: 18,
                                      color: AppThemeConstants.subtitleGrey,
                                    ),
                                  ],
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

          // شريط التنقل السفلي
          NavigationBar(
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
        ],
      ),
    );
  }
}

class _FilterChipPill extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _FilterChipPill({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: AppThemeConstants.backgroundWhite,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: isSelected
                ? AppThemeConstants.royalBlue
                : AppThemeConstants.navyBlue.withValues(alpha: 0.55),
            width: isSelected ? 1.3 : 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            color: isSelected
                ? AppThemeConstants.royalBlue
                : AppThemeConstants.navyBlue,
          ),
        ),
      ),
    );
  }
}

class _RequestMetaRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _RequestMetaRow({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 13,
          color: AppThemeConstants.subtitleGrey,
        ),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 11,
              color: AppThemeConstants.subtitleGrey,
            ),
          ),
        ),
      ],
    );
  }
}

class _MaintenanceRequestItem {
  final String title;
  final String categoryLabel;
  final String categoryFilter;
  final String service;
  final String description;
  final String customerName;
  final String date;
  final String preferredDateTime;
  final String estimatedPrice;
  final String location;
  final String technicianName;
  final String status;

  const _MaintenanceRequestItem({
    required this.title,
    required this.categoryLabel,
    required this.categoryFilter,
    required this.service,
    required this.description,
    required this.customerName,
    required this.date,
    required this.preferredDateTime,
    required this.estimatedPrice,
    required this.location,
    required this.technicianName,
    required this.status,
  });
}