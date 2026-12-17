
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:totalx_project/LoginPage.dart';
import 'package:totalx_project/screens/homePage.dart';

import 'providers/user_provider.dart';
import 'screens/homePage.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => UserProvider()..loadUsers(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home:
      Loginpage()
      
      // HomePage()
    );
  }
}
