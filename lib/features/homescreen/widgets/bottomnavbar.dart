import 'package:alma3aly/features/homescreen/homesscreen.dart';
import 'package:alma3aly/features/homescreen/widgets/testnavbar.dart';
import 'package:alma3aly/features/profile/profile.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../registration/login/login.dart';

class Bottomnavbar extends StatefulWidget {
  const Bottomnavbar({super.key});

  @override
  State<Bottomnavbar> createState() => _BottomnavbarState();
}

class _BottomnavbarState extends State<Bottomnavbar> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  int _currentIndex = 3; // افتراضي على الرئيسية

  final List<Widget> _screensList = [
    Testnavbar(name: 'hggg'), // مكان القائمة (Drawer)
    Profile(),
    Testnavbar(name: 'السلة'), // السلة لاحقًا
    HomeScreen(),
  ];

  void _onItemTapped(int index) {
    if (index == 0) {
      _scaffoldKey.currentState!.openDrawer(); // فتح drawer من أول زر
    } else if (index == 1) {
      setState(() {
        _currentIndex = index;
      });
    } else if (index == 2) {
      setState(() {
        _currentIndex=index;
      });
    } else if( index==3) {
      setState(() {
        _currentIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Image.asset('assets/logo.jpg', scale: 5),
        centerTitle: true,
        iconTheme: const IconThemeData(size: 30),
        actions: const [
          Padding(
            padding: EdgeInsets.only(left: 8.0),
            child: Icon(CupertinoIcons.search, color: Colors.grey),
          ),
        ],
      ),
      drawer: _buildDrawer(),
      body: _screensList[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.list_dash), label: 'القائمة'),
          BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.person), label: 'حسابى'),
          BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.cart), label: 'السلة'),
          BottomNavigationBarItem(
              icon: Icon(CupertinoIcons.home), label: 'الرئيسية'),
        ],
      ),
    );
  }

  Drawer _buildDrawer() {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(child: Image.asset('assets/logo.jpg')),
          _buildDrawerSection(
            title: 'متجر الكتب',
            subItems: [
              _buildSubSection('القرآن وعلومه', [
                'التفسير وعلومه',
                'علوم القرآن ',
                'التجويد',
                'القراءات',
              ]),
              _buildSubSection('السنه وعلومها', [
                'الحديث الشريف وشروحه',
                'كتب الحديث ',
                'المسانيد',
                'المتون',
              ]),
              _buildSubSection('العقيدة الاسلاميه', [
                'كتب اصول اهل السنه',
                'متون العقيده',
                'الفرق والردود',
              ]),
            ],
          ),
          _buildDrawerSection(
            title: 'المؤلفون',
            subItems: [
              'د/ محمد اسماعيل المقدم',
              'د/ ابو بكر الجزائرى',
              'ش/ سالم ابوغالى ',
              'م/ احمد الشحات ',
              'محمد سعد الازهرى',
            ]
                .map((e) => Padding(
              padding: const EdgeInsets.only(right: 15, top: 10),
              child: Text(e, style: const TextStyle(fontSize: 18)),
            ))
                .toList(),
          )
        ],
      ),
    );
  }

  ExpansionTile _buildDrawerSection({
    required String title,
    required List<Widget> subItems,
  }) {
    return ExpansionTile(
      title: Text(title, style: const TextStyle(fontSize: 22)),
      children: subItems,
    );
  }

  ExpansionTile _buildSubSection(String title, List<String> items) {
    return ExpansionTile(
      title: Text(title, style: const TextStyle(fontSize: 20)),
      children: items
          .map((e) => Padding(
        padding: const EdgeInsets.only(right: 15, top: 10),
        child: Row(children: [
          Text(e, style: const TextStyle(fontSize: 18)),
        ]),
      ))
          .toList(),
    );
  }
}
