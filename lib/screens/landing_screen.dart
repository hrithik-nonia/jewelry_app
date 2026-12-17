import 'package:flutter/material.dart';

// components imports
import '../widgets/shop_header.dart';
import '../widgets/notification_scetion.dart';
import '../widgets/gst_maker_card.dart';
import '../widgets/khata_card.dart';

// pages imports
import 'gst_billing_screen.dart';
import 'khata_screen.dart';

class LandingScreen extends StatefulWidget {
  const LandingScreen({super.key});

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  static const Color _bgDeep = Color(0xFF0A0A0E);
  static const Color _bgElevated = Color(0xFF15141B);
  static const Color _goldPrimary = Color(0xFFD4AF37);
  static const Color _textSecondary = Color(0xFFA7A093);

  // Feature Snackbar
  void _showFeatureSnackBar(String featureName) {
    final messenger = ScaffoldMessenger.of(context);

    messenger.hideCurrentSnackBar();

    messenger.showSnackBar(
      SnackBar(
        content: Text(
          '$featureName selected',
          style: const TextStyle(
            color: _bgDeep,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
        backgroundColor: _goldPrimary,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  // Settings Dialog
  void _openSettingsDialog() {
    showDialog<void>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          backgroundColor: _bgElevated,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0x4DD4AF37), width: 1),
          ),
          title: const Text(
            'Settings',
            style: TextStyle(
              color: Color(0xFFF6E299),
              fontFamily: 'serif',
              fontWeight: FontWeight.w600,
              letterSpacing: 0.5,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
              style: TextButton.styleFrom(foregroundColor: _goldPrimary),
              child: const Text(
                'Close',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.4,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  // Main Landing Screen
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDeep,
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0E0D14), _bgDeep, Color(0xFF121017)],
          ),
        ),
        child: Stack(
          children: [
            // Background Golden Glow
            Positioned(
              top: -90,
              right: -70,
              child: IgnorePointer(
                child: Container(
                  width: 240,
                  height: 240,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [Color(0x1FD4AF37), Color(0x00D4AF37)],
                    ),
                  ),
                ),
              ),
            ),

            // Bottom Watermark
            const Positioned(
              bottom: 24,
              left: 0,
              right: 0,
              child: IgnorePointer(child: Center(child: _AbjWatermark())),
            ),

            // Main Content
            SafeArea(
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
          ],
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

// Bottom ABJ Watermark
class _AbjWatermark extends StatelessWidget {
  const _AbjWatermark();

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: 0.11,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 158,
            height: 158,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFD4AF37), width: 2),
            ),
            padding: const EdgeInsets.all(8),

            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFF6E299), width: 1),
              ),
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.diamond_outlined,
                    color: Color(0xFFD4AF37),
                    size: 20,
                  ),

                  SizedBox(height: 4),

                  Text(
                    'ABJ',
                    style: TextStyle(
                      color: Color(0xFFF6E299),
                      fontSize: 42,
                      fontFamily: 'serif',
                      fontWeight: FontWeight.w700,
                      letterSpacing: 5,
                      height: 1.0,
                    ),
                  ),

                  SizedBox(height: 6),

                  Text(
                    'EST. HERITAGE',
                    style: TextStyle(
                      color: Color(0xFFD4AF37),
                      fontSize: 9,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 3,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
