import 'package:flutter/material.dart';
import 'package:fixly_app/theme/adminTheme.dart';

class FixlyBrandMark extends StatelessWidget {
  final String logoAssetPath;
  final double maxWidth;

  const FixlyBrandMark({
    super.key,
    this.logoAssetPath = 'assets/images/fixly_logo.png',
    this.maxWidth = AppThemeConstants.logoMaxWidth,
  });

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Image.asset(
        logoAssetPath,
        fit: BoxFit.contain,

        errorBuilder: (context, error, stackTrace) {
          return const _FixlyFallbackMark();
        },
      ),
    );
  }
}

class _FixlyFallbackMark extends StatelessWidget {
  const _FixlyFallbackMark();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        RichText(
          text: const TextSpan(
            style: TextStyle(
              fontSize: 44,
              fontWeight: FontWeight.w800,
              letterSpacing: -1.0,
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
        const SizedBox(height: AppThemeConstants.spacingSmall),
        const Text(
          'Trusted repairs at a tap',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppThemeConstants.taglineNavy,
          ),
        ),
      ],
    );
  }
}