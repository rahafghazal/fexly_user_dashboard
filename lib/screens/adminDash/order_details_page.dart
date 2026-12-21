import 'package:flutter/material.dart';
import 'package:fixly_app/theme/adminTheme.dart';

class OrderedProductDetailItem {
  final String name;
  final int quantity;
  final String price;

  const OrderedProductDetailItem({
    required this.name,
    required this.quantity,
    required this.price,
  });
}

class StoreOrderDetailData {
  final String code;
  final String customerName;
  final String status;
  final String phone;
  final String shopName;
  final String deliveryAddress;
  final List<OrderedProductDetailItem> products;
  final String totalPrice;

  const StoreOrderDetailData({
    required this.code,
    required this.customerName,
    required this.status,
    required this.phone,
    required this.shopName,
    required this.deliveryAddress,
    required this.products,
    required this.totalPrice,
  });
}

class OrderDetailsPage extends StatelessWidget {
  final StoreOrderDetailData order;

  const OrderDetailsPage({
    super.key,
    required this.order,
  });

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
    final badgeColor = _statusColor(order.status);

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
                      'Order Details',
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

          // محتوى تفاصيل الطلب
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppThemeConstants.horizontalPadding,
                16,
                AppThemeConstants.horizontalPadding,
                24,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // بطاقة رقم الطلب والعميل والحالة
                  Container(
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
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                order.code,
                                style: const TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: AppThemeConstants.royalBlue,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                order.customerName,
                                style: const TextStyle(
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w700,
                                  color: AppThemeConstants.navyBlue,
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
                  ),

                  const SizedBox(height: 16),

                  // بطاقة Customer Information
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 22),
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
                        const Text(
                          'Customer Information',
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: AppThemeConstants.navyBlue,
                          ),
                        ),
                        const SizedBox(height: 14),
                        _CustomerInfoTile(
                          icon: Icons.phone_in_talk_outlined,
                          title: 'Phone',
                          value: order.phone,
                        ),
                        const SizedBox(height: 14),
                        _CustomerInfoTile(
                          icon: Icons.storefront_outlined,
                          title: 'Shop Name',
                          value: order.shopName,
                        ),
                        const SizedBox(height: 14),
                        _CustomerInfoTile(
                          icon: Icons.location_on_outlined,
                          title: 'Delivery Address',
                          value: order.deliveryAddress,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // بطاقة Ordered Products
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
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
                        const Text(
                          'Ordered Products',
                          style: TextStyle(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: AppThemeConstants.navyBlue,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...order.products.map((product) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 10,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFE7EAEE),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.image_outlined,
                                    size: 28,
                                    color: AppThemeConstants.navyBlue,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      children: [
                                        Text(
                                          product.name,
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.w600,
                                            color: AppThemeConstants.navyBlue,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          'Quantity:${product.quantity}',
                                          textAlign: TextAlign.center,
                                          style: const TextStyle(
                                            fontSize: 10,
                                            color:
                                                AppThemeConstants.subtitleGrey,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    product.price,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.w700,
                                      color: AppThemeConstants.navyBlue,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        }),
                        const SizedBox(height: 2),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 11,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF8DA6EE),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                'Total',
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: AppThemeConstants.royalBlue,
                                ),
                              ),
                              Text(
                                order.totalPrice,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                  color: AppThemeConstants.royalBlue,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CustomerInfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _CustomerInfoTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 1),
          child: Icon(
            icon,
            size: 18,
            color: AppThemeConstants.royalBlue,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w600,
                  color: AppThemeConstants.royalBlue,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 11.5,
                  color: AppThemeConstants.subtitleGrey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}