import 'package:flutter/material.dart';
import 'package:fixly_app/screens/companyDash/company_data.dart' show formatDateTime;
import 'package:fixly_app/screens/userDash/home_screens/trackRequest.dart';
import 'package:fixly_app/screens/userDash/profile/profile_page.dart' show userProfile;
import '2requests_screen.dart';
import '7notification.dart';
import '8techProfile.dart';

const Color blue = Color(0xFF1F4FD8);
const Color green = Color(0xFF1FA463);
const Color orange = Color(0xFFF5A623);
const Color red = Color(0xFFE5483D);
const Color grey = Color(0xFF8A8F98);
const Color background = Color(0xFFF5F7FB);

class Request {
  String id;
  String service;
  String customer;
  String description;
  String location;
  String date;
  String _status;
  final TrackedRequest? source; // طلب اليوزر (null للبيانات التجريبية)
  String phone;
  String? statusBeforeCancellation;
  int? rating;
  String? review;

  Request({
    required this.id,
    required this.service,
    required this.customer,
    required this.description,
    required this.location,
    required this.date,
    String status = 'Pending',
    this.source,
    required this.phone,
    this.statusBeforeCancellation,
    this.rating,
    this.review,
  }) : _status = status;

  String get status {
    final s = source;
    if (s == null) return _status;
    return s.flag ?? (s.step >= 4 ? 'Completed' : s.step == 3 ? 'Active' : 'Pending');
  }

  set status(String value) {
    final s = source;
    if (s == null) {
      _status = value;
    } else {
      requestsStore.setTechStatus(s, value);
    }
  }
}

// Assigned requests are listed from newest to oldest for this demo.
final List<Request> _techRequests = [
  Request(
    id: 'FIX-10457',
    service: 'AC Maintenance',
    customer: 'Sara Nasser',
    description: 'The air conditioner is not cooling.',
    location: 'Sweifieh, Amman',
    date: 'Mon, 8 Nov, 2:00 PM',
    status: 'Active',
    phone: '0792141455',
  ),
  Request(
    id: 'FIX-10456',
    service: 'Electrical',
    customer: 'Omar Al-Khatib',
    description: 'The living room lights stopped working.',
    location: 'Abdoun, Amman',
    date: 'Mon, 8 Nov, 11:00 AM',
    status: 'Active',
    phone: '0792141455',
  ),
  Request(
    id: 'FIX-10478',
    service: 'Plumbing',
    customer: 'Lina Haddad',
    description: 'Kitchen sink is leaking under the cabinet and water pressure dropped in the bathroom since yesterday',
    location: 'Khalda, Amman',
    date: 'Sun, 7 Nov, 10:00 AM',
    status: 'Pending',
    phone: '0792141455',
  ),
  Request(
    id: 'FIX-10490',
    service: 'Plumbing',
    customer: 'Sara Nasser',
    description: 'Water heater is not heating.',
    location: 'Sweifieh, Amman',
    date: 'Mon, 8 Nov, 9:00 AM',
    status: 'Pending',
    phone: '0792141455',
  ),
  Request(
    id: 'FIX-10455',
    service: 'Plumbing',
    customer: 'Rania Al-Masri',
    description: 'Water heater not heating properly. Needs inspection and possible element replacement.',
    location: 'Khalda, Amman',
    date: 'Sat, 27 Oct, 4:00 PM',
    status: 'Active',
    phone: '0792141455',
  ),
  Request(
    id: 'FIX-10430',
    service: 'Plumbing',
    customer: 'Dina Faris',
    description: 'Fix bathroom tap.',
    location: 'Shmeisani, Amman',
    date: 'Thu, 4 Nov, 1:00 PM',
    status: 'Completed',
    phone: '0792141455',
  ),
  Request(
    id: 'FIX-10441',
    service: 'Electrical',
    customer: 'Khaled Omar',
    description: 'Replace damaged wiring.',
    location: 'Marj Al-Hamam',
    date: 'Fri, 5 Nov, 3:00 PM',
    status: 'On Hold',
    phone: '0792141455',
  ),
];

/// طلبات الصيانة اللي عملها اليوزر + البيانات التجريبية.
List<Request> get techRequests {
  _techRequests.removeWhere((t) => t.source?.cancelledByUser ?? false);
  for (final r in requestsStore.requests.reversed) {
    if (r.isStore || r.cancelledByUser || _techRequests.any((t) => t.id == r.id)) continue;
    _techRequests.insert(
      0,
      Request(
        id: r.id,
        service: r.service,
        customer: userProfile.name,
        description: r.description,
        location: r.location,
        date: formatDateTime(r.createdAt),
        phone: userProfile.phone,
        source: r,
      ),
    );
  }
  return _techRequests;
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() {
    return _HomeScreenState();
  }
}

