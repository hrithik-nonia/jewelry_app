import 'package:flutter/material.dart';

import 'user_data_component.dart';

class InvoiceSettingsComponent extends StatelessWidget {
  const InvoiceSettingsComponent({
    super.key,
    required this.invoicePrefixController,
    required this.termsController,
  });

  final TextEditingController invoicePrefixController;
  final TextEditingController termsController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SettingsSectionHeading('INVOICE SETTINGS'),
        const SizedBox(height: 12),
        SettingsSectionCard(
          children: [
            SettingsTextField(
              controller: invoicePrefixController,
              label: 'Invoice Number Prefix / Format',
              hint: 'e.g. ABJ-2026-',
              icon: Icons.receipt_long_outlined,
            ),
            const SizedBox(height: 14),
            SettingsTextField(
              controller: termsController,
              label: 'Terms & Conditions',
              hint: 'Enter invoice terms and conditions...',
              minLines: 3,
              maxLines: 5,
              keyboardType: TextInputType.multiline,
            ),
          ],
        ),
      ],
    );
  }
}
