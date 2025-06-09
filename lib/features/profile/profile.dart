import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hexcolor/hexcolor.dart';

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.sizeOf(context).height;
    var width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: AppBar(
       // title: Text("حسابي"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.06),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // معلومات المستخدم
            Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.grey.shade300,
                  child: Icon(CupertinoIcons.person, size: 30, color: Colors.white),
                ),
                SizedBox(width: width * 0.04),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Sami Awad',
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: height * 0.007),
                    Text(
                      'samywd699@gmail.com',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            SizedBox(height: height * 0.03),

            // كارت العناصر
            Container(
              width: width,
              decoration: BoxDecoration(
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    offset: Offset(0, 4),
                    blurRadius: 8,
                  ),
                ],
                borderRadius: BorderRadius.circular(12),
                color: HexColor('#FCFCFC'),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: height * 0.02),
                child: Column(
                  children: [
                    buildProfileRow(
                      icon: Icons.person_outline,
                      title: 'معلومات الحساب',
                      width: width,
                      onTap: () {},
                    ),
                    buildDivider(),
                    buildProfileRow(
                      icon: Icons.shopping_bag_outlined,
                      title: 'طلباتي',
                      width: width,
                      onTap: () {},
                    ),  buildDivider(),
                    buildProfileRow(
                      icon: Icons.pin_drop,
                      title: 'عناوينى',
                      width: width,
                      onTap: () {},
                    ),
                    buildDivider(),
                    buildProfileRow(
                      icon: Icons.settings,
                      title: 'الإعدادات',
                      width: width,
                      onTap: () {},
                    ),
                    buildDivider(),
                    buildProfileRow(
                      icon: Icons.logout,
                      title: 'تسجيل الخروج',
                      width: width,
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildProfileRow({
    required IconData icon,
    required String title,
    required double width,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * 0.03, vertical: 12),
        child: Row(
          children: [
            Icon(icon, color: HexColor('#3F7105')),
            SizedBox(width: width * 0.04),
            Text(
              title,
              style: TextStyle(
                fontSize: 20,
                color: HexColor('#3F7105'),
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildDivider() {
    return Divider(
      height: 1,
      color: Colors.grey.shade300,
      thickness: 1,
      indent: 16,
      endIndent: 16,
    );
  }
}
