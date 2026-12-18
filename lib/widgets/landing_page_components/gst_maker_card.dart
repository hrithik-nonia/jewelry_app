import 'package:flutter/material.dart';

class GstMakerCard extends StatelessWidget {
  const GstMakerCard({super.key, required this.onTap});

  final VoidCallback onTap;

  static const Color _bgDeep = Color(0xFF0A0A0E);
  static const Color _goldLight = Color(0xFFF6E299);
  static const Color _goldPrimary = Color(0xFFD4AF37);
  static const Color _goldDeep = Color(0xFF9F7A1A);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_goldLight, _goldPrimary, _goldDeep],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x40D4AF37),
            blurRadius: 24,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          mouseCursor: SystemMouseCursors.click,
          borderRadius: BorderRadius.circular(22),
          splashColor: const Color(0x260A0A0E),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: const Color(0x240A0A0E),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0x330A0A0E),
                      width: 1,
                    ),
                  ),
                  child: const Icon(
                    Icons.receipt_long_rounded,
                    color: _bgDeep,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'GST Maker',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: _bgDeep,
                          fontSize: 19,
                          fontFamily: 'serif',
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.3,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Create and manage GST bills.',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: Color(0xCC0A0A0E),
                          fontSize: 13.5,
                          fontWeight: FontWeight.w600,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 10),
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: const Color(0x1F0A0A0E),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: _bgDeep,
                    size: 16,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
