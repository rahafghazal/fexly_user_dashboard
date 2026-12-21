import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:fixly_app/theme/adminTheme.dart';

class MaintenanceIllustration extends StatelessWidget {
  final String assetPath;
  final double height;

  const MaintenanceIllustration({
    super.key,
    this.assetPath = 'assets/images/maintenance_hero.png',
    this.height = AppThemeConstants.illustrationHeight,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: double.infinity,
      child: Image.asset(
        assetPath,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return CustomPaint(
            painter: _MaintenanceScenePainter(),
          );
        },
      ),
    );
  }
}

class _MaintenanceScenePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2 + 8);
    final radius = math.min(size.width, size.height) * 0.42;

    final bgCirclePaint = Paint()..color = AppThemeConstants.softBlueCircle;
    canvas.drawCircle(center, radius, bgCirclePaint);

    canvas.drawCircle(
      Offset(center.dx - radius * 0.92, center.dy - radius * 0.65),
      6,
      Paint()..color = AppThemeConstants.vibrantOrange,
    );
    canvas.drawCircle(
      Offset(center.dx - radius * 0.72, center.dy + radius * 0.78),
      5,
      Paint()..color = AppThemeConstants.vibrantOrange,
    );
    canvas.drawCircle(
      Offset(center.dx + radius * 0.88, center.dy + radius * 0.15),
      6,
      Paint()..color = AppThemeConstants.royalBlue,
    );

    final houseWidth = radius * 0.95;
    final houseHeight = radius * 0.82;
    final houseLeft = center.dx - radius * 0.72;
    final houseTop = center.dy - houseHeight * 0.55;

    final wallRect = Rect.fromLTWH(
      houseLeft,
      houseTop + houseHeight * 0.35,
      houseWidth,
      houseHeight * 0.65,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(wallRect, const Radius.circular(8)),
      Paint()..color = AppThemeConstants.backgroundWhite,
    );

    final roofPath = Path()
      ..moveTo(houseLeft - 10, houseTop + houseHeight * 0.40)
      ..lineTo(houseLeft + houseWidth / 2, houseTop - 4)
      ..lineTo(houseLeft + houseWidth + 10, houseTop + houseHeight * 0.40)
      ..close();
    canvas.drawPath(
      roofPath,
      Paint()
        ..color = AppThemeConstants.royalBlue
        ..style = PaintingStyle.stroke
        ..strokeWidth = 9
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );

    final doorRect = Rect.fromLTWH(
      houseLeft + houseWidth * 0.16,
      houseTop + houseHeight * 0.62,
      houseWidth * 0.22,
      houseHeight * 0.38,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(doorRect, const Radius.circular(4)),
      Paint()..color = AppThemeConstants.royalBlue,
    );

    final winSize = houseWidth * 0.17;
    for (final xOffset in [0.16, 0.62]) {
      final winRect = Rect.fromLTWH(
        houseLeft + houseWidth * xOffset,
        houseTop + houseHeight * 0.44,
        winSize,
        winSize,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(winRect, const Radius.circular(3)),
        Paint()..color = AppThemeConstants.vibrantOrange,
      );
    }

    final carWidth = radius * 1.05;
    final carHeight = radius * 0.48;
    final carLeft = center.dx + radius * 0.02;
    final carTop = center.dy + radius * 0.22;

    final carBody = Rect.fromLTWH(
      carLeft,
      carTop + carHeight * 0.35,
      carWidth,
      carHeight * 0.50,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(carBody, const Radius.circular(12)),
      Paint()..color = AppThemeConstants.royalBlue,
    );

    final carCabin = Rect.fromLTWH(
      carLeft + carWidth * 0.18,
      carTop,
      carWidth * 0.58,
      carHeight * 0.42,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(carCabin, const Radius.circular(10)),
      Paint()..color = AppThemeConstants.navyBlue,
    );

    final wheelRadius = carHeight * 0.22;
    final wheelY = carTop + carHeight * 0.85;
    canvas.drawCircle(
      Offset(carLeft + carWidth * 0.24, wheelY),
      wheelRadius,
      Paint()..color = AppThemeConstants.navyBlue,
    );
    canvas.drawCircle(
      Offset(carLeft + carWidth * 0.76, wheelY),
      wheelRadius,
      Paint()..color = AppThemeConstants.navyBlue,
    );

    canvas.save();
    canvas.translate(center.dx + radius * 0.68, center.dy - radius * 0.55);
    canvas.rotate(-math.pi / 4);
    final wrenchPaint = Paint()..color = AppThemeConstants.vibrantOrange;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-6, -24, 12, 48),
        const Radius.circular(6),
      ),
      wrenchPaint,
    );
    canvas.drawCircle(const Offset(0, -24), 12, wrenchPaint);
    canvas.drawCircle(const Offset(0, 24), 12, wrenchPaint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}