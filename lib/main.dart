// import 'package:fitness_app/pages/home.dart';
import 'package:fitness_app/pages/main.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    initialRoute: '/home',
    routes:{
       '/home':(context) => IntroductionPage(),
    },
  ));
}
 
