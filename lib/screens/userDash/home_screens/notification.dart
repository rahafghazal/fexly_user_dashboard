
import 'package:flutter/material.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {

  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text(
                "Notification page",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                ),
              ),

              const SizedBox(height: 30),
              // First Notification
              notificationItem(
                icon: Icons.shopping_cart_outlined,
                color: Colors.blue,
                background: const Color(0xffDCE9FF),
                title: "Store Order",
                message: "Your order number #ORD-1052. is out for delivery",
                time: "10 min ago",
              ),

              const SizedBox(height: 15),

              // Second Notification
              notificationItem(
                icon: Icons.inventory_2_outlined,
                color: Colors.teal,
                background: const Color(0xffDDF5EE),
                title: "Order Completed",
                message: "Order #ORD-1048 has been completed.",
                time: "1 hour ago",
              ),

              const SizedBox(height: 15),

              // Third Notification
              notificationItem(
                icon: Icons.inventory_2_outlined,
                color: Colors.red,
                background: const Color(0xffFFE1E3),
                title: "Out of Stock Alert",
                message: 'Product "Car Battery" is out of stock.',
                time: "Yesterday",
              ),

            ],
          ),
        ),
      ),
    );
  }

  // Notification Item
  Widget notificationItem({
    required IconData icon,
    required Color color,
    required Color background,
    required String title,
    required String message,
    required String time,
  }) {

    return Container(
      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),

      child: Row(
        children: [

          // Icon
          Container(
            width: 45,
            height: 45,

            decoration: BoxDecoration(
              color: background,
              shape: BoxShape.circle,
            ),

            child: Icon(
              icon,
              color: color,
              size: 27,
            ),
          ),

          const SizedBox(width: 12),

          // Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [

                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          color: Color(0xff193653),
                        ),
                      ),
                    ),

                    Text(
                      time,
                      style: const TextStyle(
                        fontSize: 10,
                        color: Colors.grey,
                      ),
                    ),

                  ],
                ),

                const SizedBox(height: 5),

                Text(
                  message,
                  style: const TextStyle(
                    fontSize: 11,
                    color: Color(0xff555555),
                  ),
                ),

              ],
            ),
          ),

        ],
      ),
    );
  }
}
