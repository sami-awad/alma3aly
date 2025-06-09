import 'package:alma3aly/features/homescreen/widgets/bottomnavbar.dart';
import 'package:alma3aly/features/registration/login/login.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  final TextEditingController _namecontroller=TextEditingController();
  final TextEditingController _emailcontroller=TextEditingController();
  final TextEditingController _passcontroller=TextEditingController();
  final TextEditingController _phonecontroller=TextEditingController();
  bool _isobscure = true;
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
                SizedBox(height: height*.03,),
                Center(
                  child: Column(
                    children: [
                      Image.asset('assets/logosmall.png',scale: 3,),
                      //SizedBox(height: height*.01,),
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
                SizedBox(height: height*.025,),
                Text('أهلا بك فى دار المعالى ',style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold
                ),),
                SizedBox(height: height*.01,),
                Text('سجل حسابك الان',style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey
                ),),
                //name
                textfeildbuild(
                  height: height,
                  name: 'الإسم',
                  hint: 'أدخل الإسم',
                  controller: _namecontroller
                ),
              //email
              textfeildbuild(
                  height: height,
                  name: 'البريد الإلكترونى',
                  hint: 'أدخل بريدك الإلكترونى',
                  controller: _emailcontroller
                ),
              //password
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: height*.02,),
                  Text('كلمة السر',style: TextStyle(
                    fontSize: 20,
                  ),),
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


                ],
              ),
                //phone number
                textfeildbuild(
                  height: height,
                  name: 'رقم الهاتف',
                  hint: '',
                  controller: _phonecontroller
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
                SizedBox(height: height*.02,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('هل لديك حساب بالفعل ؟',style: TextStyle(
                      fontSize: 18,
                    ),),
                    InkWell(
                      onTap: (){
                        Navigator.push(context, MaterialPageRoute(builder: (context)=>LogIn()));
                      },
                      child: Text('  تسجيل الدخول',style: TextStyle(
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

  Column textfeildbuild({
    required String name,
    required String hint,
    required TextEditingController controller,
    required double height,
}) {
    return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: height*.015,),
                Text(name,style: TextStyle(
                    fontSize: 20,
                ),),
                TextField(
                  controller: controller,
                  decoration: InputDecoration(
                    hintText: hint,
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
