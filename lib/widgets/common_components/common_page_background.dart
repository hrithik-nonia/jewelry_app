import 'package:flutter/material.dart';

class CommonPageBackground extends StatelessWidget {
  const CommonPageBackground({super.key, required this.child});

  final Widget child;

  static const Color _bgDeep = Color(0xFF0A0A0E);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF0E0D14), _bgDeep, Color(0xFF121017)],
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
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

          // Bottom ABJ Watermark
          const Positioned(
            bottom: 24,
            left: 0,
            right: 0,
            child: IgnorePointer(child: Center(child: _AbjWatermark())),
          ),

          // Page Content
          child,
        ],
      ),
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
