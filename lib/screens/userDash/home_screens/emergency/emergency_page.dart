import 'package:flutter/material.dart';
import 'package:fixly_app/theme/theme.dart';
import 'package:fixly_app/screens/userDash/home_screens/emergency/technicians.dart';


const List<String> emergencyServiceTypes = [
  'Tire Repair',
  'Battery Jump Start',
  'Towing',
  'Fuel Delivery',
  'Lockout Assistance',
  'Engine Trouble',
];

class EmergencyPage extends StatefulWidget {
  const EmergencyPage({super.key});

  @override
  State<EmergencyPage> createState() => _EmergencyPageState();
}

class _EmergencyPageState extends State<EmergencyPage> {
  String _serviceType = emergencyServiceTypes.first;
  final _description = TextEditingController();
  final _location = TextEditingController(text: 'Khalda, Amman, Jordan');

  @override
  void dispose() {
    _description.dispose();
    _location.dispose();
    super.dispose();
  }

  void _findAssistance() {
    final location = _location.text.trim();
    if (location.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your location.')),
      );
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EmergencyTechniciansPage(
          service: _serviceType,
          description: _description.text.trim(),
          location: location,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.textPrimary,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Emergency Roadside Assistance',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Get urgent help from nearby available technicians.',
                style: TextStyle(fontSize: 12, color: AppColors.textSecondary),
              ),
              const SizedBox(height: 22),

              const _FieldLabel('Emergency service type'),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: _boxDecoration(),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: _serviceType,
                    isExpanded: true,
                    borderRadius: BorderRadius.circular(14),
                    dropdownColor: Colors.white,
                    icon: const Icon(Icons.keyboard_arrow_down_rounded,
                        color: AppColors.textPrimary),
                    style: const TextStyle(
                        fontSize: 13, color: AppColors.textPrimary),
                    items: emergencyServiceTypes
                        .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _serviceType = v);
                    },
                  ),
                ),
              ),
              const SizedBox(height: 20),

              const _FieldLabel('Problem description'),
              const SizedBox(height: 8),
              TextField(
                controller: _description,
                maxLines: 5,
                style: const TextStyle(
                    fontSize: 13, color: AppColors.textPrimary),
                decoration: _inputDecoration(),
              ),
              const SizedBox(height: 16),

              const _MapPreview(),
              const SizedBox(height: 16),

              const _FieldLabel('Location'),
              const SizedBox(height: 8),
              TextField(
                controller: _location,
                style: const TextStyle(
                    fontSize: 13, color: AppColors.textPrimary),
                decoration: _inputDecoration(
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14, vertical: 16),
                ),
              ),
              const SizedBox(height: 16),

              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.lightBlue,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.info_outline,
                        size: 16, color: AppColors.textSecondary),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Demo roadside request — no assistance is dispatched. '
                        'If you are in danger, contact local emergency services.',
                        style: TextStyle(
                            fontSize: 11,
                            height: 1.4,
                            color: AppColors.textSecondary),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.red,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: _findAssistance,
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Find Nearby Assistance',
                          style: TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w700)),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward_rounded, size: 18),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

BoxDecoration _boxDecoration() => BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: AppColors.border),
    );

InputDecoration _inputDecoration({EdgeInsetsGeometry? contentPadding}) {
  OutlineInputBorder border() => OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: AppColors.border),
      );
  return InputDecoration(
    filled: true,
    fillColor: Colors.white,
    contentPadding: contentPadding ?? const EdgeInsets.all(14),
    border: border(),
    enabledBorder: border(),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(14),
      borderSide: const BorderSide(color: AppColors.primary),
    ),
  );
}

class _FieldLabel extends StatelessWidget {
  final String text;
  const _FieldLabel(this.text);

  @override
  Widget build(BuildContext context) => Text(
        text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w800,
          color: AppColors.textPrimary,
        ),
      );
}

/// خريطة تجريبية (demo) مرسومة بالكود — بدون أي package إضافي.
class _MapPreview extends StatelessWidget {
  const _MapPreview();

  @override
  Widget build(BuildContext context) {
    const labelStyle = TextStyle(fontSize: 9, color: AppColors.textSecondary);
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        height: 180,
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Stack(
          children: [
            Positioned.fill(child: CustomPaint(painter: _MapPainter())),
            const Positioned(left: 22, top: 22, child: Text('Khalda', style: labelStyle)),
            const Positioned(right: 18, top: 14, child: Text('Demo', style: labelStyle)),
            const Positioned(right: 20, bottom: 36, child: Text('Amman', style: labelStyle)),
            const Positioned(left: 14, bottom: 12, child: Text('Wasfi Al Tal Street', style: labelStyle)),
            const Center(
              child: Padding(
                padding: EdgeInsets.only(bottom: 30),
                child: Icon(Icons.location_on,
                    size: 44, color: AppColors.primary),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = const Color(0xFFE6EEFC),
    );
    final road = Paint()
      ..color = Colors.white
      ..strokeCap = StrokeCap.butt
      ..style = PaintingStyle.stroke;

    void line(Offset a, Offset b, double w) {
      road.strokeWidth = w;
      canvas.drawLine(a, b, road);
    }

    final w = size.width, h = size.height;
    line(Offset(w * 0.30, -10), Offset(w * 0.50, h + 10), 26);
    line(Offset(-10, h * 0.28), Offset(w + 10, h * 0.62), 24);
    line(Offset(w * 0.62, h * 0.55), Offset(w + 10, h + 10), 20);
    line(Offset(-10, h * 0.85), Offset(w * 0.45, h * 0.62), 10);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
