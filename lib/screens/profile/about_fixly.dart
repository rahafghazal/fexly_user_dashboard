import 'package:fixly_app/theme/theme.dart';
import 'package:flutter/material.dart';
class AboutFixly extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(title: Text('About Fixly',style: TextStyle(color: AppColors.textPrimary)),
      backgroundColor:AppColors.background,),
      body: 
      Column(
        children: [
          SizedBox(height: 40,),
          Padding(
            padding: const EdgeInsets.all(40.0),
            child: Image.asset('images/Logo.png',height: 200,width:200),
          ),
          
          Padding(
            padding: const EdgeInsets.all(30.0),
            child: Text('Fixly connects customers in Jordan with verified technicians for home and automotive maintenance, including emergency roadside assistance and a maintenance store.',
            style: TextStyle(fontSize: 15,color: AppColors.textPrimary),textAlign: TextAlign.center,),
          ),
        ],
      ),
      
    );
  }
}