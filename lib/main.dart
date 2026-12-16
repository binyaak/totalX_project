import 'package:flutter/material.dart';
import 'package:totalx_project/LoginPage.dart';
import 'package:totalx_project/homePage.dart';
import 'package:totalx_project/mobileNumberPage.dart';
import 'package:totalx_project/verifyCodePage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
    
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: // Loginpage()
      
    //  Mobilenumberpage()
     // VerifyCodePage()
       
       HomePage()
       );
  }
}
