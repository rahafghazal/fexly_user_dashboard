import 'package:flutter/material.dart';
import 'package:fixly_app/screens/companyDash/company_data.dart' show companyProfile, formatDateTime;
import 'package:fixly_app/screens/userDash/home_screens/trackRequest.dart';
import 'package:fixly_app/screens/userDash/profile/profile_page.dart' show userProfile;
import 'package:fixly_app/screens/userDash/store/products.dart';
import 'package:fixly_app/theme/adminTheme.dart';
import 'package:fixly_app/screens/adminDash/order_details_page.dart';

class StoreOrdersPage extends StatefulWidget {
  const StoreOrdersPage({super.key});

  @override
  State<StoreOrdersPage> createState() => _StoreOrdersPageState();
}

class _StoreOrdersPageState extends State<StoreOrdersPage> {
  String _selectedFilter = 'All';

  static const List<String> _filters = [
    'All',
    'Pending',
    'Processing',
    'Shipped',
    'Delivered',
  ];

  final List<_StoreOrderItem> _demoOrders = const [
    _StoreOrderItem(
      code: 'ORD-3311',
      customerName: 'Lina Khalil',
      storeName: 'Home Maintenance Store',
      date: '2026-11-04',
      totalPrice: '15.25 JOD',
      status: 'Pending',
      phone: '+962 79 123 4567',
      deliveryAddress: 'Khalda, Amman, Jordan',
      products: [
        OrderedProductDetailItem(
          name: 'LED Bulb Pack (4x)',
          quantity: 2,
          price: '13.00 JOD',
        ),
        OrderedProductDetailItem(
          name: 'Teflon Tape Set',
          quantity: 1,
          price: '2.25 JOD',
        ),
      ],
    ),
    _StoreOrderItem(
      code: 'ORD-3310',
      customerName: 'Faris Nimri',
      storeName: 'Car Store',
      date: '2026-11-04',
      totalPrice: '65.00 JOD',
      status: 'Processing',
      phone: '+962 79 555 2190',
      deliveryAddress: 'Abdoun, Amman, Jordan',
      products: [
        OrderedProductDetailItem(
          name: 'Engine Oil 5W-30 (4L)',
          quantity: 1,
          price: '42.00 JOD',
        ),
        OrderedProductDetailItem(
          name: 'Air Filter Assembly',
          quantity: 1,
          price: '23.00 JOD',
        ),
      ],
    ),
    _StoreOrderItem(
      code: 'ORD-3308',
      customerName: 'Dana Shami',
      storeName: 'Car Store',
      date: '2026-10-29',
      totalPrice: '24.00 JOD',
      status: 'Delivered',
      phone: '+962 78 812 3340',
      deliveryAddress: 'Sweileh, Amman, Jordan',
      products: [
        OrderedProductDetailItem(
          name: 'Wiper Blade Pair',
          quantity: 1,
          price: '14.00 JOD',
        ),
        OrderedProductDetailItem(
          name: 'Windshield Washer Fluid',
          quantity: 2,
          price: '10.00 JOD',
        ),
      ],
    ),
  ];

  /// طلبات اليوزر من المتجر + البيانات التجريبية.
  List<_StoreOrderItem> get _orders => [
        for (final r in requestsStore.requests)
          if (r.isStore) _fromUser(r),
        ..._demoOrders,
      ];

  _StoreOrderItem _fromUser(TrackedRequest r) => _StoreOrderItem(
        code: r.id,
        customerName: userProfile.name,
        storeName: companyProfile.name,
        date: formatDateTime(r.createdAt),
        totalPrice: r.amount,
        status: switch (r.step) {
          <= 1 => 'Pending',
          2 => 'Processing',
          3 => 'Shipped',
          _ => 'Delivered',
        },
        phone: userProfile.phone,
        deliveryAddress: r.location,
        products: [
          for (final p in storeData.items)
            if (r.items[p.id] case final quantity?)
              OrderedProductDetailItem(
                name: p.name,
                quantity: quantity,
                price: '${(p.price * quantity).toStringAsFixed(2)} JOD',
              ),
        ],
      );