class _HomeScreenState extends State<HomeScreen> {
  List<Request> get requests => techRequests;
  bool isAvailable = true;


  Future<void> openPage(Widget page) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => page),
    );
    setState(() {});
  }

  int countStatus(String status) {
    int total = 0;

    for (final request in requests) {
      if (request.status == status) {
        total++;
      }
    }

    return total;
  }

  Color statusColor(String status) {
    if (status == 'Pending') {
      return orange;
    } else if (status == 'Active') {
      return blue;
    } else if (status == 'Completed') {
      return green;
    }

    return red;
  }

  List<Widget> buildLatestAssignedCard() {
    for (final request in requests) {
      if (request.status != 'Pending') {
        return [requestCard(request)];
      }
    }

    return [];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      bottomNavigationBar: bottomBar(),
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          header(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                statsGrid(),
                const SizedBox(height: 20),
                const Text(
                  'Latest assigned task',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 10),
                ...buildLatestAssignedCard(),
                viewAllButton(),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget header() {
    return SizedBox(
      height: 215,
      child: Stack(
        children: [
          Container(
            width: double.infinity,
            height: 170,
            padding: const EdgeInsets.fromLTRB(16, 56, 16, 0),
            decoration: const BoxDecoration(
              color: blue,
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(20)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: () => openPage(const ProfileScreen()),
                  child: const CircleAvatar(
                    radius: 26,
                    backgroundColor: Color(0xFF16379B),
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                ),
                const SizedBox(width: 12),
                const Padding(
                  padding: EdgeInsets.only(top: 12),
                  child: Text(
                    'Welcome back',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: GestureDetector(
                    onTap: () => openPage(const NotificationsScreen()),
                    child: Badge(
                      isLabelVisible: techNotifications.unreadCount > 0,
                      label: Text('${techNotifications.unreadCount}'),
                      child: const Icon(
                      Icons.notifications_none,
                      color: Colors.white,
                    ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned(left: 16, right: 16, top: 125, child: availabilityCard()),
        ],
      ),
    );
  }

  Widget availabilityCard() {
    final String message = isAvailable
        ? 'Available — receiving requests'
        : 'Away — not receiving requests';

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: cardStyle(),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Availability',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  message,
                  style: TextStyle(
                    fontSize: 12,
                    color: isAvailable ? green : grey,
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              setState(() {
                isAvailable = !isAvailable;
              });
            },
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: blue),
              ),
              child: Row(
                children: [
                  switchSide('Available', isAvailable, green),
                  switchSide('Away', !isAvailable, red),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget switchSide(String label, bool selected, Color selectedColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: selected ? selectedColor : Colors.transparent,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 12,
          color: selected ? Colors.white : Colors.black,
        ),
      ),
    );
  }

  Widget statsGrid() {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.35,
      children: [
        statCard(
          'Incoming requests',
          countStatus('Pending'),
          Icons.inbox_outlined,
          orange,
        ),
        statCard(
          'Active requests',
          countStatus('Active'),
          Icons.play_circle_outline,
          blue,
        ),
        statCard(
          'Completed requests',
          countStatus('Completed'),
          Icons.check_circle_outline,
          green,
        ),
        statCard(
          'On Hold requests',
          countStatus('On Hold'),
          Icons.pause_circle_outline,
          red,
        ),
      ],
    );
  }

  Widget statCard(String title, int number, IconData icon, Color color) {
    return Container(
      decoration: cardStyle(),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 6),
          Text(
            number.toString(),
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w600),
          ),
          Text(title, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }

  Widget requestCard(Request request) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: cardStyle(),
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
                  request.status == 'Active' ? 'In Progress' : request.status,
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
            child: TextButton(
              onPressed: () => openPage(RequestsScreen(requests: requests)),
              child: const Text(
                'Review Task >',
                style: TextStyle(fontSize: 12, color: blue),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget viewAllButton() {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () => openPage(RequestsScreen(requests: requests)),
        child: const Text('View my assigned requests'),
      ),
    );
  }

  Widget bottomBar() {
    return NavigationBar(
      selectedIndex: 0,
      onDestinationSelected: (index) {
        if (index == 1) {
          openPage(RequestsScreen(requests: requests));
        } else if (index == 2) {
          openPage(const NotificationsScreen());
        } else if (index == 3) {
          openPage(const ProfileScreen());
        }
      },
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home_outlined, color: blue),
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

  BoxDecoration cardStyle() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: blue),
    );
  }
}