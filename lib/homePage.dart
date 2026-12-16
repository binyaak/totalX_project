import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(



 appBar: AppBar(
  backgroundColor: const Color.fromRGBO(16, 14, 9, 1),
  elevation: 0,
  automaticallyImplyLeading: false,
  titleSpacing: 10,
  title: Row(
    children: [
      Image.asset(
        'asset/location.png',
        width: 15,
        height: 15,
      ),
      const SizedBox(width: 3),
      const Text(
        'Kozhikode,kerala',
        style: TextStyle(
          fontFamily: 'Montserrat',
          fontWeight: FontWeight.w500,
          fontSize: 14,
          height: 1.0,
          color: Colors.white,
        ),
      ),
    ],
  ),

),
      
    );
  }
}