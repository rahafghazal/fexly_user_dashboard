import 'package:fixly_app/screens/techDash/11change_password.dart';
import 'package:fixly_app/screens/userDash/home_screens/ai_assistant.dart';
import 'package:fixly_app/screens/userDash/home_screens/history.dart';
import 'package:fixly_app/screens/userDash/home_screens/home_page.dart';
import 'package:fixly_app/screens/userDash/profile/ratings.dart';
import 'package:fixly_app/screens/login_page.dart';
import 'package:fixly_app/screens/userDash/profile/about_fixly.dart';
import 'package:fixly_app/screens/userDash/store/store_page.dart';
import 'package:flutter/material.dart';
import 'package:fixly_app/theme/theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:fixly_app/screens/userDash/home_screens/requests.dart';
/// بيانات اليوزر — مشتركة، فأي تعديل بيبين فوراً.
class UserProfile extends ChangeNotifier {
  String name = 'Rahaf Ghazal';
  String phone = '0790766080';
  String email = 'RahafGhazal@gmail.com';
  int rating = 5; // من 1 إلى 5

  void update({
    required String name,
    required String phone,
    required String email,
  }) {
    this.name = name;
    this.phone = phone;
    this.email = email;
    notifyListeners();
  }
}

final UserProfile userProfile = UserProfile();

/// بتفتح ورقة تعديل البروفايل (اسم، تلفون، إيميل).
Future<void> showEditProfileSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => const _EditProfileSheet(),
  );
}

class _EditProfileSheet extends StatefulWidget {
  const _EditProfileSheet();

  @override
  State<_EditProfileSheet> createState() => _EditProfileSheetState();
}

