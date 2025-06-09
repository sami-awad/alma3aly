import 'package:alma3aly/features/homescreen/homesscreen.dart';
import 'package:alma3aly/features/homescreen/widgets/bottomnavbar.dart';
import 'package:alma3aly/features/onboarding/onboarding_screen.dart';
import 'package:alma3aly/features/onboarding/splashscreen.dart';
import 'package:alma3aly/features/profile/profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      locale: Locale('ar'),
      localizationsDelegates: [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: [
        Locale('ar'),
      ],
      debugShowCheckedModeBanner: false,
      home:  Splashscreen(),
    );
  }
}
