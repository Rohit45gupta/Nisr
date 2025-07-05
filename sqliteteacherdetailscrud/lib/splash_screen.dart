import 'dart:async';
import 'package:flutter/material.dart';
import 'package:sqliteteacherdetailscrud/teacher_details.dart';

class SplashScreenPage extends StatefulWidget {
  const SplashScreenPage({super.key});

  @override
  State<SplashScreenPage> createState() => _SplashScreenPageState();
}

class _SplashScreenPageState extends State<SplashScreenPage> {
  
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3),() =>
        Navigator.pushReplacement(
          context,MaterialPageRoute(builder: (context)=> TeacherDetails())
        ),
    );
    
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('splash Screen',
        style: TextStyle(
        wordSpacing: 10.0,letterSpacing: 2.0,
        color: Colors.blueAccent,
        fontSize:21,
        fontWeight: FontWeight.bold,),
        ),
        backgroundColor: Colors.deepPurpleAccent,
    ),
      body:Center(
      child: Container(
        child: Text('WELCOME',style: TextStyle(fontSize: 26,fontWeight: FontWeight.bold,color: Colors.blueAccent,wordSpacing: 3,letterSpacing: 3,),),
      ),
    ),
      );
  }
}
