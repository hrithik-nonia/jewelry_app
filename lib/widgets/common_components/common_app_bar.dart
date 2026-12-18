import 'package:flutter/material.dart';

class CommonAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CommonAppBar({super.key, required this.title});

  final String title;

  static const Color _bgDeep = Color(0xFF0A0A0E);
  static const Color _goldLight = Color(0xFFF6E299);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: _bgDeep,
      elevation: 0,
      scrolledUnderElevation: 0,
      leading: IconButton(
        onPressed: () => Navigator.of(context).maybePop(),
        icon: const Icon(
          Icons.arrow_back_ios_new_rounded,
          color: _goldLight,
          size: 20,
        ),
        tooltip: 'Back',
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: _goldLight,
          fontSize: 20,
          fontFamily: 'serif',
          fontWeight: FontWeight.w700,
          letterSpacing: 0.4,
        ),
      ),
      bottom: const PreferredSize(
        preferredSize: Size.fromHeight(1),
        child: Divider(height: 1, thickness: 1, color: Color(0x26D4AF37)),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 1);
}
