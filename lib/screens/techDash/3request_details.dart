import 'package:flutter/material.dart';
import 'package:flutter_phone_direct_caller/flutter_phone_direct_caller.dart';
import 'homeTech.dart';
import '4update_status.dart';
import '5cancel_screen.dart';

class RequestDetailsScreen extends StatefulWidget {
  final Request request;

  const RequestDetailsScreen({super.key, required this.request});

  @override
  State<RequestDetailsScreen> createState() {
    return _RequestDetailsScreenState();
  }
}

class _RequestDetailsScreenState extends State<RequestDetailsScreen> {
  Request get request => widget.request;

  bool isValidJordanianPhone(String phone) {
    final cleaned = phone.replaceAll(RegExp(r'[\s\-]'), '');
    return RegExp(r'^07[789]\d{7}$').hasMatch(cleaned);
  }

  Future<void> callCustomer() async {
    final phone = request.phone.replaceAll(RegExp(r'[\s\-]'), '');

    if (!isValidJordanianPhone(phone)) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid or incomplete phone number')),
      );
      return;
    }

    await FlutterPhoneDirectCaller.callNumber(phone);
  }

  /// بيعرض رقم الزبون، ومنه ممكن يتصل.
  void showCustomerPhone() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(request.customer),
        content: SelectableText(
          request.phone,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              callCustomer();
            },
            child: const Text('Call'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          children: [
            header(),
            customerCard(),
            serviceCard(),
            locationCard(),
            photoCard(),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              updateStatusButton(),
              const SizedBox(height: 8),
              cancelButton(),
            ],
          ),
        ),
      ),
    );
  }

  Widget header() {
    return whiteCard(
      Row(
        children: [
          IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back, size: 19, color: blue),
          ),
          Expanded(
            child: Text(
              request.id,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          statusBadge(),
        ],
      ),
      padding: const EdgeInsets.fromLTRB(0, 0, 12, 0),
    );
  }

  Widget customerCard() {
    String initials = '';

    for (final word in request.customer.trim().split(' ')) {
      if (word.isNotEmpty && initials.length < 2) {
        initials += word[0].toUpperCase();
      }
    }

    return whiteCard(
      Row(
        children: [
          CircleAvatar(
            radius: 24,
            backgroundColor: const Color(0xFFCFDBF8),
            child: Text(
              initials,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  request.customer,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text('Customer', style: TextStyle(fontSize: 11)),
              ],
            ),
          ),
          OutlinedButton.icon(
            onPressed: showCustomerPhone,
            icon: const Icon(Icons.call_outlined, size: 15),
            label: const Text('Contact'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.black87,
              side: const BorderSide(color: Color(0xFFE8EBF0)),
              padding: const EdgeInsets.symmetric(horizontal: 10),
            ),
          ),
        ],
      ),
    );
  }

  Widget serviceCard() {
    return whiteCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(
                radius: 14,
                backgroundColor: Color(0xFFDCE6FF),
                child: Icon(Icons.home_outlined, size: 17, color: blue),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.service,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      '${request.id} · ${request.customer}',
                      style: const TextStyle(fontSize: 10, color: grey),
                    ),
                  ],
                ),
              ),
              statusBadge(),
            ],
          ),
          const SizedBox(height: 16),
          Text(
            request.description,
            style: const TextStyle(fontSize: 12, height: 1.5),
          ),
          const Divider(height: 24, color: Color(0xFFE8EBF0)),
          const Row(
            children: [
              Icon(Icons.calendar_today_outlined, size: 14, color: grey),
              SizedBox(width: 6),
              Text(
                'Preferred date and time',
                style: TextStyle(fontSize: 11, color: grey),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(left: 20, top: 6),
            child: Text(request.date, style: const TextStyle(fontSize: 12)),
          ),
        ],
      ),
    );
  }

  Widget locationCard() {
    return whiteCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.location_on_outlined, size: 16, color: grey),
              SizedBox(width: 5),
              Text('Location', style: TextStyle(fontWeight: FontWeight.w600)),
            ],
          ),
          Row(
            children: [
              const SizedBox(width: 21),
              Expanded(
                child: Text(
                  request.location,
                  style: const TextStyle(fontSize: 12),
                ),
              ),
              TextButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.location_on_outlined, size: 14),
                label: const Text('View on map'),
                style: TextButton.styleFrom(
                  foregroundColor: Colors.black87,
                  textStyle: const TextStyle(fontSize: 11),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget photoCard() {
    return whiteCard(
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Problem photos and videos',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Image.asset(
              'assets/request_photo.png',
              width: 150,
              height: 65,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 150,
                  height: 65,
                  color: const Color(0xFFECEEF2),
                  child: const Icon(Icons.image_outlined, color: grey),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget updateStatusButton() {
    return ElevatedButton(
      onPressed: () async {
        final String? newStatus = await Navigator.push<String>(
          context,
          MaterialPageRoute<String>(
            builder: (context) {
              return UpdateStatusScreen(request: request);
            },
          ),
        );

        if (!mounted || newStatus == null) {
          return;
        }

        setState(() {
          request.status = newStatus;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: blue,
        foregroundColor: Colors.white,
        minimumSize: const Size(0, 44),
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: const Text(
        'Update Status',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget cancelButton() {
    return OutlinedButton(
      onPressed: () async {
        final String? reason = await Navigator.push<String>(
          context,
          MaterialPageRoute<String>(
            builder: (context) {
              return CancelRequestScreen(request: request);
            },
          ),
        );

        if (!mounted || reason == null) {
          return;
        }

        setState(() {
          request.status = 'Cancelled';
        });
      },
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: red,
        side: const BorderSide(color: red),
        minimumSize: const Size(0, 44),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: const Text(
        'Cancel Request',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget statusBadge() {
    String label = request.status;
    Color badgeColor = orange;

    if (request.status == 'Active') {
      label = 'In Progress';
      badgeColor = blue;
    } else if (request.status == 'Completed') {
      badgeColor = green;
    } else if (request.status == 'On Hold' || request.status == 'Cancelled') {
      badgeColor = red;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: badgeColor.withAlpha(45),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: badgeColor,
          fontSize: 10,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget whiteCard(
    Widget content, {
    EdgeInsets padding = const EdgeInsets.all(12),
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: content,
    );
  }
}