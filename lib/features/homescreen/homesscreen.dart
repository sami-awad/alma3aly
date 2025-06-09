import 'package:alma3aly/features/registration/login/login.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();


  @override
  Widget build(BuildContext context) {
    var height = MediaQuery
        .sizeOf(context)
        .height;
    var width = MediaQuery
        .sizeOf(context)
        .width;

    return Scaffold(
      key: _scaffoldKey,

      body: Padding(
        padding: EdgeInsets.all(height * .01),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _buildBanner(height, width),
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  'للقراءة والتحميل المجانى',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: height * 0.01),
              Image.asset('assets/freeread.jpg', width: width),
              const SizedBox(height: 10),
              const Center(
                child: Text(
                  'اقسام الموقع',
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
              ),
              SizedBox(height: height * 0.01),
              SizedBox(
                height: height * .2,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: List.generate(
                      6, (_) => buildCategoryCard(width, height)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBanner(double height, double width) {
    return Container(
      width: width,
      height: height * .2,
      child: Stack(
        children: [
          Image.asset(
            'assets/hardcover.jpg',
            width: width,
            fit: BoxFit.fill,
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Text(
                  'تشكيلة متنوعه',
                  style: TextStyle(
                      fontSize: 35,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
                Text(
                  'من الكتب فى مختلف المجالات',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.white),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget buildCategoryCard(double width, double height) {
    return Padding(
      padding: EdgeInsets.all(width * .015),
      child: Container(
        width: width * .3,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Colors.grey,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Image.asset('assets/category.jpg'),
              SizedBox(height: height * .008),
              const Text(
                'القرآن وعلومه',
                style: TextStyle(fontSize: 18),
              )
            ],
          ),
        ),
      ),
    );
  }
}