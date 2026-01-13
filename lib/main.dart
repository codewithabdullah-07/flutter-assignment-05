
// import 'package:app5/.dart';
import 'package:app5/home.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:  homeview(),
      debugShowCheckedModeBanner: false,
    );
  }
}
