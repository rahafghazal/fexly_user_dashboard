import 'package:fixly_app/screens/companyDash/company_data.dart';
import 'package:fixly_app/screens/companyDash/c_widgets.dart';
import 'package:fixly_app/screens/userDash/home_screens/trackRequest.dart';
import 'package:fixly_app/screens/userDash/home_screens/trackingPage.dart';
import 'package:fixly_app/screens/userDash/profile/profile_page.dart';
import 'package:fixly_app/screens/userDash/store/products.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:flutter/material.dart';

/// تفاصيل الطلب: مين طلبه، متى، شو المنتجات، المجموع، والحالة.
class CompanyOrderDetailsPage extends StatelessWidget {
  final TrackedRequest order;
  const CompanyOrderDetailsPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Listenable.merge([requestsStore, userProfile]),
      builder: (context, _) => _page(context),
    );
  }

  Widget _page(BuildContext context) {
    final o = order;
    final action = orderNextAction(o);

    // سطور المنتجات: المنتج × الكمية
    final lines = <Widget>[];
    o.items.forEach((id, qty) {
      final matches = storeData.items.where((p) => p.id == id);
      final product = matches.isEmpty ? null : matches.first;
      final name = product?.name ?? 'Item $id';
      final subtotal =
          product == null ? null : (product.price * qty).toStringAsFixed(2);
      lines.add(Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFEAF1FF),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(product?.icon ?? Icons.inventory_2_outlined,
                  size: 18, color: kCompanyBlue),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text('$name × $qty',
                  style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppThemeConstants.navyBlue)),
            ),
            if (subtotal != null)
              Text('$subtotal $kCurrency',
                  style: const TextStyle(
                      fontSize: 12, color: AppThemeConstants.subtitleGrey)),
          ],
        ),
      ));
    });
    if (lines.isEmpty) {
      lines.add(Text(o.description,
          style: const TextStyle(
              fontSize: 13, color: AppThemeConstants.navyBlue)));
    }

    return Scaffold(
      backgroundColor: kCompanyBg,
      body: Column(
        children: [
          CompanyHeader(title: 'Order #${o.id}', showBack: true),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(
                AppThemeConstants.horizontalPadding,
                16,
                AppThemeConstants.horizontalPadding,
                24,
              ),
              children: [
                _Section(
                  title: 'Order',
                  trailing: OrderStatusChip(order: o),
                  children: [
                    _InfoRow('Order ID', '#${o.id}'),
                    _InfoRow('Placed on', formatDateTime(o.createdAt)),
                    _InfoRow('Total', o.amount),
                  ],
                ),
                const SizedBox(height: 14),
                _Section(
                  title: 'Customer',
                  children: [
                    // اسم ورقم صاحب الطلب (من حساب اليوزر بالتطبيق)
                    _InfoRow('Name', userProfile.name.trim()),
                    _InfoRow('Phone', userProfile.phone),
                    _InfoRow('Address', o.location),
                  ],
                ),
                const SizedBox(height: 14),
                _Section(title: 'Items', children: lines),
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                TrackingPage(request: o, editable: true),
                          ),
                        ),
                        icon: const Icon(Icons.local_shipping_outlined,
                            size: 18),
                        label: const Text('Track order'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: kCompanyBlue,
                          side: const BorderSide(color: kCompanyBlue),
                          minimumSize: const Size(0, 46),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                    if (action != null) ...[
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton(
                          onPressed: () => advanceOrder(context, o),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF20A56B),
                            foregroundColor: Colors.white,
                            elevation: 0,
                            minimumSize: const Size(0, 46),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                          child: Text(action),
                        ),
                      ),
                    ],
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final Widget? trailing;
  final List<Widget> children;
  const _Section({required this.title, this.trailing, required this.children});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: companyCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: AppThemeConstants.navyBlue,
                    )),
              ),
              if (trailing != null) trailing!,
            ],
          ),
          const SizedBox(height: 8),
          ...children,
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;
  const _InfoRow(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 82,
            child: Text(label,
                style: const TextStyle(
                    fontSize: 12, color: AppThemeConstants.subtitleGrey)),
          ),
          Expanded(
            child: Text(value,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppThemeConstants.navyBlue,
                )),
          ),
        ],
      ),
    );
  }
}
