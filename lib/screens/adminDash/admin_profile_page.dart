import 'package:fixly_app/screens/login_page.dart';
import 'package:fixly_app/screens/techDash/11change_password.dart';
import 'package:flutter/material.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:fixly_app/screens/adminDash/homeAdmin.dart';
import 'package:fixly_app/screens/adminDash/technician_verification_page.dart';
import 'package:fixly_app/screens/adminDash/maintainance_request_page.dart';
import 'package:fixly_app/screens/adminDash/contact_support_page.dart';
import 'package:fixly_app/screens/adminDash/about_fixly_page.dart';

class AdminProfilePage extends StatefulWidget {
  const AdminProfilePage({super.key});

  @override
  State<AdminProfilePage> createState() => _AdminProfilePageState();
}

class _AdminProfilePageState extends State<AdminProfilePage> {
  final int _selectedNavIndex = 3;

  String _fullName = 'Ahmad Ahmad';
  String _phone = '+962 79 744 2210';
  String _email = 'ahmad.ahmad@fixly.jo';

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
    if (index == 2) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const MaintenanceRequestsPage()),
      );
      return;
    }
  }

  void _openContactSupportPage() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const ContactSupportPage()),
    );
  }

  void _openAboutFixlyPage() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const AboutFixlyPage()),
    );
  }

  Future<void> _onEditProfilePressed() async {
    final nameCtrl = TextEditingController(text: _fullName);
    final phoneCtrl = TextEditingController(text: _phone);
    final emailCtrl = TextEditingController(text: _email);

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppThemeConstants.backgroundWhite,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text(
          'Edit Profile',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppThemeConstants.navyBlue,
          ),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(labelText: 'Full Name'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: phoneCtrl,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Phone'),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppThemeConstants.royalBlue,
              foregroundColor: AppThemeConstants.backgroundWhite,
            ),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (saved == true && mounted) {
      setState(() {
        if (nameCtrl.text.trim().isNotEmpty) _fullName = nameCtrl.text.trim();
        if (phoneCtrl.text.trim().isNotEmpty) _phone = phoneCtrl.text.trim();
        if (emailCtrl.text.trim().isNotEmpty) _email = emailCtrl.text.trim();
      });
      _showSnack('Profile updated');
    }

    nameCtrl.dispose();
    phoneCtrl.dispose();
    emailCtrl.dispose();
  }

  Future<void> _onLogoutPressed() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppThemeConstants.backgroundWhite,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text(
          'Log out',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppThemeConstants.navyBlue,
          ),
        ),
        content: const Text(
          'Are you sure you want to log out from the admin account?',
          style: TextStyle(
            fontSize: 12.5,
            color: AppThemeConstants.subtitleGrey,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE04848),
              foregroundColor: AppThemeConstants.backgroundWhite,
            ),
            child: const Text('Log out'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      _showSnack('Logged out');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: Column(
        children: [
          // الهيدر العلوي مع زر Log out
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppThemeConstants.backgroundWhite,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppThemeConstants.shadowColor,
                  blurRadius: 6,
                  offset: Offset(0, 2),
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
                      'Profile',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppThemeConstants.navyBlue,
                      ),
                    ),
                    InkWell(
                      onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => LoginPage(),
            ),
                ),
                      borderRadius: BorderRadius.circular(8),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 4,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Log out',
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFE04848),
                              ),
                            ),
                            SizedBox(width: 5),
                            Icon(
                              Icons.logout_rounded,
                              size: 16,
                              color: Color(0xFFE04848),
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

          // محتوى الملف الشخصي
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppThemeConstants.horizontalPadding,
                18,
                AppThemeConstants.horizontalPadding,
                24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // بطاقة البيانات الأساسية وزر Edit Profile
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 22, 16, 20),
                    decoration: BoxDecoration(
                      color: AppThemeConstants.backgroundWhite,
                      borderRadius: BorderRadius.circular(16),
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
                          width: 96,
                          height: 96,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: Color(0xFFD6E0FA),
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.person_rounded,
                            size: 62,
                            color: Color(0xFF1D4ED8),
                          ),
                        ),
                        const SizedBox(height: 16),
                        _ProfileFieldRow(
                          label: 'Full Name',
                          value: _fullName,
                          showBottomBorder: true,
                        ),
                        _ProfileFieldRow(
                          label: 'Phone',
                          value: _phone,
                          showBottomBorder: true,
                        ),
                        _ProfileFieldRow(
                          label: 'Email',
                          value: _email,
                          showBottomBorder: false,
                        ),
                        const SizedBox(height: 18),
                        SizedBox(
                          width: double.infinity,
                          height: 40,
                          child: ElevatedButton.icon(
                            onPressed: _onEditProfilePressed,
                            icon: const Icon(Icons.edit_square, size: 17),
                            label: const Text(
                              'Edit Profile',
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF1D4ED8),
                              foregroundColor: AppThemeConstants.backgroundWhite,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  // بطاقة الإعدادات السفلية
                  Container(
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
                        _ProfileActionTile(
                          icon: Icons.lock_outline_rounded,
                          title: 'Change Password',
                          showDivider: true,
                          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ChangePasswordScreen(),
            ),
                ),
                        ),
                        _ProfileActionTile(
                          icon: Icons.support_agent_rounded,
                          title: 'Contact Support',
                          showDivider: true,
                          onTap: _openContactSupportPage,
                        ),
                        _ProfileActionTile(
                          icon: Icons.info_outline_rounded,
                          title: 'About Fixly',
                          showDivider: false,
                          onTap: _openAboutFixlyPage,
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

class _ProfileFieldRow extends StatelessWidget {
  final String label;
  final String value;
  final bool showBottomBorder;

  const _ProfileFieldRow({
    required this.label,
    required this.value,
    required this.showBottomBorder,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: showBottomBorder
            ? const Border(
                bottom: BorderSide(
                  color: Color(0xFFE5E7EB),
                  width: 1,
                ),
              )
            : null,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 72,
            child: Text(
              label,
              style: const TextStyle(
                fontSize: 11.5,
                fontWeight: FontWeight.w500,
                color: AppThemeConstants.subtitleGrey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: AppThemeConstants.navyBlue,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool showDivider;
  final VoidCallback onTap;

  const _ProfileActionTile({
    required this.icon,
    required this.title,
    required this.showDivider,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          border: showDivider
              ? const Border(
                  bottom: BorderSide(
                    color: Color(0xFFE5E7EB),
                    width: 1,
                  ),
                )
              : null,
        ),
        child: Row(
          children: [
            Icon(
              icon,
              size: 18,
              color: const Color(0xFF1D4ED8),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: AppThemeConstants.navyBlue,
                ),
              ),
            ),
            const Icon(
              Icons.arrow_forward_rounded,
              size: 16,
              color: AppThemeConstants.navyBlue,
            ),
          ],
        ),
      ),
    );
  }
}