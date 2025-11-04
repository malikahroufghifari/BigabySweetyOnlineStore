import 'dart:async';
import 'package:flutter/material.dart';
import '../routes.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> {
  @override
  void initState(){
    super.initState();
    Timer(const Duration(seconds: 2), (){
      Navigator.pushReplacementNamed(context, Routes.home);
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xCC4C763B),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.cookie, size: 76, color: Colors.white,),
            SizedBox(height: 14),
            Text('Bigaby Sweeety', style: TextStyle(fontSize: 24, color: Colors.white))
          ],
        ),
      ),
    );
  }
}