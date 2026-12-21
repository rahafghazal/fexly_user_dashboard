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
                    Image.asset('images/Logo.png',width: 250,height: 250,),
                    SizedBox(height: 24),
                    Text(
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

