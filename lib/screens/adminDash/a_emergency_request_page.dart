import 'package:flutter/material.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:fixly_app/screens/adminDash/homeAdmin.dart';
import 'package:fixly_app/screens/adminDash/technician_verification_page.dart';
import 'package:fixly_app/screens/adminDash/maintainance_request_page.dart';
import 'package:fixly_app/screens/adminDash/A_emergency_request.dart';
import 'package:fixly_app/screens/adminDash/admin_profile_page.dart';

class EmergencyRequestsPage extends StatefulWidget {
  const EmergencyRequestsPage({super.key});

  @override
  State<EmergencyRequestsPage> createState() => _EmergencyRequestsPageState();
}

class _EmergencyRequestsPageState extends State<EmergencyRequestsPage> {
  final int _selectedNavIndex = 2;

  final List<_EmergencyRequestItem> _emergencyRequests = const [
    _EmergencyRequestItem(
      code: 'EMG-0342',
      bannerTitle: 'Emergency automotive request',
      status: 'In Progress',
      issue: "Car broke down on the highway, won't start",
      customerName: 'Faris Nimri',
      category: 'Automotive Maintenance',
      service: 'Roadside breakdown',
      location: 'Airport Road, Amman',
      date: '2026-11-05',
      preferredDateTime: '2026-11-06',
      estimatedPrice: '35 JOD',
      technicianName: 'Ahmad Jaber',
    ),
    _EmergencyRequestItem(
      code: 'EMG-0341',
      bannerTitle: 'Emergency automotive request',
      status: 'In Progress',
      issue: 'Flat tire at night, no spare available',
      customerName: 'Noor Azzam',
      category: 'Automotive Maintenance',
      service: 'Tire replacement',
      location: 'Dead Sea Highway',
      date: '2026-11-05',
      preferredDateTime: '2026-11-05',
      estimatedPrice: '25 JOD',
      technicianName: 'Ahmad Ahmad',
    ),
    _EmergencyRequestItem(
      code: 'EMG-0339',
      bannerTitle: 'Emergency automotive request',
      status: 'Pending',
      issue: 'Battery dead in a parking lot',
      customerName: 'Tariq Habash',
      category: 'Automotive Maintenance',
      service: 'Jump start / Battery check',
      location: 'Mecca Street, Amman',
      date: '2026-11-04',
      preferredDateTime: '2026-11-04',
      estimatedPrice: '20 JOD',
      technicianName: 'Ahmad Jaber',
    ),
  ];

  void _onNavSelected(int index) {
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
    if (index == _selectedNavIndex) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const MaintenanceRequestsPage()),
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

  void _openRequestDetails(_EmergencyRequestItem item) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => EmergencyRequestDetailsPage(
          request: EmergencyRequestDetailData(
            code: item.code,
            bannerTitle: item.bannerTitle,
            status: item.status,
            issueDescription: item.issue,
            customerName: item.customerName,
            category: item.category,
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: Column(
        children: [
          // الهيدر العلوي
          Container(
            width: double.infinity,
            color: AppThemeConstants.backgroundWhite,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppThemeConstants.horizontalPadding,
                  vertical: 16,
                ),
                child: Row(
                  children: [
                    InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      borderRadius: BorderRadius.circular(20),
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(
                          Icons.arrow_back,
                          size: 22,
                          color: AppThemeConstants.navyBlue,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Emergency Requests',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppThemeConstants.navyBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // قائمة طلبات الطوارئ
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppThemeConstants.horizontalPadding,
                16,
                AppThemeConstants.horizontalPadding,
                22,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: _emergencyRequests.map((item) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
                      decoration: BoxDecoration(
                        color: AppThemeConstants.backgroundWhite,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xFFE04848).withValues(alpha: 0.55),
                          width: 1,
                        ),
                        boxShadow: const [
                          BoxShadow(
                            color: AppThemeConstants.shadowColor,
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(
                            item.code,
                            style: const TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                              color: AppThemeConstants.navyBlue,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            item.issue,
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w500,
                              color: AppThemeConstants.navyBlue,
                            ),
                          ),
                          const SizedBox(height: 10),
                          _EmergencyMetaRow(
                            icon: Icons.person_pin_outlined,
                            text: item.customerName,
                          ),
                          const SizedBox(height: 4),
                          _EmergencyMetaRow(
                            icon: Icons.location_on_outlined,
                            text: item.location,
                          ),
                          const SizedBox(height: 4),
                          _EmergencyMetaRow(
                            icon: Icons.calendar_today_outlined,
                            text: item.date,
                          ),
                          const SizedBox(height: 4),
                          _EmergencyMetaRow(
                            icon: Icons.build_outlined,
                            text: item.technicianName,
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            height: 36,
                            child: TextButton(
                              onPressed: () => _openRequestDetails(item),
                              style: TextButton.styleFrom(
                                backgroundColor: const Color(0xFFF9DADA),
                                foregroundColor: const Color(0xFFE04848),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text(
                                'view deatails',
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }).toList(),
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

class _EmergencyMetaRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _EmergencyMetaRow({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 14,
          color: AppThemeConstants.subtitleGrey,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 11.5,
              color: AppThemeConstants.navyBlue,
            ),
          ),
        ),
      ],
    );
  }
}

class _EmergencyRequestItem {
  final String code;
  final String bannerTitle;
  final String status;
  final String issue;
  final String customerName;
  final String category;
  final String service;
  final String location;
  final String date;
  final String preferredDateTime;
  final String estimatedPrice;
  final String technicianName;

  const _EmergencyRequestItem({
    required this.code,
    required this.bannerTitle,
    required this.status,
    required this.issue,
    required this.customerName,
    required this.category,
    required this.service,
    required this.location,
    required this.date,
    required this.preferredDateTime,
    required this.estimatedPrice,
    required this.technicianName,
  });
}