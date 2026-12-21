import 'package:flutter/material.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:fixly_app/screens/adminDash/homeAdmin.dart';
import 'package:fixly_app/screens/adminDash/technician_verification_page.dart';
import 'package:fixly_app/screens/adminDash/maintainance_request_page.dart';
import 'package:fixly_app/screens/adminDash/admin_profile_page.dart';

class EmergencyRequestDetailData {
  final String code;
  final String bannerTitle;
  final String status;
  final String issueDescription;
  final String customerName;
  final String category;
  final String service;
  final String technicianName;
  final String preferredDateTime;
  final String estimatedPrice;
  final String location;

  const EmergencyRequestDetailData({
    required this.code,
    required this.bannerTitle,
    required this.status,
    required this.issueDescription,
    required this.customerName,
    required this.category,
    required this.service,
    required this.technicianName,
    required this.preferredDateTime,
    required this.estimatedPrice,
    required this.location,
  });
}

class EmergencyRequestDetailsPage extends StatefulWidget {
  final EmergencyRequestDetailData request;

  const EmergencyRequestDetailsPage({
    super.key,
    required this.request,
  });

  @override
  State<EmergencyRequestDetailsPage> createState() =>
      _EmergencyRequestDetailsPageState();
}

class _EmergencyRequestDetailsPageState
    extends State<EmergencyRequestDetailsPage> {
  final int _selectedNavIndex = 2;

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
    final req = widget.request;
    final badgeColor = _statusColor(req.status);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: Column(
        children: [
          // الهيدر العلوي برقم طلب الطوارئ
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
                    Text(
                      req.code,
                      style: const TextStyle(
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

          // محتوى تفاصيل طلب الطوارئ
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppThemeConstants.horizontalPadding,
                16,
                AppThemeConstants.horizontalPadding,
                24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // بانر التنبيه الأحمر
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 11,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE04848),
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: const [
                        BoxShadow(
                          color: AppThemeConstants.shadowColor,
                          blurRadius: 6,
                          offset: Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.warning_amber_rounded,
                          size: 20,
                          color: AppThemeConstants.backgroundWhite,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            req.bannerTitle,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: AppThemeConstants.backgroundWhite,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // بطاقة الحالة والوصف
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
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
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Align(
                          alignment: Alignment.centerRight,
                          child: Container(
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
                              req.status,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                                color: badgeColor,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          req.issueDescription,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: AppThemeConstants.navyBlue,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // بطاقة البيانات التفصيلية
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 18, 16, 18),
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
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _EmergencyLabeledRow(
                          label: 'Customer: ',
                          value: req.customerName,
                        ),
                        const SizedBox(height: 12),
                        _EmergencyLabeledRow(
                          label: 'Category: ',
                          value: req.category,
                        ),
                        const SizedBox(height: 12),
                        _EmergencyLabeledRow(
                          label: 'Service: ',
                          value: req.service,
                        ),
                        const SizedBox(height: 12),
                        _EmergencyLabeledRow(
                          label: 'Technician: ',
                          value: req.technicianName,
                        ),
                        const SizedBox(height: 12),
                        _EmergencyLabeledRow(
                          label: 'Preferred Date & Time: ',
                          value: req.preferredDateTime,
                        ),
                        const SizedBox(height: 12),
                        _EmergencyLabeledRow(
                          label: 'Estimated Price: ',
                          value: req.estimatedPrice,
                        ),
                        const SizedBox(height: 12),
                        _EmergencyLabeledRow(
                          label: 'Location: ',
                          value: req.location,
                        ),
                      ],
                    ),
                  ),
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

class _EmergencyLabeledRow extends StatelessWidget {
  final String label;
  final String value;

  const _EmergencyLabeledRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: const TextStyle(
          fontSize: 12.5,
          height: 1.35,
          color: AppThemeConstants.navyBlue,
        ),
        children: [
          TextSpan(
            text: label,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: AppThemeConstants.navyBlue,
            ),
          ),
          TextSpan(
            text: value,
            style: const TextStyle(
              fontWeight: FontWeight.w400,
              color: AppThemeConstants.subtitleGrey,
            ),
          ),
        ],
      ),
    );
  }
}