import 'package:fixly_app/screens/userDash/home_screens/home_page.dart';
import 'package:fixly_app/screens/userDash/home_screens/emergency/trackRequest.dart';
import 'package:fixly_app/screens/userDash/home_screens/emergency/trackingPage.dart';
import 'package:flutter/material.dart';
import 'package:fixly_app/theme/theme.dart';

class ConfirmationPage extends StatelessWidget {
  /// بيانات الطلب — لو موجودة بيظهر زر Track Request.
  final TrackedRequest? request;

  const ConfirmationPage({super.key, this.request});

  void _goHome(BuildContext context) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final req = request;
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Confirmation'),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.check_circle, color: AppColors.green, size: 64),
              const SizedBox(height: 22),
              const Text(
                'Request Submitted Successfully!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                req == null
                    ? 'Your maintenance request has been submitted.'
                    : 'Your request #${req.id} has been submitted.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              if (req != null) ...[
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () => Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => TrackingPage(request: req),
                      ),
                    ),
                    child: const Text('Track Request'),
                  ),
                ),
                const SizedBox(height: 10),
              ],
              TextButton(
                onPressed: () => _goHome(context),
                child: const Text('Back to Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
