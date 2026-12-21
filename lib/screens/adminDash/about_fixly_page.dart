import 'package:flutter/material.dart';
import 'package:fixly_app/theme/adminTheme.dart';

class AboutFixlyPage extends StatelessWidget {
  const AboutFixlyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: Column(
        children: [
          // الهيدر العلوي
          Container(
            width: double.infinity,
            decoration: const BoxDecoration(
              color: AppThemeConstants.backgroundWhite,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(18),
                bottomRight: Radius.circular(18),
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
                  children: [
                    InkWell(
                      onTap: () => Navigator.of(context).pop(),
                      borderRadius: BorderRadius.circular(20),
                      child: const Padding(
                        padding: EdgeInsets.all(4),
                        child: Icon(
                          Icons.arrow_back,
                          size: 20,
                          color: AppThemeConstants.navyBlue,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'About Fixly',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: AppThemeConstants.navyBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // بطاقة التعريف بالتطبيق
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppThemeConstants.horizontalPadding,
                22,
                AppThemeConstants.horizontalPadding,
                24,
              ),
              child: Container(
                constraints: const BoxConstraints(minHeight: 540),
                padding: const EdgeInsets.fromLTRB(22, 48, 22, 48),
                decoration: BoxDecoration(
                  color: AppThemeConstants.backgroundWhite,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: AppThemeConstants.royalBlue.withValues(alpha: 0.65),
                    width: 1,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // شعار Fixly (مع دعم صورة Asset إن وُجدت والعودة لشعار مرسوم بـ Flutter كبديل آمن)
                    const _FixlyBrandMark(),
                    const SizedBox(height: 24),
                    const Text(
                      'Fixly connects customers in Jordan\n'
                      'with verified technicians for home\n'
                      'and automotive maintenance,\n'
                      'including emergency roadside\n'
                      'assistance and a maintenance\n'
                      'store',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13.5,
                        height: 1.45,
                        fontWeight: FontWeight.w500,
                        color: AppThemeConstants.navyBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FixlyBrandMark extends StatelessWidget {
  const _FixlyBrandMark();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // أيقونة المنزل والسيارة والأدوات
        SizedBox(
          width: 128,
          height: 82,
          child: CustomPaint(
            painter: _FixlyLogoPainter(),
          ),
        ),
        const SizedBox(height: 4),
        RichText(
          text: const TextSpan(
            style: TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.5,
              height: 1.0,
            ),
            children: [
              TextSpan(
                text: 'Fix',
                style: TextStyle(color: AppThemeConstants.navyBlue),
              ),
              TextSpan(
                text: 'ly',
                style: TextStyle(color: AppThemeConstants.vibrantOrange),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 24,
              height: 1.5,
              color: AppThemeConstants.vibrantOrange,
            ),
            const SizedBox(width: 6),
            const Text(
              'أي عطل .. والحل قريب',
              style: TextStyle(
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
                color: AppThemeConstants.vibrantOrange,
              ),
            ),
            const SizedBox(width: 6),
            Container(
              width: 24,
              height: 1.5,
              color: AppThemeConstants.vibrantOrange,
            ),
          ],
        ),
      ],
    );
  }
}

class _FixlyLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final navyPaint = Paint()
      ..color = AppThemeConstants.navyBlue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final navyFill = Paint()
      ..color = AppThemeConstants.navyBlue
      ..style = PaintingStyle.fill;

    final orangePaint = Paint()
      ..color = AppThemeConstants.vibrantOrange
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..strokeCap = StrokeCap.round;

    final orangeFill = Paint()
      ..color = AppThemeConstants.vibrantOrange
      ..style = PaintingStyle.fill;

    // سقف المنزل على اليسار
    final roofPath = Path()
      ..moveTo(14, 34)
      ..lineTo(44, 10)
      ..lineTo(74, 34);
    canvas.drawPath(roofPath, navyPaint);

    // قوس برتقالي يحيط بالجانب الأيمن
    canvas.drawArc(
      Rect.fromLTWH(26, 8, 86, 68),
      -1.15,
      2.3,
      false,
      orangePaint,
    );

    // مفتاح ربط صغير داخل المنزل
    canvas.drawLine(const Offset(33, 38), const Offset(33, 62), navyPaint);
    canvas.drawCircle(const Offset(33, 36), 4.5, navyPaint);

    // مفك برتقالي في المنتصف
    canvas.drawLine(const Offset(47, 42), const Offset(47, 62), orangePaint);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(44, 30, 6, 12),
        const Radius.circular(2),
      ),
      orangeFill,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(62, 42, 34, 18),
        const Radius.circular(6),
      ),
      navyFill,
    );
    final whitePaint = Paint()
      ..color = AppThemeConstants.backgroundWhite
      ..style = PaintingStyle.fill;
    canvas.drawCircle(const Offset(69, 52), 2.8, whitePaint);
    canvas.drawCircle(const Offset(89, 52), 2.8, whitePaint);
    canvas.drawRect(const Rect.fromLTWH(75, 51, 9, 3), whitePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}