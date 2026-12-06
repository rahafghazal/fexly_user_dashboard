
import 'package:fixly_app/theme/theme.dart';
import 'package:flutter/material.dart';

class RequestPage extends StatelessWidget {
  const RequestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Requests',style: TextStyle(fontWeight: FontWeight.bold
        ),),
        //backgroundColor: AppColors.orange,
        foregroundColor: AppColors.textPrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Current Requests',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),

          const SizedBox(height: 15),

          requestCard(
            'Plumbing',
            'Maintenance',
            'Technical: Ahmad',
            'Pending',
            Icons.build,
          ),

          requestCard(
            'Painting',
            'Maintenance',
            'Technical: Mohammed',
            'In Progress',
            Icons.computer,
          ),

          requestCard(
            'Keyboard Purchase',
            'Store Purchase',
            'Amount: 25 JOD',
            'Approved',
            Icons.shopping_cart,
          ),

          requestCard(
            'Office Supplies',
            'Store Purchase',
            'Amount: 40 JOD',
            'Pending',
            Icons.shopping_bag,
          ),
        ],
      ),
    );
  }

  Widget requestCard(
    String title,
    String type,
    String details,
    String status,
    IconData icon,
  ) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(type),
            Text(details),
            Text(
              status,
              style: TextStyle(
                color: status == 'Approved'
                    ? Colors.green
                    : AppColors.orange,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
