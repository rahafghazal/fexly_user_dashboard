import 'package:fixly_app/screens/userDash/home_screens/trackRequest.dart';
import 'package:fixly_app/screens/userDash/home_screens/trackingPage.dart';
import 'package:fixly_app/theme/theme.dart';
import 'package:flutter/material.dart';

class RequestPage extends StatelessWidget {
  const RequestPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text(
          'My Requests',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        foregroundColor: AppColors.textPrimary,
      ),
      body: ListenableBuilder(
        listenable: requestsStore,
        builder: (context, _) {
          final requests = requestsStore.requests;
          if (requests.isEmpty) {
            return const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No requests yet.\nYour maintenance requests and store orders will appear here.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textSecondary),
                ),
              ),
            );
          }
          return ListView(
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
              for (final r in requests) _RequestCard(request: r),
            ],
          );
        },
      ),
    );
  }
}

class _RequestCard extends StatelessWidget {
  final TrackedRequest request;
  const _RequestCard({required this.request});

  IconData get _icon => switch (request.kind) {
        RequestKind.store => Icons.shopping_bag,
        RequestKind.emergency => Icons.emergency_rounded,
        RequestKind.maintenance => Icons.build,
      };

  String get _type => switch (request.kind) {
        RequestKind.store => 'Store Purchase',
        RequestKind.emergency => 'Emergency Assistance',
        RequestKind.maintenance => 'Maintenance',
      };

  String get _details => request.isStore
      ? 'Amount: ${request.amount}'
      : 'Technician: ${request.technician}';

  Future<void> _confirmCancel(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cancel request?'),
        content: Text('Request #${request.id} will be cancelled.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Keep'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Cancel request'),
          ),
        ],
      ),
    );
    if (confirmed == true) requestsStore.cancelByUser(request);
  }

  @override
  Widget build(BuildContext context) {
    final iconColor =
        request.isEmergency ? AppColors.red : AppColors.primary;
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(_icon, color: iconColor),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        request.service,
                        style: const TextStyle(
                            fontSize: 15, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 2),
                      Text('#${request.id} · $_type',
                          style: const TextStyle(
                              fontSize: 12, color: AppColors.textSecondary)),
                      Text(_details, style: const TextStyle(fontSize: 12)),
                      const SizedBox(height: 4),
                      Text(request.status,
                          style: const TextStyle(
                              fontSize: 12, color: AppColors.orange)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.track_changes, size: 18),
                label: const Text('Track'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.primary,
                  side: const BorderSide(color: AppColors.border),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => TrackingPage(request: request)),
                ),
              ),
            ),
            if (request.canCancel)
              SizedBox(
                width: double.infinity,
                child: TextButton.icon(
                  icon: const Icon(Icons.cancel_outlined, size: 18),
                  label: const Text('Cancel Request'),
                  style: TextButton.styleFrom(foregroundColor: AppColors.red),
                  onPressed: () => _confirmCancel(context),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
