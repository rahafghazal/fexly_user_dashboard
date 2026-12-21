import 'package:fixly_app/screens/companyDash/company_data.dart';
import 'package:fixly_app/screens/companyDash/c_order_details.dart';
import 'package:fixly_app/screens/companyDash/c_widgets.dart';
import 'package:fixly_app/screens/userDash/home_screens/trackRequest.dart';
import 'package:fixly_app/screens/userDash/home_screens/trackingPage.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:flutter/material.dart';

/// تبويب Orders: كل طلبات المتجر مع فلترة حسب المرحلة.
class CompanyOrdersTab extends StatefulWidget {
  const CompanyOrdersTab({super.key});

  @override
  State<CompanyOrdersTab> createState() => _CompanyOrdersTabState();
}

class _CompanyOrdersTabState extends State<CompanyOrdersTab> {
  // 0 = الكل، 1 = بانتظار الموافقة، 2 = Preparing، 3 = On the way، 4 = Delivered
  int _filter = 0;

  static const _filters = [
    'All',
    'To approve',
    'Preparing',
    'On the way',
    'Delivered',
  ];

  bool _matches(TrackedRequest o, int f) =>
      f == 0 || (f == 1 ? o.step <= 1 : o.step == f);

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: requestsStore,
      builder: (context, _) {
        final all = requestsStore.requests.where((r) => r.isStore).toList();
        final orders = all.where((o) => _matches(o, _filter)).toList();

        return Column(
          children: [
            const CompanyHeader(title: 'Orders'),
            SizedBox(
              height: 56,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(
                    horizontal: AppThemeConstants.horizontalPadding,
                    vertical: 10),
                itemCount: _filters.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, i) {
                  final count = all.where((o) => _matches(o, i)).length;
                  final selected = _filter == i;
                  return ChoiceChip(
                    label: Text('${_filters[i]} ($count)'),
                    selected: selected,
                    selectedColor: kCompanyBlue,
                    labelStyle: TextStyle(
                      color:
                          selected ? Colors.white : AppThemeConstants.navyBlue,
                      fontWeight: FontWeight.w600,
                      fontSize: 12,
                    ),
                    onSelected: (_) => setState(() => _filter = i),
                  );
                },
              ),
            ),
            Expanded(
              child: orders.isEmpty
                  ? Center(
                      child: Text(
                        all.isEmpty
                            ? 'No orders yet.'
                            : 'No orders in "${_filters[_filter]}".',
                        style: const TextStyle(
                            color: AppThemeConstants.subtitleGrey),
                      ),
                    )
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(
                        AppThemeConstants.horizontalPadding,
                        4,
                        AppThemeConstants.horizontalPadding,
                        24,
                      ),
                      children: [
                        for (final o in orders) _OrderCard(order: o),
                      ],
                    ),
            ),
          ],
        );
      },
    );
  }
}

class _OrderCard extends StatelessWidget {
  final TrackedRequest order;
  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    final o = order;
    final action = orderNextAction(o);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => CompanyOrderDetailsPage(order: o)),
        ),
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: companyCardDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      '#${o.id}',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppThemeConstants.navyBlue,
                      ),
                    ),
                  ),
                  OrderStatusChip(order: o),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                formatDateTime(o.createdAt),
                style: const TextStyle(
                    fontSize: 11, color: AppThemeConstants.subtitleGrey),
              ),
              const SizedBox(height: 8),
              Text(
                o.description,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                    fontSize: 12.5, color: AppThemeConstants.navyBlue),
              ),
              const SizedBox(height: 6),
              Text(
                'Total: ${o.amount}',
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: AppThemeConstants.navyBlue,
                ),
              ),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            TrackingPage(request: o, editable: true),
                      ),
                    ),
                    icon: const Icon(Icons.local_shipping_outlined, size: 16),
                    label: const Text('Track'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: kCompanyBlue,
                      side: const BorderSide(color: kCompanyBlue),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                  if (action != null) ...[
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () => advanceOrder(context, o),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF20A56B),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: Text(action),
                    ),
                  ],
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
