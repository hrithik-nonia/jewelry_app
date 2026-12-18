import 'package:flutter/material.dart';

import 'user_data_component.dart';

class GstDetailsComponent extends StatelessWidget {
  const GstDetailsComponent({
    super.key,
    required this.gstinController,
    required this.cgstController,
    required this.sgstController,
    required this.igstController,
  });

  final TextEditingController gstinController;
  final TextEditingController cgstController;
  final TextEditingController sgstController;
  final TextEditingController igstController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SettingsSectionHeading('GST DETAILS'),
        const SizedBox(height: 12),
        SettingsSectionCard(
          children: [
            SettingsTextField(
              controller: gstinController,
              label: 'GSTIN Number',
              hint: '15-digit GSTIN',
              icon: Icons.verified_outlined,
              textCapitalization: TextCapitalization.characters,
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Expanded(
                  child: SettingsTextField(
                    controller: cgstController,
                    label: 'CGST %',
                    hint: '1.5',
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SettingsTextField(
                    controller: sgstController,
                    label: 'SGST %',
                    hint: '1.5',
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: SettingsTextField(
                    controller: igstController,
                    label: 'IGST %',
                    hint: '3.0',
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
