import 'package:flutter/material.dart';
import 'package:fixly_app/theme/theme.dart';
import 'package:fixly_app/screens/userDash/1-9/step_widgets.dart';
import 'package:fixly_app/screens/userDash/1-9/confirmation.dart';
import 'package:fixly_app/screens/userDash/home_screens/emergency/trackRequest.dart';

const List<String> _emergencyTechnicians = [
  'Mohammad Ali',
  'Omar Khalil',
  'Khaled Hassan',
];

/// اختيار الفني (نفس ستايل صفحة Available Technicians الموجودة).
class EmergencyTechniciansPage extends StatefulWidget {
  final String service;
  final String description;
  final String location;

  const EmergencyTechniciansPage({
    super.key,
    required this.service,
    required this.description,
    required this.location,
  });

  @override
  State<EmergencyTechniciansPage> createState() =>
      _EmergencyTechniciansPageState();
}

class _EmergencyTechniciansPageState extends State<EmergencyTechniciansPage> {
  int _selected = 0;

  @override
  Widget build(BuildContext context) {
    return _EmergencyStepScaffold(
      title: 'Available Technicians',
      buttonLabel: 'Continue →',
      onPressed: () => Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => EmergencyConfirmTechnicianPage(
            service: widget.service,
            description: widget.description,
            location: widget.location,
            technician: _emergencyTechnicians[_selected],
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          stepHeading('Available Technicians',
              '${widget.service} · ${widget.location}'),
          const SizedBox(height: 14),
          stepInfo('Nearby technicians available for emergency assistance.'),
          const SizedBox(height: 12),
          for (var i = 0; i < _emergencyTechnicians.length; i++)
            GestureDetector(
              onTap: () => setState(() => _selected = i),
              child: Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: i == _selected
                        ? AppColors.primary
                        : AppColors.border,
                    width: i == _selected ? 1.6 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(child: Icon(Icons.person)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(_emergencyTechnicians[i],
                              style: const TextStyle(
                                  fontWeight: FontWeight.bold)),
                          Text('Verified Technician · ★ 4.9 · ${2 + i * 3} min away'),
                        ],
                      ),
                    ),
                    Text(
                      i == _selected ? 'Selected' : 'Select',
                      style: TextStyle(
                        color: i == _selected
                            ? AppColors.primary
                            : AppColors.textSecondary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// تأكيد الفني (نفس ستايل Confirm Technician الموجودة) ثم الكونفيرميشن.
class EmergencyConfirmTechnicianPage extends StatelessWidget {
  final String service;
  final String description;
  final String location;
  final String technician;

  const EmergencyConfirmTechnicianPage({
    super.key,
    required this.service,
    required this.description,
    required this.location,
    required this.technician,
  });

  void _confirm(BuildContext context) {
    final request = TrackedRequest(
      id: TrackedRequest.nextId(),
      service: service,
      description: description,
      location: location,
      technician: technician,
      kind: RequestKind.emergency,
    );
    requestsStore.add(request);
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ConfirmationPage(request: request)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return _EmergencyStepScaffold(
      title: 'Confirm Technician',
      buttonLabel: 'Confirm Emergency Request',
      buttonColor: AppColors.red,
      onPressed: () => _confirm(context),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            stepHeading('Confirm Technician', 'Review your selected technician.'),
            const SizedBox(height: 22),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(technician),
              subtitle: const Text('Verified Technician · ★ 4.9'),
            ),
            const SizedBox(height: 16),
            stepCard([
              stepRow('Service', service),
              stepRow('Description',
                  description.isEmpty ? 'Not provided' : description),
              stepRow('Location', location),
              stepRow('Technician', technician),
            ]),
            const SizedBox(height: 14),
            stepInfo(
                'Demo request — no assistance is dispatched. If you are in danger, contact local emergency services.'),
          ],
        ),
      ),
    );
  }
}

class _EmergencyStepScaffold extends StatelessWidget {
  final String title;
  final String buttonLabel;
  final Color buttonColor;
  final VoidCallback onPressed;
  final Widget child;

  const _EmergencyStepScaffold({
    required this.title,
    required this.buttonLabel,
    required this.onPressed,
    required this.child,
    this.buttonColor = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          title,
          style: const TextStyle(
              color: AppColors.textPrimary, fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: child),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: buttonColor,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: onPressed,
                  child: Text(buttonLabel),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
