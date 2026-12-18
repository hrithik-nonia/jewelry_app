import 'package:flutter/material.dart';

class ShopHeader extends StatelessWidget {
  const ShopHeader({super.key, required this.onSettingsTap});

  final VoidCallback onSettingsTap;

  static const Color _goldPrimary = Color(0xFFD4AF37);
  static const Color _goldLight = Color(0xFFF6E299);
  static const Color _darkBg = Color(0xFF0A0A0E);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          'assets/images/logo.png',
          width: 44,
          height: 44,
          fit: BoxFit.contain,
        ),
        const SizedBox(width: 12),
        const Expanded(
          child: Text(
            'Anusha Burman Jewellers',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: _goldLight,
              fontSize: 20,
              fontFamily: 'serif',
              fontWeight: FontWeight.w700,
              letterSpacing: 0.4,
              height: 1.2,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: _darkBg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: const Color(0x55D4AF37), width: 1),
            boxShadow: const [
              BoxShadow(
                color: Color(0x26D4AF37),
                blurRadius: 12,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onSettingsTap,
              mouseCursor: SystemMouseCursors.click,
              borderRadius: BorderRadius.circular(14),
              splashColor: const Color(0x26D4AF37),
              highlightColor: const Color(0x14D4AF37),
              child: const Center(
                child: Icon(
                  Icons.settings_outlined,
                  color: _goldPrimary,
                  size: 22,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
