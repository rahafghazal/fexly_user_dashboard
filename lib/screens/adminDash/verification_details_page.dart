import 'package:flutter/material.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:fixly_app/screens/adminDash/homeAdmin.dart';

class TechnicianVerificationDetailData {
  final String name;
  final String status;
  final String specialtyAndSector;
  final String phone;
  final String location;
  final List<String> documents;

  const TechnicianVerificationDetailData({
    required this.name,
    required this.status,
    required this.specialtyAndSector,
    required this.phone,
    required this.location,
    required this.documents,
  });

  TechnicianVerificationDetailData copyWith({
    String? name,
    String? status,
    String? specialtyAndSector,
    String? phone,
    String? location,
    List<String>? documents,
  }) {
    return TechnicianVerificationDetailData(
      name: name ?? this.name,
      status: status ?? this.status,
      specialtyAndSector: specialtyAndSector ?? this.specialtyAndSector,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      documents: documents ?? this.documents,
    );
  }
}

class VerificationDetailsPage extends StatefulWidget {
  final TechnicianVerificationDetailData technician;

  const VerificationDetailsPage({
    super.key,
    required this.technician,
  });

  @override
  State<VerificationDetailsPage> createState() =>
      _VerificationDetailsPageState();
}

class _VerificationDetailsPageState extends State<VerificationDetailsPage> {
  final int _selectedNavIndex = 1;
  late TechnicianVerificationDetailData _tech;

  @override
  void initState() {
    super.initState();
    _tech = widget.technician;
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  void _onNavSelected(int index) {
    if (index == 0) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const AdminHomePage()),
      );
      return;
    }
    if (index == _selectedNavIndex) {
      Navigator.of(context).pop(_tech);
      return;
    }
    const labels = ['Home', 'Technicians', 'Requests', 'Profile'];
    _showSnack(labels[index]);
  }

  Future<void> _onApprovePressed() async {
    final confirmed = await showDialog<bool>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.35),
      builder: (ctx) => Dialog(
        backgroundColor: AppThemeConstants.backgroundWhite,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 14),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                '${_tech.name} will be marked as a verified technician.',
                style: const TextStyle(
                  fontSize: 12.5,
                  height: 1.35,
                  fontWeight: FontWeight.w500,
                  color: AppThemeConstants.navyBlue,
                ),
              ),
              const SizedBox(height: 18),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  InkWell(
                    onTap: () => Navigator.of(ctx).pop(false),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppThemeConstants.backgroundWhite,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: AppThemeConstants.subtitleGrey
                              .withValues(alpha: 0.5),
                          width: 1,
                        ),
                      ),
                      child: const Text(
                        'cancel',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: AppThemeConstants.navyBlue,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: () => Navigator.of(ctx).pop(true),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppThemeConstants.backgroundWhite,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: const Color(0xFF239B56),
                          width: 1,
                        ),
                      ),
                      child: const Text(
                        'approve',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF239B56),
                        ),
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

    if (confirmed == true && mounted) {
      final updated = _tech.copyWith(status: 'Verified');
      setState(() => _tech = updated);
      Navigator.of(context).pop(updated);
    }
  }

  void _onRejectPressed() {
    final updated = _tech.copyWith(status: 'Rejected');
    setState(() => _tech = updated);
    Navigator.of(context).pop(updated);
  }

  Color _statusBadgeColor(String status) {
    switch (status) {
      case 'Verified':
        return const Color(0xFF16A34A);
      case 'Rejected':
        return const Color(0xFFDC3545);
      case 'Pending':
      default:
        return AppThemeConstants.subtitleGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    final badgeColor = _statusBadgeColor(_tech.status);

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
                      onTap: () => Navigator.of(context).pop(_tech),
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
                      'Verification Details',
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

          // محتوى تفاصيل التحقق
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
                  // بطاقة بيانات الفني الأساسية
                  Container(
                    padding: const EdgeInsets.fromLTRB(18, 22, 18, 20),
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
                      children: [
                        Container(
                          width: 66,
                          height: 66,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: AppThemeConstants.navyBlue,
                              width: 4.5,
                            ),
                          ),
                          child: const Icon(
                            Icons.person_rounded,
                            size: 42,
                            color: AppThemeConstants.navyBlue,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _tech.name,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                            color: AppThemeConstants.navyBlue,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 2,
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
                            _tech.status,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: badgeColor,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        _DetailInfoRow(
                          icon: Icons.build_outlined,
                          text: _tech.specialtyAndSector,
                        ),
                        const SizedBox(height: 10),
                        _DetailInfoRow(
                          icon: Icons.phone_in_talk_outlined,
                          text: _tech.phone,
                        ),
                        const SizedBox(height: 10),
                        _DetailInfoRow(
                          icon: Icons.location_on_outlined,
                          text: _tech.location,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // قائمة الوثائق المرفقة
                  ..._tech.documents.map((docTitle) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: InkWell(
                        onTap: () => _showSnack('Viewing $docTitle'),
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 13,
                          ),
                          decoration: BoxDecoration(
                            color: AppThemeConstants.backgroundWhite,
                            borderRadius: BorderRadius.circular(12),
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
                                Icons.badge_outlined,
                                size: 22,
                                color: AppThemeConstants.navyBlue,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  docTitle,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: AppThemeConstants.navyBlue,
                                  ),
                                ),
                              ),
                              const Icon(
                                Icons.chevron_right_rounded,
                                size: 20,
                                color: AppThemeConstants.subtitleGrey,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),

                  const SizedBox(height: 14),

                  // أزرار Approve و Reject
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 44,
                          child: ElevatedButton(
                            onPressed: _onApprovePressed,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF239B56),
                              foregroundColor: AppThemeConstants.backgroundWhite,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              'Approve',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: SizedBox(
                          height: 44,
                          child: ElevatedButton(
                            onPressed: _onRejectPressed,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFE04848),
                              foregroundColor: AppThemeConstants.backgroundWhite,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: const Text(
                              'Reject',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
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

class _DetailInfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _DetailInfoRow({
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 16,
          color: AppThemeConstants.subtitleGrey,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              color: AppThemeConstants.navyBlue,
            ),
          ),
        ),
      ],
    );
  }
}