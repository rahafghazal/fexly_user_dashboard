import 'package:flutter/material.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'package:fixly_app/theme/theme.dart';
import 'package:fixly_app/screens/userDash/profile/profile_page.dart'
    show userProfile;
import 'package:fixly_app/screens/userDash/home_screens/emergency/emergency_store.dart';


const String technicalCallCentreNumber = '0796999981';

class EmergencyContactsPage extends StatelessWidget {
  const EmergencyContactsPage({super.key});

  Future<void> _callNumber(
    BuildContext context,
    String number,
    EmergencyTarget target,
  ) async {
    if (number.contains('X')) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please add the Technical Call Centre number first.')),
      );
      return;
    }
    // نسجّل الطلب عشان الأدمن يشوف مين الكستمر وشو اختار
    emergencyCallsStore.log(
      customerName: userProfile.name.trim(),
      customerPhone: userProfile.phone,
      target: target,
      number: number,
    );
    try {
      await FlutterPhoneDirectCaller.callNumber(number);
    } catch (_) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not start the phone call.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
        elevation: 0,
        title: const Text('Emergency Contacts',
            style: TextStyle(fontWeight: FontWeight.w800, fontSize: 18)),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Who do you need help from?',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontSize: 23,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Choose a contact below to place a call.',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
              ),
              const SizedBox(height: 28),
              _ContactCard(
                icon: Icons.local_police_rounded,
                title: 'Jordan Emergency Services',
                subtitle: 'Police • Ambulance • Civil Defense',
                number: '911',
                color: AppColors.red,
                background: AppColors.lightPink,
                onTap: () => _callNumber(
                  context,
                  '911',
                  EmergencyTarget.emergencyServices,
                ),
              ),
              const SizedBox(height: 16),
              _ContactCard(
                icon: Icons.support_agent_rounded,
                title: 'Technical Call Centre',
                subtitle: 'Fixly technical support',
                number: technicalCallCentreNumber,
                color: AppColors.primary,
                background: AppColors.lightBlue,
                onTap: () => _callNumber(
                  context,
                  technicalCallCentreNumber,
                  EmergencyTarget.technicalCallCentre,
                ),
              ),
              const Spacer(),
              const Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.info_outline_rounded,
                      size: 17, color: AppColors.textSecondary),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'For immediate police or medical emergencies in Jordan, call 911.',
                      style: TextStyle(
                        color: AppColors.textSecondary,
                        fontSize: 11,
                        height: 1.45,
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
  }
}

class _ContactCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String number;
  final Color color;
  final Color background;
  final VoidCallback onTap;

  const _ContactCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.number,
    required this.color,
    required this.background,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Container(
          padding: const EdgeInsets.all(17),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: background,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Icon(icon, color: color, size: 27),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        )),
                    const SizedBox(height: 5),
                    Text(subtitle,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 11,
                        )),
                    const SizedBox(height: 8),
                    Text(number,
                        style: TextStyle(
                          color: color,
                          fontWeight: FontWeight.w900,
                          fontSize: 18,
                        )),
                  ],
                ),
              ),
              Icon(Icons.call_rounded, color: color, size: 23),
            ],
          ),
        ),
      ),
    );
  }
}
