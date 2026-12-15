import 'package:flutter/material.dart';
import 'homeTech.dart';
import '6rate_review.dart';

class UpdateStatusScreen extends StatefulWidget {
  final Request request;

  const UpdateStatusScreen({
    super.key,
    required this.request,
  });

  @override
  State<UpdateStatusScreen> createState() {
    return _UpdateStatusScreenState();
  }
}

class _UpdateStatusScreenState extends State<UpdateStatusScreen> {
  String? selectedStatus;

  Future<void> confirmUpdate() async {
    final String? status = selectedStatus;

    if (status == null) {
      return;
    }

    if (status == 'Completed') {
      final bool? submitted = await Navigator.push<bool>(
        context,
        MaterialPageRoute<bool>(
          builder: (context) {
            return RateReviewScreen(request: widget.request);
          },
        ),
      );

      if (!mounted || submitted != true) {
        return;
      }
    }

    // Return the selected status to Request Details.
    Navigator.pop(context, status);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(12),
          children: [
            whiteCard(
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back, color: blue),
                  ),
                  const Text(
                    'Update Status',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            requestCard(),
            const SizedBox(height: 24),

            const Text(
              'Select new status',
              style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            statusOption('Active', 'In Progress', Icons.play_arrow, blue),
            const SizedBox(height: 8),
            statusOption('On Hold', 'On Hold', Icons.pause, orange),
            const SizedBox(height: 8),
            statusOption('Completed', 'Completed', Icons.check, green),

            const SizedBox(height: 28),
            const Row(
              children: [
                Icon(Icons.notifications_none, size: 16, color: grey),
                SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'The customer will be notified of this update',
                    style: TextStyle(fontSize: 11),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            ElevatedButton(
              onPressed: selectedStatus == null ? null : confirmUpdate,
              style: ElevatedButton.styleFrom(
                backgroundColor: blue,
                foregroundColor: Colors.white,
                disabledBackgroundColor: blue.withAlpha(130),
                disabledForegroundColor: Colors.white,
                minimumSize: const Size(0, 44),
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Confirm Update',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget requestCard() {
    final Request request = widget.request;
    String statusLabel = request.status;
    Color statusColor = orange;

    if (request.status == 'Active') {
      statusLabel = 'In Progress';
      statusColor = blue;
    } else if (request.status == 'Completed') {
      statusColor = green;
    }

    return whiteCard(
      Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    request.service,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${request.id} · ${request.customer}',
                    style: const TextStyle(fontSize: 12, color: grey),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                const Text(
                  'Current',
                  style: TextStyle(color: grey, fontSize: 10),
                ),
                const SizedBox(height: 4),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withAlpha(40),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    statusLabel,
                    style: TextStyle(fontSize: 11, color: statusColor),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget statusOption(
    String value,
    String label,
    IconData icon,
    Color color,
  ) {
    final bool isSelected = selectedStatus == value;

    return whiteCard(
      ListTile(
        onTap: () {
          setState(() {
            selectedStatus = value;
          });
        },
        leading: Container(
          width: 26,
          height: 24,
          decoration: BoxDecoration(
            border: Border.all(color: color),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Icon(icon, color: color, size: 16),
        ),
        title: Text(
          label,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: isSelected
            ? const Icon(Icons.check_circle, color: blue, size: 18)
            : null,
      ),
      borderColor: isSelected ? blue : const Color(0xFFE8EBF0),
    );
  }

  Widget whiteCard(
    Widget content, {
    Color borderColor = Colors.transparent,
  }) {
    return Card(
      margin: EdgeInsets.zero,
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: borderColor),
      ),
      child: content,
    );
  }
}