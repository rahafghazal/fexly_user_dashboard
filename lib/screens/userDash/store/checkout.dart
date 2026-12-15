
import 'package:flutter/material.dart';
import 'package:fixly_app/theme/theme.dart';
import 'cart_controller.dart';
import 'store_widgets.dart';
import 'package:fixly_app/screens/userDash/home_screens/emergency/trackRequest.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {

  String paymentMethod = 'Cash on Delivery';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: ListenableBuilder(
          listenable: cart,
          builder: (context, _) {

            return Column(
              children: [

                // Header
                Container(
                  color: AppColors.surface,
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const RoundBackButton(),
                      const SizedBox(width: 12),
                      const Text(
                        'Checkout',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(16),
                    children: [

                      // Shipping Address
                      const Text(
                        'Shipping Address',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.location_on,
                              color: AppColors.orange,
                              size: 28,
                            ),
                            SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Home Address',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  'Amman, Jordan',
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      // Payment Method
                      const Text(
                        'Payment Method',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [

                            RadioListTile<String>(
                              title: const Text(
                                'Cash on Delivery',
                                style: TextStyle(fontSize: 13),
                              ),
                              value: 'Cash on Delivery',
                              groupValue: paymentMethod,
                              activeColor: AppColors.orange,
                              onChanged: (value) {
                                setState(() {
                                  paymentMethod = value!;
                                });
                              },
                            ),

                            RadioListTile<String>(
                              title: const Text(
                                'Credit Card',
                                style: TextStyle(fontSize: 13),
                              ),
                              value: 'Credit Card',
                              groupValue: paymentMethod,
                              activeColor: AppColors.orange,
                              onChanged: (value) {
                                setState(() {
                                  paymentMethod = value!;
                                });
                              },
                            ),

                          ],
                        ),
                      ),

                      const SizedBox(height: 25),

                      // Order Summary
                      const Text(
                        'Order Summary',
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: AppColors.primaryDark,
                        ),
                      ),

                      const SizedBox(height: 12),

                      Container(
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Column(
                          children: [

                            // Products from cart
                            ...cart.items.map((item) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 14),
                                child: Row(
                                  children: [

                                    Icon(
                                      item.product.icon,
                                      color: AppColors.primaryDark,
                                      size: 25,
                                    ),

                                    const SizedBox(width: 12),

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.product.name,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 13,
                                            ),
                                          ),
                                          Text(
                                            'Quantity: ${item.quantity}',
                                            style: const TextStyle(
                                              fontSize: 11,
                                              color: AppColors.textSecondary,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    Text(
                                      '${item.lineTotal.toStringAsFixed(2)} JD',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                  ],
                                ),
                              );
                            }),

                            const Divider(),

                            Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                              children: [
                                const Text('Total'),
                                Text(
                                  '${cart.totalPrice.toStringAsFixed(2)} JD',
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: AppColors.orange,
                                  ),
                                ),
                              ],
                            ),

                          ],
                        ),
                      ),

                    ],
                  ),
                ),

                // Place Order Button
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: cart.isEmpty
                          ? null
                          : () {
                              final count = cart.totalItems;
                              final names = cart.items
                                  .map((i) => i.product.name)
                                  .join(', ');
                              requestsStore.add(TrackedRequest(
                                id: TrackedRequest.nextId(),
                                service: 'Store Order',
                                description:
                                    '$count item${count == 1 ? '' : 's'}: $names',
                                amount:
                                    '${cart.totalPrice.toStringAsFixed(2)} JD',
                                location: 'Amman, Jordan',
                                kind: RequestKind.store,
                                items: {
                                  for (final i in cart.items)
                                    i.product.id: i.quantity
                                },
                              ));

                              showDialog(
                                context: context,
                                builder: (dialogContext) {
                                  return AlertDialog(
                                    title: const Text('Order Confirmed'),
                                    content: Text(
                                      'Your order has been placed successfully.\n'
                                      'Payment: $paymentMethod',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          cart.clear();
                                          Navigator.pop(dialogContext);
                                          Navigator.pop(context);
                                        },
                                        child: const Text('OK'),
                                      ),
                                    ],
                                  );
                                },
                              );

                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.orange,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                      ),
                      child: const Text(
                        'Place Order',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

              ],
            );
          },
        ),
      ),
    );
  }
}
