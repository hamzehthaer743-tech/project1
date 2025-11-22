import 'package:flutter/material.dart';
import 'package:flutter_one/first_screen.dart';
import 'package:flutter_one/list_view_screen.dart';
import 'package:flutter_one/second_file.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: FirstScreen(),
    );
  }
}


