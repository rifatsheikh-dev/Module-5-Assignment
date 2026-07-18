import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF5FB),
      appBar: AppBar(
        backgroundColor: Colors.amber,
        elevation: 0,
        title: const Text(
          "My Profile",
          style: TextStyle(color: Colors.black),
        ),
        actions: const [
          Icon(Icons.add, color: Colors.black),
          SizedBox(width: 15),
          Icon(Icons.settings, color: Colors.black),
          SizedBox(width: 15),
          Icon(Icons.call, color: Colors.black),
          SizedBox(width: 15),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: const [
            SizedBox(height: 20),

            // First Card
            CircleIcon(
              icon: Icons.icecream_outlined,
              text: "Ice cream is very delicious right?",
            ),

            SizedBox(height: 40),

            // Second Card
            CircleIcon(
              icon: Icons.code,
              text: "Programming is not boring if you love it",
            ),
          ],
        ),
      ),
    );
  }
}

class CircleIcon extends StatelessWidget {
  final IconData icon;
  final String text;

  const CircleIcon({
    super.key,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 75,
          backgroundColor: Color(0xFFEADCFB),
          child: Icon(
            icon,
            size: 70,
            color: Color(0xFF311B92),
          ),
        ),
        SizedBox(height: 15),
        Text(
          text,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}