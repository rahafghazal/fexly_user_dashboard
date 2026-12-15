import 'package:flutter/material.dart';

class VerificationStatusScreen extends StatelessWidget {
  final String status;
  final VoidCallback? onReupload;

  const VerificationStatusScreen({
    super.key,
    required this.status,
    this.onReupload,
  });

  @override
  Widget build(BuildContext context) {
    bool isVerified = status == 'Verified';
    bool isRejected = status == 'Rejected';

    Color accentColor = isVerified
        ? const Color(0xFF0E7A4A)
        : isRejected
            ? const Color(0xFFD93829)
            : const Color(0xFFD9822B);

    Color cardBgColor = isVerified
        ? const Color(0xFFEAF6F0)
        : isRejected
            ? const Color(0xFFFDECEC)
            : const Color(0xFFFFF6E8);

    IconData iconData = isVerified
        ? Icons.check
        : isRejected
            ? Icons.close
            : Icons.schedule;

    String titleText = isVerified
        ? 'Identity Verified'
        : isRejected
            ? 'Verification Rejected'
            : 'Verification Pending';

    String descriptionText = isVerified
        ? 'Your identity has been successfully verified by the Fixly administrator.'
        : isRejected
            ? 'Your verification document was rejected by the Fixly administrator. Please upload a clear photo of your ID or license again.'
            : 'Status: $status. Your verification document is being reviewed by the Fixly administrator.';

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back,
                        color: Color(0xFF18354F),
                        size: 20,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      'Verification Status',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF18354F),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
                decoration: BoxDecoration(
                  color: cardBgColor,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: accentColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        iconData,
                        color: Colors.white,
                        size: 26,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      titleText,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF18354F),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      descriptionText,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 12.5,
                        height: 1.4,
                        color: Color(0xFF2D3748),
                      ),
                    ),
                    if (isRejected && onReupload != null) ...[
                      const SizedBox(height: 18),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                          onReupload!();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: accentColor,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: const Text('Re-upload Document'),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}