import 'package:flutter/material.dart';
import 'homeTech.dart';
import '3request_details.dart';

class RequestsScreen extends StatefulWidget {
  final List<Request> requests;

  const RequestsScreen({super.key, required this.requests});

  @override
  State<RequestsScreen> createState() {
    return _RequestsScreenState();
  }
}

class _RequestsScreenState extends State<RequestsScreen> {
  String selectedTab = 'Pending';

  String requestTab(Request request) {
    if (request.status == 'Cancelled') {
      return request.statusBeforeCancellation ?? 'Active';
    }

    return request.status;
  }

  int countStatus(String status) {
    int total = 0;

    for (final request in widget.requests) {
      if (requestTab(request) == status) {
        total++;
      }
    }

    return total;
  }

  Color statusColor(String status) {
    if (status == 'Active') {
      return blue;
    } else if (status == 'Completed') {
      return green;
    } else if (status == 'On Hold' || status == 'Cancelled') {
      return red;
    }

    return orange;
  }

  String statusText(String status) {
    if (status == 'Active') {
      return 'In Progress';
    }

    return status;
  }

  List<Widget> buildCards() {
    List<Widget> cards = [];

    for (final request in widget.requests) {
      if (requestTab(request) == selectedTab) {
        cards.add(requestCard(request));
      }
    }

    if (cards.isEmpty) {
      cards.add(
        const Padding(
          padding: EdgeInsets.only(top: 40),
          child: Center(
            child: Text('No requests', style: TextStyle(color: grey)),
          ),
        ),
      );
    }

    return cards;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      bottomNavigationBar: bottomBar(),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          topCard(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(children: buildCards()),
          ),
        ],
      ),
    );
  }

  Widget topCard() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 50, 16, 20),
      padding: const EdgeInsets.only(top: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'My Requests',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              tabButton('Pending'),
              tabButton('Active'),
              tabButton('On Hold'),
              tabButton('Completed'),
            ],
          ),
        ],
      ),
    );
  }

  Widget tabButton(String status) {
    bool selected = selectedTab == status;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedTab = status;
          });
        },
        child: Column(
          children: [
            Text(
              '$status(${countStatus(status)})',
              style: TextStyle(
                fontSize: 13,
                color: selected ? blue : Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              height: 2,
              color: selected ? blue : Colors.transparent,
            ),
          ],
        ),
      ),
    );
  }

  Widget requestCard(Request request) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: blue),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.home_outlined, color: blue),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  request.service,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 3,
                ),
                decoration: BoxDecoration(
                  color: statusColor(request.status),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  statusText(request.status),
                  style: const TextStyle(color: Colors.white, fontSize: 11),
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            '${request.id} · ${request.customer}',
            style: const TextStyle(fontSize: 11, color: grey),
          ),
          const SizedBox(height: 6),
          Text(request.description, style: const TextStyle(fontSize: 12)),
          const SizedBox(height: 8),
          Row(
            children: [
              const Icon(Icons.location_on_outlined, size: 14, color: grey),
              const SizedBox(width: 4),
              Expanded(
                child: Text(
                  request.location,
                  style: const TextStyle(fontSize: 11, color: grey),
                ),
              ),
              const Icon(Icons.calendar_today_outlined, size: 13, color: grey),
              const SizedBox(width: 4),
              Text(
                request.date,
                style: const TextStyle(fontSize: 11, color: grey),
              ),
            ],
          ),
          Align(
            alignment: Alignment.centerRight,
            child: GestureDetector(
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return RequestDetailsScreen(request: request);
                    },
                  ),
                );

                // Refresh the cards and counts after returning from details.
                if (mounted) {
                  setState(() {});
                }
              },
              child: const Text(
                'View details >',
                style: TextStyle(fontSize: 12, color: blue),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget bottomBar() {
    return NavigationBar(
      selectedIndex: 1,
      onDestinationSelected: (index) {
        if (index == 0) {
          Navigator.pop(context);
        }
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.assignment_outlined),
          selectedIcon: Icon(Icons.assignment_outlined, color: blue),
          label: 'Requests',
        ),
        NavigationDestination(
          icon: Icon(Icons.notifications_none),
          selectedIcon: Icon(Icons.notifications_none, color: blue),
          label: 'Notification',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          label: 'Profile',
        ),
      ],
    );
  }
}