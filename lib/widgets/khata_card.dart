import 'package:flutter/material.dart';

class KhataCard extends StatelessWidget {
  const KhataCard({super.key, required this.onTap});

  final VoidCallback onTap;

  static const Color _cardDarkTop = Color(0xFF1F1C27);
  static const Color _cardDarkBottom = Color(0xFF14121A);
  static const Color _goldLight = Color(0xFFF6E299);
  static const Color _goldPrimary = Color(0xFFD4AF37);
  static const Color _textSecondary = Color(0xFFA7A093);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(22),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_cardDarkTop, _cardDarkBottom],
        ),
        border: Border.all(color: const Color(0x66D4AF37), width: 1.2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x26D4AF37),
            blurRadius: 20,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          mouseCursor: SystemMouseCursors.click,
          borderRadius: BorderRadius.circular(22),
          splashColor: const Color(0x22D4AF37),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0x33F6E299), Color(0x1AD4AF37)],
                    ),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0x66D4AF37),
                      width: 1,
                    ),
                  ),
                  child: const Icon(
                    Icons.menu_book_rounded,
                    color: _goldLight,
                    size: 27,
                  ),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Khata',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: _goldLight,
                          fontSize: 19,
                          fontFamily: 'serif',
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.4,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Manage customer accounts and pending payments.',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: _textSecondary,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w400,
                          height: 1.35,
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
                    color: const Color(0x1AD4AF37),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                      color: const Color(0x40D4AF37),
                      width: 0.8,
                    ),
                  ),
                  child: const Icon(
                    Icons.arrow_forward_ios_rounded,
                    color: _goldPrimary,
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
