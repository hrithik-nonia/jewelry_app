import 'package:flutter/material.dart';

class CaptureOptionsSheet extends StatelessWidget {
  const CaptureOptionsSheet({
    super.key,
    required this.onCameraTap,
    required this.onGalleryTap,
  });

  final VoidCallback onCameraTap;
  final VoidCallback onGalleryTap;

  static const Color _bgDeep = Color(0xFF0A0A0E);
  static const Color _surfaceElevated = Color(0xFF15141B);
  static const Color _goldPrimary = Color(0xFFD4AF37);
  static const Color _goldLight = Color(0xFFF6E299);
  static const Color _textPrimary = Color(0xFFF7F4EC);
  static const Color _textSecondary = Color(0xFFA7A093);

  // Show Bottom Sheet
  static void show(
    BuildContext context, {
    required VoidCallback onCameraTap,
    required VoidCallback onGalleryTap,
  }) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: _surfaceElevated,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
        side: BorderSide(color: Color(0x40D4AF37), width: 1),
      ),
      builder: (BuildContext sheetContext) {
        return CaptureOptionsSheet(
          onCameraTap: () {
            Navigator.of(sheetContext).pop();
            onCameraTap();
          },
          onGalleryTap: () {
            Navigator.of(sheetContext).pop();
            onGalleryTap();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Bottom Sheet Handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0x4DA7A093),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Heading
            const Text(
              'Select Bill Source',
              style: TextStyle(
                color: _goldLight,
                fontSize: 18,
                fontFamily: 'serif',
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
              ),
            ),

            const SizedBox(height: 14),

            // Camera Option
            _buildSheetOption(
              icon: Icons.camera_alt_outlined,
              title: 'Take Photo',
              subtitle: 'Capture bill using device camera',
              onTap: onCameraTap,
            ),

            const SizedBox(height: 10),

            // Gallery Option
            _buildSheetOption(
              icon: Icons.photo_library_outlined,
              title: 'Upload from Gallery',
              subtitle: 'Choose an existing bill image',
              onTap: onGalleryTap,
            ),
          ],
        ),
      ),
    );
  }

  // Individual Sheet Option
  Widget _buildSheetOption({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: _bgDeep,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0x33D4AF37), width: 1),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          splashColor: const Color(0x22D4AF37),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0x1AD4AF37),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, color: _goldPrimary, size: 22),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: _textPrimary,
                          fontSize: 15.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 3),

                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: _textSecondary,
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                ),

                const Icon(
                  Icons.chevron_right_rounded,
                  color: _goldPrimary,
                  size: 22,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
