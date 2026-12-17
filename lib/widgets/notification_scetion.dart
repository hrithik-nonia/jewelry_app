import 'package:flutter/material.dart';

class PaymentAlertCard extends StatelessWidget {
  const PaymentAlertCard({super.key});

  static const Color _cardBackground = Color(0xFF191720);
  static const Color _goldAccent = Color(0xFFD4AF37);
  static const Color _lightText = Color(0xFFF7F4EC);
  static const Color _secondaryText = Color(0xFFA7A093);
  static const Color _alertAmber = Color(0xFFE5A93B);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: _cardBackground,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0x4DE5A93B), width: 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1AE5A93B),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: const Color(0x1FE5A93B),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0x55E5A93B), width: 1),
            ),
            child: const Icon(
              Icons.notifications_active_outlined,
              color: _alertAmber,
              size: 21,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Expanded(
                      child: Text(
                        'Rajeshwari Devi',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: _lightText,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0x26E5A93B),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(0x66E5A93B),
                          width: 0.8,
                        ),
                      ),
                      child: const Text(
                        '12 days overdue',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: _alertAmber,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.2,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                const Text.rich(
                  TextSpan(
                    text: 'Pending Payment: ',
                    style: TextStyle(
                      color: _secondaryText,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                    children: [
                      TextSpan(
                        text: '₹48,500',
                        style: TextStyle(
                          color: _goldAccent,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
