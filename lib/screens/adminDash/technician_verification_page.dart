import 'package:fixly_app/screens/adminDash/maintainance_request_page.dart';
import 'package:flutter/material.dart';
import 'package:fixly_app/screens/adminDash/admin_notification.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:fixly_app/screens/adminDash/homeAdmin.dart';
import 'package:fixly_app/screens/adminDash/verification_details_page.dart';
import 'package:fixly_app/screens/adminDash/admin_profile_page.dart';

/// للإشعارات: أسماء الفنيين اللي طلباتهم لسا Pending.
List<String> pendingTechnicianNames() => [
      for (final t in _technicians)
        if (t.status == 'Pending') t.name,
    ];

class TechnicianVerificationPage extends StatefulWidget {
  const TechnicianVerificationPage({super.key});

  @override
  State<TechnicianVerificationPage> createState() =>
      _TechnicianVerificationPageState();
}

final List<_TechnicianVerificationItem> _technicians = [
  const _TechnicianVerificationItem(
    name: 'Omar Haddad',
    specialtyAndSector: 'Car Mechanics.Automotive',
    phone: '+962 79 555 1203',
    location: 'Amman, Jordan',
    docsCount: 3,
    status: 'Pending',
    documents: [
      'National ID (Front)',
      'National ID (Back)',
      'Electrician License',
    ],
  ),
  const _TechnicianVerificationItem(
    name: 'Khaled Nasser',
    specialtyAndSector: 'Car Mechanics.Automotive',
    phone: '+962 78 412 9087',
    location: 'Amman, Jordan',
    docsCount: 3,
    status: 'Pending',
    documents: [
      'National ID (Front)',
      'National ID (Back)',
      'Mechanic Certificate',
    ],
  ),
  const _TechnicianVerificationItem(
    name: 'Yousef Al-Masri',
    specialtyAndSector: 'Plumbing.Home',
    phone: '+962 77 300 4411',
    location: 'Zarqa, Jordan',
    docsCount: 3,
    status: 'Pending',
    documents: [
      'National ID (Front)',
      'National ID (Back)',
      'Plumbing License',
    ],
  ),
  const _TechnicianVerificationItem(
    name: 'Sami Qasem',
    specialtyAndSector: 'AC & Cooling.Home',
    phone: '+962 79 880 2234',
    location: 'Irbid, Jordan',
    docsCount: 3,
    status: 'Verified',
    documents: [
      'National ID (Front)',
      'National ID (Back)',
      'HVAC Certificate',
    ],
  ),
  const _TechnicianVerificationItem(
    name: 'Ahmad Jaber',
    specialtyAndSector: 'Carpentry.Home',
    phone: '+962 77 654 1190',
    location: 'Amman, Jordan',
    docsCount: 3,
    status: 'Rejected',
    documents: [
      'National ID (Front)',
      'National ID (Back)',
      'Craftsman ID',
    ],
  ),
];

class _TechnicianVerificationPageState extends State<TechnicianVerificationPage> {
  final int _selectedNavIndex = 1;
  String _selectedFilter = 'All';

  static const List<String> _filters = [
    'All',
    'Pending',
    'Verified',
    'Rejected',
  ];


  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _onNavSelected(int index) {
    if (index == _selectedNavIndex) return;

    final Widget page;
    if (index == 0) {
      page = const AdminHomePage();
    } else if (index == 2) {
      page = const MaintenanceRequestsPage();
    } else {
      page = const AdminProfilePage();
    }

    Navigator.of(context).pushReplacement(
      MaterialPageRoute(builder: (_) => page),
    );
  }

