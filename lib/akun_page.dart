import 'package:flutter/material.dart';
import 'profile_screen.dart';

class AkunPage extends StatelessWidget {
  const AkunPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: Color(0xFFF5F6FA),
      body: ProfileScreen(),
    );
  }
}
