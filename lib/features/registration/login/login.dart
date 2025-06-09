import 'package:alma3aly/features/homescreen/homesscreen.dart';
import 'package:alma3aly/features/homescreen/widgets/bottomnavbar.dart';
import 'package:alma3aly/features/registration/signup/signup.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

class LogIn extends StatefulWidget {
  const LogIn({super.key});

  @override
  State<LogIn> createState() => _LogInState();
}

class _LogInState extends State<LogIn> {
  late TextEditingController _emailcontroller = TextEditingController();
  late TextEditingController _phonecontroller = TextEditingController();
  late TextEditingController _passcontroller = TextEditingController();
  bool _isobscure=true;
  List<bool> _isselected=[true,false];

  void handelselected(int index){
    setState(() {
      for(int i =0 ;i<_isselected.length;i++){
        _isselected[i]= (i==index);
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      resizeToAvoidBottomInset: true,

      body: SingleChildScrollView(
        child: Padding(
          padding:  EdgeInsets.symmetric(vertical: height*.01,horizontal: width*.07),
          child: Container(
            height: height,
            width: width,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height*.05,),
                Center(
                  child: Column(
                    children: [
                      Image.asset('assets/logosmall.png',scale: 3,),
                      SizedBox(height: height*.01,),
                      Text( 'دار المعالى',style: TextStyle(
                          fontSize: 30,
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

                SizedBox(height: height*.03,),
                Text('أهلا بعودتك ',style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold
                ),),
                SizedBox(height: height*.02,),
                Text('تسجيل الدخول',style: TextStyle(
                    fontSize: 18,
                    color: Colors.grey
                ),),
                Center(
                  child: ToggleButtons(
                    borderRadius: BorderRadius.circular(10),
                    constraints: BoxConstraints(
                      minWidth: width*.42,
                      minHeight: height*.07
                    ),
                    onPressed: handelselected,
                    isSelected: _isselected,
                    children: [
                        Center(child: Icon(Icons.email_outlined)),
                        Center(child: Icon(Icons.phone)),

                    ],

                  ),
                ),

                SizedBox(
                    child:_isselected[0]?_emailfield(height):_phonefield(height)),
                //_phonefield(height),
                //phone number
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height*.02,),
                Text('كلمة السر',style: TextStyle(
                  fontSize: 20,
                ),),
                //password
                TextField(
                  obscureText: _isobscure ,
                  controller: _passcontroller,
                  decoration: InputDecoration(
                    suffixIcon: InkWell(
                        onTap:(){
                          setState(() {
                            _isobscure =!_isobscure;
                          });
                        },
                        child: _isobscure? Icon(Icons.visibility): Icon(Icons.visibility_off)),
                    hintText: '*******',
                    hintStyle: TextStyle(
                        color: Colors.grey
                    ),
                    filled: true,
                    fillColor: Colors.grey.shade200,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none
                    ),
                  ),
                ),
                SizedBox(height: height*.005,),
                Text('هل نسيت كلمة السر ؟',style: TextStyle(
                    fontSize: 16,
                    color: Colors.green
                ),),
              ],
            ),
                SizedBox(height: height*.03,),
                InkWell(
                  onTap: (){
                    Navigator.push(context, MaterialPageRoute(builder: (context)=>Bottomnavbar()));
                  },
                  child: Container(
                    height: height*.061,
                    width: width,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: Colors.green
                    ),child: Center(
                    child: Text('أنشئ حساب',style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Colors.white
                    ),),
                  ),
                  ),
                ),
                SizedBox(height: height*.03,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('ليس لديك حساب ؟',style: TextStyle(
                      fontSize: 18,
                    ),),
                    InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>Signup()));
                      },
                      child: Text('  تسجيل حساب جديد',style: TextStyle(
                          fontSize: 18,
                          color: Colors.green,
                          fontWeight: FontWeight.bold
                      ),),
                    ),
                  ],
                )
              ],

            ),
          ),
        ),
      ),
    );
  }

  Column _phonefield(double height) {
    return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: height*.02,),
                  Text('رقم الهاتف',style: TextStyle(
                    fontSize: 20,
                  ),),
                  TextField(
                    keyboardType: TextInputType.number,
                    controller: _passcontroller,
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.grey.shade200,
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),
                          borderSide: BorderSide.none
                      ),
                    ),
                  ),
                ],
              );
  }

  Column _emailfield(double height) {
    return  Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: height*.02,),
        Text('البريد الإلكترونى',style: TextStyle(
          fontSize: 20,
        ),),
        TextField(
          controller: _passcontroller,
          decoration: InputDecoration(
             hintText: 'ادخل البريد الخاص بك',
            hintStyle: TextStyle(
                color: Colors.grey
            ),
            filled: true,
            fillColor: Colors.grey.shade200,
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none
            ),
          ),
        ),
      ],
    );
  }
}
