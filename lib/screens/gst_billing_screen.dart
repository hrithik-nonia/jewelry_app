import 'package:flutter/material.dart';

class GstBillingScreen extends StatelessWidget {
  const GstBillingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF15141B),
        foregroundColor: const Color(0xFFF6E299),
        title: const Text(
          'GST Maker',
          style: TextStyle(fontFamily: 'serif', fontWeight: FontWeight.w600),
        ),
      ),
      body: const SizedBox.expand(),
    );
  }
}