class _EditProfileSheetState extends State<_EditProfileSheet> {
  final _formKey = GlobalKey<FormState>();
  late final _name = TextEditingController(text: userProfile.name.trim());
  late final _phone = TextEditingController(text: userProfile.phone);
  late final _email = TextEditingController(text: userProfile.email);

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _email.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    userProfile.update(
      name: _name.text.trim(),
      phone: _phone.text.replaceAll(RegExp(r'[\s\-]'), ''),
      email: _email.text.trim(),
    );
    final messenger = ScaffoldMessenger.of(context);
    Navigator.pop(context);
    messenger.showSnackBar(
      const SnackBar(content: Text('Profile updated')),
    );
  }

  InputDecoration _dec(String label, IconData icon) => InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppColors.textSecondary),
        filled: true,
        fillColor: AppColors.background,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        20,
        20,
        20 + MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Edit Profile',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _name,
                textCapitalization: TextCapitalization.words,
                decoration: _dec('Name', Icons.person),
                validator: (v) =>
                    (v == null || v.trim().length < 2) ? 'Enter your name' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _phone,
                keyboardType: TextInputType.phone,
                decoration: _dec('Phone', Icons.phone),
                validator: (v) {
                  final c = (v ?? '').replaceAll(RegExp(r'[\s\-]'), '');
                  return RegExp(r'^07[789]\d{7}$').hasMatch(c)
                      ? null
                      : 'Enter a valid Jordanian number (07XXXXXXXX)';
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: _dec('Email', Icons.mail),
                validator: (v) => RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                        .hasMatch((v ?? '').trim())
                    ? null
                    : 'Enter a valid email',
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () => Navigator.pop(context),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 46),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Cancel'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: _save,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primary,
                        foregroundColor: Colors.white,
                        minimumSize: const Size(0, 46),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      child: const Text('Save',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: userProfile,
      builder: (context, _) => _scaffold(context),
    );
  }

  Widget _scaffold(BuildContext context) {
    return Scaffold(
    backgroundColor: AppColors.background,
      appBar:AppBar(
        backgroundColor: AppColors.background,
       leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ) ,
       endDrawer: Drawer(
        child: Container(
          color: AppColors.background,
          child: ListView(
            children: [
              Center(
                child: DrawerHeader(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: Image.asset('images/Person.jpg'),
                  ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.home,color: AppColors.orange,),
                title: Text('Home',style:TextStyle(color: AppColors.orange),),
                onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HomePage(),
            ),
                ),
              ),
                ListTile(
                leading: Icon(Icons.smart_toy,color: AppColors.orange),
                title: Text('Ai assistant',style:TextStyle(color: AppColors.orange),),
                onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AiAssistant(),
            ),
                ),
              ),
               ListTile(
                leading: Icon(Icons.history,color: AppColors.orange),
                title: Text('Maintenance History',style:TextStyle(color: AppColors.orange),),
                onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HistoryPage(),
            ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.star_rate_rounded,color: AppColors.orange),
                title: Text('Ratings',style:TextStyle(color: AppColors.orange),),
                onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const RatingsPage(),
            ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.password,color: AppColors.orange),
                title: Text('Change password',style:TextStyle(color: AppColors.orange),),
                onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ChangePasswordScreen(),
            ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.error_outline,color: AppColors.orange),
                title: Text('About Fixly',style:TextStyle(color: AppColors.orange),),
                onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AboutFixly(),
            ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.store,color: AppColors.orange),
                title: Text('Store',style:TextStyle(color: AppColors.orange),),
                onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => StorePage(),
            ),
                ),
              ),
              ListTile(
                leading: Icon(Icons.logout,color: AppColors.red),
                title: Text('Logout',style:TextStyle(color: AppColors.red),),
                onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => LoginPage(),
            ),
                ),
              ),
              
              SizedBox(height: 80,),
Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Row(
          children: [
          SizedBox(width: 15),
            Icon(Icons.headset_mic,
                color: AppColors.primaryDark),
            SizedBox(width: 10),
            Text(
              'Contact Us',
              style: TextStyle(
                color: AppColors.primaryDark,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            SizedBox(width: 15),
            const Icon(Icons.phone,
                color: Colors.orange),
            const SizedBox(width: 12),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Call us',
                    style: TextStyle(color: Colors.orange)),
                Text('+962 76 835 2000',
                    style: TextStyle(color: Colors.orange)),
              ],
            ),
          ],
        ),
      ],
    ),
            ],
          ),
        ),
      ),
      body: 
        Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [  

              //Icon(Icons.person,size: 120,color: AppColors.orange,),
              ClipRRect(
            borderRadius: BorderRadius.circular(100),
              child: Image.asset(
                  'images/Person.jpg',
                  width: 140,
                  height: 140,
                fit: BoxFit.cover,
                ),
                  ),       
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (int i = 1; i <= 5; i++)
                    Icon(
                      i <= userProfile.rating
                          ? Icons.star_rounded
                          : Icons.star_outline_rounded,
                      color: AppColors.orange,
                      size: 26,
                    ),
                  const SizedBox(width: 6),
                  Text(
                    '${userProfile.rating}.0',
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              itemProfile('Name', userProfile.name, Icons.person),
              const SizedBox(height: 10),
              itemProfile('Phone', userProfile.phone, Icons.phone),
              const SizedBox(height: 10),
              itemProfile('Email', userProfile.email, Icons.mail),
              const SizedBox(height: 10,),
            itemProfile(
  'My Requests',
  'Have a look',
  Icons.checklist,
  () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const RequestPage(),
      ),
    );
  },
),

const SizedBox(height: 15),

itemProfile(
  'Maintenance History',
  'Have a look',
  Icons.history,
  () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const HistoryPage(),
      ),
    );
  },
),

const SizedBox(height: 15),

SizedBox(
  width: 200,
  child: ElevatedButton(
    onPressed: () => showEditProfileSheet(context),
    style: ElevatedButton.styleFrom(
      padding: const EdgeInsets.all(15),
      backgroundColor: Colors.white,
    ),
    child: const Text(
      'Edit Profile',
      style: TextStyle(color: AppColors.primaryDark),
    ),
  ),
),
            ],
          ),
        ),
      ),
    );
  }
   Widget itemProfile(
  String title,
  String subtitle,
  IconData iconData, [
  VoidCallback? onTap,
]) {
  return Container(
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          offset: const Offset(0, 5),
          color: AppColors.primaryDark.withOpacity(.1),
          spreadRadius: 2,
          blurRadius: 10,
        ),
      ],
    ),
    child: ListTile(
      title: Text(
        title,
        style: TextStyle(color: AppColors.primaryDark),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(color: AppColors.primaryDark),
      ),
      leading: Icon(
        iconData,
        color: AppColors.textSecondary,
      ),
      trailing: Icon(
        Icons.remove_red_eye,
        color: AppColors.textSecondary,
      ),
      tileColor: Colors.white,
      onTap: onTap,
    ),
  );
}}