import 'package:fixly_app/screens/companyDash/c_widgets.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:flutter/material.dart';

/// Contact Support للشركة: بيانات التواصل + رسالة سريعة للدعم.
class CompanyContactPage extends StatefulWidget {
  const CompanyContactPage({super.key});

  @override
  State<CompanyContactPage> createState() => _CompanyContactPageState();
}

class _CompanyContactPageState extends State<CompanyContactPage> {
  final _message = TextEditingController();

  @override
  void dispose() {
    _message.dispose();
    super.dispose();
  }

  void _send() {
    if (_message.text.trim().isEmpty) {
      companySnack(context, 'Write your message first.');
      return;
    }
    // TODO: ربط الرسالة بالـ backend.
    _message.clear();
    FocusScope.of(context).unfocus();
    companySnack(context, 'Message sent. Our team will get back to you.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kCompanyBg,
      body: Column(
        children: [
          const CompanyHeader(title: 'Contact Support', showBack: true),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppThemeConstants.horizontalPadding,
                22,
                AppThemeConstants.horizontalPadding,
                24,
              ),
              children: [
                const _ContactCard(
                  icon: Icons.mail_outline_rounded,
                  label: 'Email',
                  value: 'Support@fixly.jo',
                ),
                const SizedBox(height: 14),
                const _ContactCard(
                  icon: Icons.phone_in_talk_outlined,
                  label: 'Phone',
                  value: '+962 6 500 0000',
                ),
                const SizedBox(height: 22),
                const Text(
                  'Send us a message',
                  style: TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                    color: AppThemeConstants.navyBlue,
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _message,
                  minLines: 4,
                  maxLines: 6,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: 'How can we help?',
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  height: 46,
                  child: ElevatedButton.icon(
                    onPressed: _send,
                    icon: const Icon(Icons.send_rounded, size: 18),
                    label: const Text('Send',
                        style: TextStyle(fontWeight: FontWeight.w700)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: kCompanyBlue,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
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

class _ContactCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _ContactCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => companySnack(context, value),
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 18),
        decoration: BoxDecoration(
          color: AppThemeConstants.backgroundWhite,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: AppThemeConstants.royalBlue.withValues(alpha: 0.65),
          ),
        ),
        child: Row(
          children: [
            Icon(icon, size: 20, color: AppThemeConstants.navyBlue),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label,
                      style: const TextStyle(
                          fontSize: 12,
                          color: AppThemeConstants.subtitleGrey)),
                  const SizedBox(height: 3),
                  Text(value,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: AppThemeConstants.navyBlue,
                      )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
