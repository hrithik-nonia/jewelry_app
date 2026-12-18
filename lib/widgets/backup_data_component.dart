import 'package:flutter/material.dart';

import 'user_data_component.dart';

class BackupDataComponent extends StatelessWidget {
  const BackupDataComponent({super.key, required this.onBackup});

  final VoidCallback onBackup;

  static const Color _goldPrimary = Color(0xFFD4AF37);
  static const Color _goldLight = Color(0xFFF6E299);
  static const Color _textPrimary = Color(0xFFF7F4EC);
  static const Color _textSecondary = Color(0xFFA7A093);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SettingsSectionHeading('BACKUP'),
        const SizedBox(height: 12),
        SettingsSectionCard(
          children: [
            Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: const Color(0x1AD4AF37),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: const Color(0x4DD4AF37),
                      width: 1,
                    ),
                  ),
                  child: const Icon(
                    Icons.cloud_upload_outlined,
                    color: _goldPrimary,
                    size: 21,
                  ),
                ),
                const SizedBox(width: 14),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Data Backup',
                        style: TextStyle(
                          color: _textPrimary,
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Last backup: 18 Dec 2026, 03:30 PM',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: _textSecondary,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: onBackup,
                icon: const Icon(Icons.backup_outlined, size: 18),
                label: const Text(
                  'Backup Now',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.4,
                  ),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: _goldLight,
                  side: const BorderSide(color: _goldPrimary, width: 1.2),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
