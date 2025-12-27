


import 'package:first_app/screens/home_screen.dart';
import 'package:flutter/material.dart';

class BmiApp extends StatelessWidget {
  const BmiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme:ThemeData(
        scaffoldBackgroundColor: Color(0xff1C2135),
        iconTheme: IconThemeData(
          color: Colors.blueAccent
        ),
        appBarTheme:AppBarTheme(
          iconTheme: IconThemeData(
            color: Colors.white
          )
        )
      ) ,
      home: HomeScreen(),
    );
  }
}
