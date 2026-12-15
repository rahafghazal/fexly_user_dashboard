
import 'package:fixly_app/theme/theme.dart';
import 'package:flutter/material.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Request History'),
        
        foregroundColor: AppColors.textPrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text(
            'Last 14 Days',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 15),

          historyCard(
            'Tire Repair',
            'Maintenance',
            'Technical: Ahmad',
            '01/12/2026',
            'Completed',
            Icons.build
          ),

          historyCard(
            'Mouse Purchase',
            'Store Purchase',
            'Amount: 10 JOD',
            '29/11/2026',
            'Approved',
            Icons.shopping_cart,
          ),

          historyCard(
            'Carpentry',
            'Maintenance',
            'Technical: Mohammed',
            '26/11/2026',
            'Completed',
            Icons.build,
          ),
        ],
      ),
    );
  }

  Widget historyCard(
    String title,
    String type,
    String details,
    String date,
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
            Text('Date: $date'),
            Text(
              status,
              style: const TextStyle(
                color: Colors.green,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
