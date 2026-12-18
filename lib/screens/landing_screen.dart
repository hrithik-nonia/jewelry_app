import 'package:flutter/material.dart';

// Components imports
import '../widgets/landing_page_components/shop_header.dart';
import '../widgets/landing_page_components/notification_scetion.dart';
import '../widgets/landing_page_components/gst_maker_card.dart';
import '../widgets/landing_page_components/khata_card.dart';
import '../widgets/common_components/common_page_background.dart';

// Pages imports
import 'gst_billing_screen.dart';
import 'khata_screen.dart';
import 'settings_screen.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  static const Color _bgDeep = Color(0xFF0A0A0E);
  static const Color _goldPrimary = Color(0xFFD4AF37);
  static const Color _textSecondary = Color(0xFFA7A093);

  // Settings Navigation
  void _openSettingsDialog() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SettingsScreen()),
    );
  }

  // Main Landing Screen
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDeep,
      body: CommonPageBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header Component
                ShopHeader(onSettingsTap: _openSettingsDialog),

                const SizedBox(height: 24),

                // Payment Alerts Heading
                _buildSectionLabel('PAYMENT ALERTS'),

                const SizedBox(height: 10),

                // Notification Component
                PaymentAlertCard(),

                const SizedBox(height: 26),

                // Operations Heading
                _buildSectionLabel('OPERATIONS'),

                const SizedBox(height: 12),

                // GST Maker Component
                GstMakerCard(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const GstBillingScreen(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 16),

                // Khata Component
                KhataCard(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const KhataScreen(),
                      ),
                    );
                  },
                ),

                const SizedBox(height: 120),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Section Heading
  Widget _buildSectionLabel(String label) {
    return Row(
      children: [
        Container(width: 18, height: 1.5, color: _goldPrimary),

        const SizedBox(width: 8),

        Text(
          label,
          style: const TextStyle(
            color: _textSecondary,
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.8,
          ),
        ),
      ],
    );
  }
}
