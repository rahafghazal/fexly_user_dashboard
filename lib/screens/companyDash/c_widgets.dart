import 'package:fixly_app/screens/userDash/home_screens/trackRequest.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:flutter/material.dart';

const Color kCompanyBg = Color(0xFFF5F7FB);
const Color kCompanyBlue = Color(0xFF1D4ED8);
const Color kCompanyRed = Color(0xFFE04848);

BoxDecoration companyCardDecoration([double radius = 16]) => BoxDecoration(
      color: AppThemeConstants.backgroundWhite,
      borderRadius: BorderRadius.circular(radius),
      boxShadow: const [
        BoxShadow(
          color: AppThemeConstants.shadowColor,
          blurRadius: 8,
          offset: Offset(0, 3),
        ),
      ],
    );

/// هيدر أبيض بزوايا سفلية دائرية (نفس روح هيدر صفحات الأدمن).
class CompanyHeader extends StatelessWidget {
  final String title;
  final bool showBack;
  final Widget? trailing;

  const CompanyHeader({
    super.key,
    required this.title,
    this.showBack = false,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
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
              if (showBack) ...[
                InkWell(
                  onTap: () => Navigator.of(context).pop(),
                  borderRadius: BorderRadius.circular(20),
                  child: const Padding(
                    padding: EdgeInsets.all(4),
                    child: Icon(Icons.arrow_back,
                        size: 20, color: AppThemeConstants.navyBlue),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: AppThemeConstants.navyBlue,
                  ),
                ),
              ),
              if (trailing != null) trailing!,
            ],
          ),
        ),
      ),
    );
  }
}

void companySnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      content: Text(message),
      duration: const Duration(seconds: 2),
    ));
}

// ---------- مساعدات الطلبات ----------

String orderStatusText(TrackedRequest r) => r.step <= 1 ? 'To approve' : r.status;

Color orderStatusColor(TrackedRequest r) => switch (r.step) {
      <= 1 => const Color(0xFFF59E0B),
      2 => kCompanyBlue,
      3 => const Color(0xFF7C3AED),
      _ => const Color(0xFF20A56B),
    };

/// اسم الإجراء التالي على الطلب (null إذا خلص).
String? orderNextAction(TrackedRequest r) => switch (r.step) {
      <= 1 => 'Approve',
      2 => 'Out for delivery',
      3 => 'Mark delivered',
      _ => null,
    };

void advanceOrder(BuildContext context, TrackedRequest r) {
  if (!requestsStore.advance(r)) {
    companySnack(context, 'Not enough stock for this order.');
  }
}

class OrderStatusChip extends StatelessWidget {
  final TrackedRequest order;
  const OrderStatusChip({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final color = orderStatusColor(order);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        orderStatusText(order),
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          color: color,
        ),
      ),
    );
  }
}
