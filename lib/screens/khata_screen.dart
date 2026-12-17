import 'package:flutter/material.dart';

class KhataScreen extends StatelessWidget {
  const KhataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0E),

      appBar: AppBar(
        backgroundColor: const Color(0xFF15141B),
        foregroundColor: const Color(0xFFF6E299),
        elevation: 0,

        title: const Text(
          'Khata',
          style: TextStyle(fontFamily: 'serif', fontWeight: FontWeight.w600),
        ),
      ),

      body: const SizedBox.expand(),
    );
  }
}