  void _openOrderDetails(_StoreOrderItem order) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => OrderDetailsPage(
          order: StoreOrderDetailData(
            code: order.code,
            customerName: order.customerName,
            status: order.status,
            phone: order.phone,
            shopName: order.storeName,
            deliveryAddress: order.deliveryAddress,
            products: order.products,
            totalPrice: order.totalPrice,
          ),
        ),
      ),
    );
  }

  Color _statusColor(String status) {
    switch (status) {
      case 'Delivered':
        return const Color(0xFF16A34A);
      case 'Processing':
      case 'Shipped':
        return AppThemeConstants.royalBlue;
      case 'Pending':
      default:
        return AppThemeConstants.vibrantOrange;
    }
  }

  @override
  Widget build(BuildContext context) {
    final visibleOrders = _selectedFilter == 'All'
        ? _orders
        : _orders.where((order) => order.status == _selectedFilter).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      body: Column(
        children: [
          // الهيدر العلوي
          Container(
            width: double.infinity,
            color: AppThemeConstants.backgroundWhite,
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
                          size: 22,
                          color: AppThemeConstants.navyBlue,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Store Orders',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: AppThemeConstants.navyBlue,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          //  قائمة الطلبات
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppThemeConstants.horizontalPadding,
                14,
                AppThemeConstants.horizontalPadding,
                22,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _filters.map((filter) {
                      final isSelected = _selectedFilter == filter;
                      return InkWell(
                        onTap: () => setState(() => _selectedFilter = filter),
                        borderRadius: BorderRadius.circular(18),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: AppThemeConstants.backgroundWhite,
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: isSelected
                                  ? AppThemeConstants.royalBlue
                                  : AppThemeConstants.navyBlue
                                      .withValues(alpha: 0.55),
                              width: isSelected ? 1.3 : 1,
                            ),
                          ),
                          child: Text(
                            filter,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: isSelected
                                  ? AppThemeConstants.royalBlue
                                  : AppThemeConstants.navyBlue,
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 16),

                  // بطاقات طلبات المتجر
                  if (visibleOrders.isEmpty)
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: AppThemeConstants.backgroundWhite,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Center(
                        child: Text(
                          'No store orders in this status',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppThemeConstants.subtitleGrey,
                          ),
                        ),
                      ),
                    )
                  else
                    ...visibleOrders.map((order) {
                      final badgeColor = _statusColor(order.status);
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 14),
                        child: InkWell(
                          onTap: () => _openOrderDetails(order),
                          borderRadius: BorderRadius.circular(14),
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                            decoration: BoxDecoration(
                              color: AppThemeConstants.backgroundWhite,
                              borderRadius: BorderRadius.circular(14),
                              boxShadow: const [
                                BoxShadow(
                                  color: AppThemeConstants.shadowColor,
                                  blurRadius: 8,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            order.code,
                                            style: const TextStyle(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                              color: AppThemeConstants.royalBlue,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            order.customerName,
                                            style: const TextStyle(
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w700,
                                              color: AppThemeConstants.navyBlue,
                                            ),
                                          ),
                                          const SizedBox(height: 2),
                                          Text(
                                            order.storeName,
                                            style: const TextStyle(
                                              fontSize: 11.5,
                                              color:
                                                  AppThemeConstants.subtitleGrey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppThemeConstants.backgroundWhite,
                                        borderRadius: BorderRadius.circular(14),
                                        border: Border.all(
                                          color: badgeColor,
                                          width: 1,
                                        ),
                                      ),
                                      child: Text(
                                        order.status,
                                        style: TextStyle(
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w600,
                                          color: badgeColor,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      children: [
                                        const Icon(
                                          Icons.calendar_today_outlined,
                                          size: 14,
                                          color: AppThemeConstants.subtitleGrey,
                                        ),
                                        const SizedBox(width: 6),
                                        Text(
                                          order.date,
                                          style: const TextStyle(
                                            fontSize: 11.5,
                                            color:
                                                AppThemeConstants.subtitleGrey,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      order.totalPrice,
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w700,
                                        color: AppThemeConstants.royalBlue,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StoreOrderItem {
  final String code;
  final String customerName;
  final String storeName;
  final String date;
  final String totalPrice;
  final String status;
  final String phone;
  final String deliveryAddress;
  final List<OrderedProductDetailItem> products;

  const _StoreOrderItem({
    required this.code,
    required this.customerName,
    required this.storeName,
    required this.date,
    required this.totalPrice,
    required this.status,
    required this.phone,
    required this.deliveryAddress,
    required this.products,
  });
}