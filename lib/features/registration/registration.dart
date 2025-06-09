import 'package:alma3aly/features/onboarding/onboarding_screen.dart';
import 'package:alma3aly/features/registration/login/login.dart';
import 'package:alma3aly/features/registration/signup/signup.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

class Registration extends StatelessWidget {
  const Registration({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return  Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Center(
            child: Column(
              children: [
                Image.asset('assets/logosmall.png',scale: 2,),
                SizedBox(height: height*.01,),
                Text( 'دار المعالى',style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    color: HexColor('#009335')
                ),),
                // SizedBox(height: height*.01,),
                Text( 'للنشر والتوزيع',style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: HexColor('#60C300')
                ),),
              ],
            ),
          ),

          SizedBox(height: height*.07,),
          Text('ابدأ رحلتك مع دار المعالي الآن',style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.black87
          ),),
          SizedBox(height: height*.2,),
          InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Signup()));
            },
            child: Container(
              height: height*.07,
              width: width*.9,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: HexColor('#5FC300')
              ),child: Center(
              child: Text('إنشاء حساب جديد',style: TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.bold
              ),),
            ),
            ),
          ),
          SizedBox(height: height*.02,),
          InkWell(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>LogIn()));
            },
            child: Container(
              height: height*.07,
              width: width*.9,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                color: HexColor('#009430')
              ),child: Center(
              child: Text('تسجيل الدخول',style: TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontWeight: FontWeight.bold
              ),),
            ),
            ),
          ),
        ],
      ),
    );
  }
}
