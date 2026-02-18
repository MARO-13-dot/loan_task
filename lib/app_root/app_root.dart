import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:task_13/screens/home_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp ({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}
