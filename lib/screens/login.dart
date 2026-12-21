import 'package:fixly_app/screens/login_page.dart';
import 'package:fixly_app/screens/signup_page.dart';
import 'package:flutter/material.dart';
import 'package:fixly_app/screens/adminDash/homeAdmin.dart';
import 'package:fixly_app/screens/techDash/homeTech.dart';
import 'package:fixly_app/screens/companyDash/companyPage.dart';

class LoginScreen extends StatefulWidget{
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState()=> _LoginScreenState();

}

class _LoginScreenState extends State<LoginScreen>{
  @override

  Widget build(BuildContext context){
return Scaffold(
  backgroundColor: Colors.white,
  
  appBar: 
    AppBar(
      
      backgroundColor: Colors.white,
    
    ),
  
  body: SafeArea(
    child: Center(
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
        
          //image
          Image.asset('images/Welcome_page.png',width: 300,),
          
        SizedBox(height: 20),
          //Title
          Text('All your maintenance in one place',textAlign: TextAlign.center,style: TextStyle(color: Color(0xFF022953),fontSize: 24,fontWeight: FontWeight.bold),),
          //subtitle
        SizedBox(height: 20),
          //Title
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text('Home maintenance, car repair and roadside assistance across Jordan',textAlign: TextAlign.center,style: TextStyle(color: Colors.black,fontSize: 12,fontWeight: FontWeight(300)),),
          ),
          //Login

      
SizedBox(height: 100),
      Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.0),
        child: ElevatedButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => LoginPage(),
            ),
          );
        },
         style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xFF1B4FD8),
            foregroundColor: Colors.white,
            minimumSize: Size(double.infinity, 50),
            shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
            ),
            elevation: 3,
          ),
        child: Text(
    'Log in ',
    style: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
    ),
  ),
            ),
      ),

    SizedBox(height: 16),




          //signup
         Padding(
           padding: EdgeInsets.symmetric(horizontal: 25.0),
           child: ElevatedButton(
                 onPressed: () {
                   Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SignupPage(),
            ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
              foregroundColor: Color(0xFF1B4FD8),
              minimumSize: Size(double.infinity, 50),
                side: BorderSide(
                color: Color(0xFF1B4FD8),
                  width: 1,
                  ),
                    shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                    ),
                    ),
                 child: Text(
   'Sign Up',
    style: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
    ),
  ),
              ),
        ),
  

          TextButton(
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const CompanyDashboard())),
            child: const Text('Company Dashboard'),
          ),
          TextButton(
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const HomeScreen())),
            child: const Text('Technician Dashboard'),
          ),
          TextButton(
            onPressed: () => Navigator.push(context,
                MaterialPageRoute(builder: (_) => const AdminHomePage())),
            child: const Text('Admin Dashboard'),
          ),

          ],
        ),
      ),
    ),
  ),
  );
  }
}