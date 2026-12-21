import 'package:fixly_app/screens/login_page.dart';
import 'package:fixly_app/screens/userDash/home_screens/location_picker_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'homeTech.dart';
import '2requests_screen.dart';
import '7notification.dart';
import '9verification_document.dart';
import '11change_password.dart';
import '12contact.dart'; //
import '13aboutfixly.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() {
    return _ProfileScreenState();
  }
}

class _ProfileScreenState extends State<ProfileScreen> {
  String email = 'ahmad.ahmad@fixly.jo';
  String phone = '+962 79 744 2210';
  String specialization = 'Plumbing and water heaters';
  String location = 'Amman';
  SelectedLocation? techLocation; // الموقع اللي اختاره الفني على الخريطة

  String verificationStatus = 'Not Submitted';

  void showPlaceholderMessage(String title) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text('$title — soon')));
  }

  Future<void> openVerificationDocument() async {
    final String? updatedStatus = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            VerificationDocumentScreen(initialStatus: verificationStatus),
      ),
    );

    if (updatedStatus != null && mounted) {
      setState(() {
        verificationStatus = updatedStatus;
      });
    }
  }

  void openChangePassword() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ChangePasswordScreen()),
    );
  }

  void openContactSupport() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const ContactSupportScreen()),
    );
  }

  void openAboutFixly() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const AboutFixlyScreen()),
    );
  }

  void showVerificationStatusDialog() {
    String message;

    if (verificationStatus == 'Submitted') {
      message = 'Your document has been submitted and is awaiting review by Fixly administration.';
    } else if (verificationStatus == 'Verified') {
      message = 'Your account has been verified by Fixly administration.';
    } else {
      message = 'You have not submitted your verification document yet.';
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Verification Status'),
        content: Text('Status: $verificationStatus\n\n$message'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  Future<void> editProfileDialog() async {
    final emailController = TextEditingController(text: email);
    final phoneController = TextEditingController(text: phone);
    final specController = TextEditingController(text: specialization);
    SelectedLocation? pickedLocation = techLocation;

    final bool? saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(builder: (context, setDialogState) {
        return AlertDialog(
          title: const Text('Edit Profile'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(labelText: 'Email'),
                ),
                TextField(
                  controller: phoneController,
                  decoration: const InputDecoration(labelText: 'Phone'),
                ),
                TextField(
                  controller: specController,
                  decoration: const InputDecoration(
                    labelText: 'Specialization',
                  ),
                ),
                const SizedBox(height: 14),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text('Location',
                      style: TextStyle(fontSize: 12, color: grey)),
                ),
                const SizedBox(height: 6),
                OutlinedButton.icon(
                  onPressed: () async {
                    final result = await Navigator.push<SelectedLocation>(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const LocationPickerPage(
                            updateSharedSelection: false),
                      ),
                    );
                    if (result != null) {
                      setDialogState(() => pickedLocation = result);
                    }
                  },
                  icon: const Icon(Icons.map_outlined),
                  label: Text(
                    pickedLocation?.address ??
                        (location.isEmpty ? 'Choose location on map' : location),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(context, true),
              child: const Text('Save'),
            ),
          ],
        );
        });
      },
    );

    if (saved == true && mounted) {
      setState(() {
        email = emailController.text.trim().isEmpty
            ? email
            : emailController.text.trim();
        phone = phoneController.text.trim().isEmpty
            ? phone
            : phoneController.text.trim();
        specialization = specController.text.trim().isEmpty
            ? specialization
            : specController.text.trim();
        if (pickedLocation != null) {
          techLocation = pickedLocation;
          location = pickedLocation!.address;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      bottomNavigationBar: bottomBar(),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(14),
          children: [
            topHeaderCard(),
            const SizedBox(height: 14),
            infoCard(),
            const SizedBox(height: 14),
            actionsCard(),
          ],
        ),
      ),
    );
  }

  Widget topHeaderCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Text(
            'Profile',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF18354F),
            ),
          ),
          const Spacer(),
          InkWell(
           onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => LoginPage(),
            ),
                ),
            child: Row(
              children: const [
                Text(
                  'Log out',
                  style: TextStyle(
                    color: red,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                SizedBox(width: 6),
                Icon(Icons.logout, color: red, size: 18),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget infoCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 42,
            backgroundColor: const Color(0xFFD8E7FF),
            child: const Icon(Icons.person, color: blue, size: 46),
          ),
          const SizedBox(height: 16),
          infoRow('Email', email),
          const Divider(height: 18),
          infoRow('Phone', phone),
          const Divider(height: 18),
          infoRow('Specialization', specialization),
          const Divider(height: 18),
          infoRow('Location', location),
          if (techLocation != null) ...[
            const SizedBox(height: 10),
            locationPreview(techLocation!),
          ],
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 44,
            child: ElevatedButton.icon(
              onPressed: editProfileDialog,
              style: ElevatedButton.styleFrom(
                backgroundColor: blue,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              icon: const Icon(Icons.edit_square, size: 18),
              label: const Text('Edit Profile'),
            ),
          ),
        ],
      ),
    );
  }

  /// خريطة صغيرة بدون تفاعل لموقع الفني. الكبس عليها بيفتح التعديل.
  Widget locationPreview(SelectedLocation l) {
    final point = LatLng(l.latitude, l.longitude);
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: SizedBox(
        height: 130,
        width: double.infinity,
        child: Stack(
          children: [
            FlutterMap(
              key: ValueKey('${l.latitude},${l.longitude}'),
              options: MapOptions(
                initialCenter: point,
                initialZoom: 15,
                interactionOptions:
                    const InteractionOptions(flags: InteractiveFlag.none),
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.example.fixly_app',
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: point,
                      width: 40,
                      height: 40,
                      child: const Icon(Icons.location_pin,
                          color: red, size: 38),
                    ),
                  ],
                ),
              ],
            ),
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(onTap: editProfileDialog),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget infoRow(String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 105,
          child: Text(label, style: const TextStyle(fontSize: 12, color: grey)),
        ),
        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF18354F),
            ),
          ),
        ),
      ],
    );
  }

  Widget actionsCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          actionTile(
            Icons.description_outlined,
            'Submit Verification Documents',
            openVerificationDocument,
          ),
          const Divider(height: 1),
          ListTile(
            leading: const Icon(Icons.verified_outlined, color: blue, size: 22),
            title: const Text(
              'Verification Status',
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: Color(0xFF18354F),
              ),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  verificationStatus,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color:
                        verificationStatus == 'Submitted' ||
                            verificationStatus == 'Verified'
                        ? green
                        : grey,
                  ),
                ),
                const SizedBox(width: 6),
                const Icon(
                  Icons.arrow_forward,
                  color: Color(0xFF18354F),
                  size: 18,
                ),
              ],
            ),
            onTap: showVerificationStatusDialog,
          ),
          const Divider(height: 1),
          actionTile(Icons.lock_outline, 'Change Password', openChangePassword),
          const Divider(height: 1),
          actionTile(
            Icons.support_agent,
            'Contact Support',
            openContactSupport,
          ),
          const Divider(height: 1),
          actionTile(Icons.info_outline, 'About Fixly', openAboutFixly),
        ],
      ),
    );
  }

  Widget actionTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: blue, size: 22),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w500,
          color: Color(0xFF18354F),
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward,
        color: Color(0xFF18354F),
        size: 18,
      ),
      onTap: onTap,
    );
  }

  Widget bottomBar() {
    return NavigationBar(
      backgroundColor: Colors.white,
      selectedIndex: 3,
      onDestinationSelected: (index) {
        if (index == 0) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const HomeScreen()),
          );
        } else if (index == 1) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => RequestsScreen(requests: techRequests),
            ),
          );
        } else if (index == 2) {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const NotificationsScreen()),
          );
        }
      },
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
        NavigationDestination(
          icon: Icon(Icons.assignment_outlined),
          label: 'Requests',
        ),
        NavigationDestination(
          icon: Icon(Icons.notifications_none),
          label: 'Notification',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person_outline, color: blue),
          label: 'Profile',
        ),
      ],
    );
  }
}