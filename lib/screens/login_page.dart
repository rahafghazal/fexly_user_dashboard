import 'package:fixly_app/screens/login.dart';
import 'package:fixly_app/screens/userDash/home_screens/home_page.dart';
import 'package:fixly_app/screens/signup_page.dart';
import 'package:flutter/material.dart';



class LoginPage extends StatefulWidget{
  const LoginPage({super.key});

  @override
  State<LoginPage> createState()=> _LoginPageState();

}

class _LoginPageState extends State<LoginPage>{
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _forgotPassword() async {
    final sentTo = await showDialog<String>(
      context: context,
      builder: (_) => _ForgotPasswordDialog(
        initialEmail: _emailController.text.trim(),
      ),
    );
    if (sentTo == null || !mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('A password reset link was sent to $sentTo'),
      ),
    );
  }

  @override
  Widget build(BuildContext context){
    
return Directionality(
  textDirection: TextDirection.ltr,
  child: Scaffold(
  backgroundColor: Colors.white,

  appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Color(0xFF1B4FD8),

        // Back arrow to the Welcome page
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => LoginScreen(),
            ),
                    );
          },
        ),
      ),

    body: 
    Container(
    color: Colors.white,
  width: double.infinity,
     child: SingleChildScrollView(
       child: Column(
         children: [
           Center(child: Column(
             children: [
               SizedBox(height: 10,),
               Image.asset('images/Logo.png',height: 200,width:200,),
               SizedBox(height: 20,),
               Text('Log in',textAlign: TextAlign.center,style: TextStyle(color: Color(0xFF022953),fontSize: 30,fontWeight: FontWeight.bold),),
              SizedBox(height: 10,),
              //subtitle
             Text('welcome back! login to continue',textAlign: TextAlign.center,style: TextStyle(color: Colors.grey[600],fontSize: 15,)),
            
             ],
             
           )),
            Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            SizedBox(height: 40,),
            
             //email
             SizedBox(height: 10,),
              Padding(
               padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Text('Email',style: TextStyle(color: Color(0xFF022953),fontSize: 15,),),
            ),
             Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Container(
                
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Name@example.com',
                      hintStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 15,
                              ),
                    ),
                  ),)
              ),
            ),
             //num
             SizedBox(height: 10,),
              
             SizedBox(height: 10,),
              Padding(
               padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Text('Password',style: TextStyle(color: Color(0xFF022953),fontSize: 15,),),
            ),
             Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              child: Container(
                
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: 'Password',
                      hintStyle: TextStyle(
                        color: Colors.grey,
                        fontSize: 15,
                              ),
                    ),
                  ),)
              ),
            ),
            
            Align(
  alignment: AlignmentDirectional.centerEnd,
  child: Padding(
    padding: const EdgeInsetsDirectional.only(end: 15),
    child: TextButton(
      onPressed: _forgotPassword,
      child: Text(
        'Forgot password?',
        style: TextStyle(
          color: Colors.orange,
          fontSize: 12,
        ),
      ),
    ),
  ),
),
             SizedBox(height: 10,),
              
             //signup button
             SizedBox(height: 20,),
              Padding(
           padding: EdgeInsets.symmetric(horizontal: 50.0),
           child: ElevatedButton(
            
                 onPressed: () {
                   Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => HomePage(),
            ),
                    );
                  },
           
  
                   
                  style: OutlinedButton.styleFrom(
              foregroundColor: Colors.white,
              minimumSize: Size(double.infinity, 50),
              backgroundColor: const Color(0xFF1B4FD8),
                side: BorderSide(
                color: Color(0xFF1B4FD8),
                  width: 1,
                  ),
                    shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(40),
                    ),
                    ),
                 child: Text(
    'Log in',
    style: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
    ),
  ),
              ),
        ),
        SizedBox(height: 10,),
        Row(
          children: [
            Padding(
              padding: EdgeInsetsDirectional.only(start: 60),
              child: Text('Don\'t have an account ?',style: TextStyle(color: Colors.grey[600],fontSize: 12,),),
            ),
            SizedBox(width: 5,),
            
            TextButton(
            
                onPressed: () {
                  Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => SignupPage(),
            ),
                    );
                  },
               style: ElevatedButton.styleFrom(
            
              backgroundColor: Colors.grey[200],
              
                    ),
                  child: Text('Sign up',style: TextStyle(color: Colors.orange,fontSize: 12,),)),
          ],
        ),
          ],
        ),
           ],
           ),
     ),
),
  

  
),
);

  }
}

/// Dialog asking for the email to send a password reset link.
class _ForgotPasswordDialog extends StatefulWidget {
  final String initialEmail;
  const _ForgotPasswordDialog({
    required this.initialEmail,
  });

  @override
  State<_ForgotPasswordDialog> createState() => _ForgotPasswordDialogState();
}

class _ForgotPasswordDialogState extends State<_ForgotPasswordDialog> {
  final _formKey = GlobalKey<FormState>();
  late final _email = TextEditingController(text: widget.initialEmail);

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  void _send() {
    if (!_formKey.currentState!.validate()) return;
    // TODO: call the backend to send the reset link.
    Navigator.pop(context, _email.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text(
        'Forgot password?',
        style: const TextStyle(
            color: Color(0xFF022953), fontWeight: FontWeight.bold),
      ),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Enter your email and we will send you a link to reset your password.',
              style: TextStyle(color: Colors.grey[600], fontSize: 13),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _email,
              autofocus: true,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: 'Email',
                hintText: 'Name@example.com',
                prefixIcon: const Icon(Icons.mail_outline),
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              validator: (v) =>
                  RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch((v ?? '').trim())
                      ? null
                      : 'Enter a valid email',
              onFieldSubmitted: (_) => _send(),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: _send,
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFF1B4FD8),
            foregroundColor: Colors.white,
          ),
          child: Text('Send link'),
        ),
      ],
    ),
    );
  }
}