  Future<void> _openDetails(int index) async {
    final item = _technicians[index];
    final result = await Navigator.of(context)
        .push<TechnicianVerificationDetailData>(
      MaterialPageRoute(
        builder: (_) => VerificationDetailsPage(
          technician: TechnicianVerificationDetailData(
            name: item.name,
            status: item.status,
            specialtyAndSector: item.specialtyAndSector,
            phone: item.phone,
            location: item.location,
            documents: item.documents,
          ),
        ),
      ),
    );

    if (result != null && mounted && result.status != item.status) {
      setState(() {
        _technicians[index] = _TechnicianVerificationItem(
          name: result.name,
          specialtyAndSector: result.specialtyAndSector,
          phone: result.phone,
          location: result.location,
          docsCount: result.documents.length,
          status: result.status,
          documents: result.documents,
        );
      });
      adminNotifications.refresh();
      _showSnack('${result.name} marked as ${result.status}');
    }
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Pending':
        return AppThemeConstants.subtitleGrey;
      case 'Verified':
        return const Color(0xFF16A34A);
      case 'Rejected':
        return const Color(0xFFDC3545);
      default:
        return AppThemeConstants.navyBlue;
    }
  }

  @override
  Widget build(BuildContext context) {
    final indexedItems = List.generate(
      _technicians.length,
      (index) => MapEntry(index, _technicians[index]),
    ).where((entry) {
      if (_selectedFilter == 'All') return true;
      return entry.value.status == _selectedFilter;
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: Column(
        children: [
          // الهيدر العلوي
          Container(
            width: double.infinity,
            color: AppThemeConstants.backgroundWhite,
            child: const SafeArea(
              bottom: false,
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: AppThemeConstants.horizontalPadding,
                  vertical: 16,
                ),
                child: Text(
                  'Technician Verification',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppThemeConstants.navyBlue,
                  ),
                ),
              ),
            ),
          ),

          // قائمة الفنيين
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppThemeConstants.horizontalPadding,
                14,
                AppThemeConstants.horizontalPadding,
                20,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _filters.map((filter) {
                      final isSelected = _selectedFilter == filter;
                      return InkWell(
                        onTap: () => setState(() => _selectedFilter = filter),
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppThemeConstants.backgroundWhite,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: isSelected
                                  ? AppThemeConstants.royalBlue
                                  : AppThemeConstants.navyBlue
                                      .withValues(alpha: 0.55),
                              width: isSelected ? 1.3 : 1,
                            ),
                          ),
                          child: Text(
                            filter,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: isSelected
                                  ? AppThemeConstants.royalBlue
                                  : AppThemeConstants.navyBlue,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 16),

                  // بطاقات الفنيين
                  if (indexedItems.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppThemeConstants.backgroundWhite,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Center(
                        child: Text(
                          'No technicians in this status',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppThemeConstants.subtitleGrey,
                          ),
                        ),
                      ),
                    )
                  else
                    ...indexedItems.map((entry) {
                      final originalIndex = entry.key;
                      final tech = entry.value;
                      final badgeColor = _statusColor(tech.status);

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: InkWell(
                          onTap: () => _openDetails(originalIndex),
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 14,
                            ),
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
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                // الأفاتار الرمادي
                                Container(
                                  width: 50,
                                  height: 50,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Color(0xFF5A6577),
                                  ),
                                  child: const Icon(
                                    Icons.person_outline_rounded,
                                    size: 32,
                                    color: Color(0xFFD1D5DB),
                                  ),
                                ),
                                const SizedBox(width: 12),

                                // بيانات الفني
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        tech.name,
                                        style: const TextStyle(
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                          color: AppThemeConstants.navyBlue,
                                        ),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        tech.specialtyAndSector,
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: AppThemeConstants.subtitleGrey,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        children: [
                                          const Icon(
                                            Icons.phone_in_talk_outlined,
                                            size: 13,
                                            color:
                                                AppThemeConstants.subtitleGrey,
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            tech.phone,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              color: AppThemeConstants.navyBlue,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 3),
                                      Text(
                                        '${tech.docsCount} docs',
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: AppThemeConstants.subtitleGrey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // السهم وشارة الحالة
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    const Icon(
                                      Icons.chevron_right_rounded,
                                      size: 20,
                                      color: AppThemeConstants.subtitleGrey,
                                    ),
                                    const SizedBox(height: 24),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppThemeConstants.backgroundWhite,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: badgeColor,
                                          width: 1,
                                        ),
                                      ),
                                      child: Text(
                                        tech.status,
                                        style: TextStyle(
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: badgeColor,
                                        ),
                                      ),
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

class _TechnicianVerificationItem {
  final String name;
  final String specialtyAndSector;
  final String phone;
  final String location;
  final int docsCount;
  final String status;
  final List<String> documents;

  const _TechnicianVerificationItem({
    required this.name,
    required this.specialtyAndSector,
    required this.phone,
    required this.location,
    required this.docsCount,
    required this.status,
    required this.documents,
  });
}