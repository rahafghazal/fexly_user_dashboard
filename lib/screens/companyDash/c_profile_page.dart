import 'package:fixly_app/screens/companyDash/c_about_page.dart';
import 'package:fixly_app/screens/companyDash/c_contact_page.dart';
import 'package:fixly_app/screens/companyDash/company_data.dart';
import 'package:fixly_app/screens/companyDash/c_widgets.dart';
import 'package:fixly_app/screens/login.dart';
import 'package:fixly_app/screens/techDash/11change_password.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:flutter/material.dart';

/// تبويب Profile للشركة: بيانات الشركة + Edit Profile + Contact Support + About.
class CompanyProfileTab extends StatelessWidget {
  const CompanyProfileTab({super.key});

  Future<void> _logout(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppThemeConstants.backgroundWhite,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text('Log out',
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: AppThemeConstants.navyBlue)),
        content: const Text(
          'Are you sure you want to log out from the company account?',
          style: TextStyle(
              fontSize: 12.5, color: AppThemeConstants.subtitleGrey),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
                backgroundColor: kCompanyRed, foregroundColor: Colors.white),
            child: const Text('Log out'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: companyProfile,
      builder: (context, _) => Column(
        children: [
          CompanyHeader(
            title: 'Profile',
            trailing: InkWell(
              onTap: () => _logout(context),
              borderRadius: BorderRadius.circular(8),
              child: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Log out',
                        style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: kCompanyRed)),
                    SizedBox(width: 5),
                    Icon(Icons.logout_rounded, size: 16, color: kCompanyRed),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppThemeConstants.horizontalPadding,
                18,
                AppThemeConstants.horizontalPadding,
                24,
              ),
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 22, 16, 20),
                  decoration: companyCardDecoration(),
                  child: Column(
                    children: [
                      const CompanyLogo(size: 96),
                      const SizedBox(height: 16),
                      _FieldRow('Company', companyProfile.name, true),
                      _FieldRow('Phone', companyProfile.phone, true),
                      _FieldRow('Email', companyProfile.email, true),
                      _FieldRow('Address', companyProfile.address, false),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        height: 40,
                        child: ElevatedButton.icon(
                          onPressed: () => showEditCompanyProfile(context),
                          icon: const Icon(Icons.edit_square, size: 17),
                          label: const Text('Edit Profile',
                              style: TextStyle(
                                  fontSize: 13, fontWeight: FontWeight.w700)),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: kCompanyBlue,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  decoration: companyCardDecoration(14),
                  child: Column(
                    children: [
                      _ActionTile(
                        icon: Icons.password,
                        title: 'Change Password',
                        showDivider: true,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (_) => const ChangePasswordScreen()),
                        ),
                      ),
                      _ActionTile(
                        icon: Icons.support_agent_rounded,
                        title: 'Contact Support',
                        showDivider: true,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (_) => const CompanyContactPage()),
                        ),
                      ),
                      _ActionTile(
                        icon: Icons.info_outline_rounded,
                        title: 'About Fixly',
                        showDivider: false,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute(
                              builder: (_) => const AboutFixlyy()),
                        ),
                      ),
                  
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// لوجو الشركة. حط صورة اللوجو بـ images/company_logo.png وبتظهر لحالها،
/// وإذا مش موجودة بيظهر رمز متجر.
class CompanyLogo extends StatelessWidget {
  final double size;
  const CompanyLogo({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFFD6E0FA),
      ),
      clipBehavior: Clip.antiAlias,
      alignment: Alignment.center,
      child: Image.asset(
        'images/company_logo.png',
        width: size,
        height: size,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) =>
            Icon(Icons.storefront_rounded, size: size * 0.55, color: kCompanyBlue),
      ),
    );
  }
}

Future<void> showEditCompanyProfile(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => const _EditCompanySheet(),
  );
}

class _EditCompanySheet extends StatefulWidget {
  const _EditCompanySheet();

  @override
  State<_EditCompanySheet> createState() => _EditCompanySheetState();
}

class _EditCompanySheetState extends State<_EditCompanySheet> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: companyProfile.name);
  late final _phone = TextEditingController(text: companyProfile.phone);
  late final _email = TextEditingController(text: companyProfile.email);
  late final _address = TextEditingController(text: companyProfile.address);

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    _address.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    companyProfile.update(
      name: _name.text.trim(),
      phone: _phone.text.trim(),
      email: _email.text.trim(),
      address: _address.text.trim(),
    );
    final messenger = ScaffoldMessenger.of(context);
    Navigator.pop(context);
    messenger.showSnackBar(const SnackBar(content: Text('Profile updated')));
  }

  InputDecoration _dec(String label, IconData icon) => InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppThemeConstants.subtitleGrey),
        filled: true,
        fillColor: kCompanyBg,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      );

  String? _required(String? v, String msg) =>
      (v == null || v.trim().isEmpty) ? msg : null;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
          20, 20, 20, 20 + MediaQuery.of(context).viewInsets.bottom),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Edit Profile',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppThemeConstants.navyBlue,
                  )),
              const SizedBox(height: 16),
              TextFormField(
                controller: _name,
                textCapitalization: TextCapitalization.words,
                decoration: _dec('Company name', Icons.storefront_outlined),
                validator: (v) => _required(v, 'Enter the company name'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phone,
                keyboardType: TextInputType.phone,
                decoration: _dec('Phone', Icons.phone),
                validator: (v) => _required(v, 'Enter a phone number'),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: _dec('Email', Icons.mail),
                validator: (v) => RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                        .hasMatch((v ?? '').trim())
                    ? null
                    : 'Enter a valid email',
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _address,
                decoration: _dec('Address', Icons.place_outlined),
                validator: (v) => _required(v, 'Enter an address'),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 46),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _save,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: kCompanyBlue,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        minimumSize: const Size(0, 46),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Save',
                          style: TextStyle(fontWeight: FontWeight.w700)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldRow extends StatelessWidget {
  final String label;
  final String value;
  final bool border;
  const _FieldRow(this.label, this.value, this.border);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: border
            ? const Border(
                bottom: BorderSide(color: Color(0xFFE5E7EB), width: 1))
            : null,
      ),
      child: Row(
        children: [
          SizedBox(
            width: 72,
            child: Text(label,
                style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: AppThemeConstants.subtitleGrey)),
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

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool showDivider;
  final VoidCallback onTap;
  const _ActionTile({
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
                  bottom: BorderSide(color: Color(0xFFE5E7EB), width: 1))
              : null,
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: kCompanyBlue),
            const SizedBox(width: 10),
            Expanded(
              child: Text(title,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: AppThemeConstants.navyBlue,
                  )),
            ),
            const Icon(Icons.arrow_forward_rounded,
                size: 16, color: AppThemeConstants.navyBlue),
          ],
        ),
      ),
    );
  }
}
