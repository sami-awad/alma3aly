import 'package:flutter/material.dart';

class Testnavbar extends StatelessWidget {
  final String name;
  const Testnavbar({super.key,required this.name});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Center(
        child: Text(name,style: TextStyle(
          fontSize: 35,
          color: Colors.grey,
          fontWeight: FontWeight.bold
        ),),
      ),
    );
  }
}
