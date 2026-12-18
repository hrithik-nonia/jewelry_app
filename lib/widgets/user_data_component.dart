import 'package:flutter/material.dart';

class UserDataComponent extends StatelessWidget {
  const UserDataComponent({
    super.key,
    required this.shopNameController,
    required this.addressController,
    required this.contactController,
    required this.emailController,
  });

  final TextEditingController shopNameController;
  final TextEditingController addressController;
  final TextEditingController contactController;
  final TextEditingController emailController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SettingsSectionHeading('SHOP DETAILS'),
        const SizedBox(height: 12),
        SettingsSectionCard(
          children: [
            SettingsTextField(
              controller: shopNameController,
              label: 'Shop Name',
              hint: 'Enter shop name',
              icon: Icons.storefront_outlined,
            ),
            const SizedBox(height: 14),
            SettingsTextField(
              controller: addressController,
              label: 'Address',
              hint: 'Enter shop address',
              icon: Icons.location_on_outlined,
              maxLines: 2,
            ),
            const SizedBox(height: 14),
            SettingsTextField(
              controller: contactController,
              label: 'Contact Number(s)',
              hint: 'e.g. +91 98765 43210',
              icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 14),
            SettingsTextField(
              controller: emailController,
              label: 'Email (optional)',
              hint: 'e.g. contact@abjewellers.com',
              icon: Icons.email_outlined,
              keyboardType: TextInputType.emailAddress,
            ),
          ],
        ),
      ],
    );
  }
}

// Shared settings UI widgets used by the four settings components.
class SettingsSectionHeading extends StatelessWidget {
  const SettingsSectionHeading(this.title, {super.key});

  final String title;

  static const Color _goldPrimary = Color(0xFFD4AF37);
  static const Color _textSecondary = Color(0xFFA7A093);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 18, height: 1.5, color: _goldPrimary),
        const SizedBox(width: 8),
        Text(
          title,
          style: const TextStyle(
            color: _textSecondary,
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.8,
          ),
        ),
      ],
    );
  }
}

class SettingsSectionCard extends StatelessWidget {
  const SettingsSectionCard({super.key, required this.children});

  final List<Widget> children;

  static const Color _surfaceElevated = Color(0xFF15141B);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: _surfaceElevated,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0x33D4AF37), width: 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x26000000),
            blurRadius: 14,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }
}

class SettingsTextField extends StatelessWidget {
  const SettingsTextField({
    super.key,
    required this.controller,
    required this.label,
    required this.hint,
    this.icon,
    this.keyboardType = TextInputType.text,
    this.textCapitalization = TextCapitalization.none,
    this.minLines = 1,
    this.maxLines = 1,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData? icon;
  final TextInputType keyboardType;
  final TextCapitalization textCapitalization;
  final int minLines;
  final int maxLines;

  static const Color _bgDeep = Color(0xFF0A0A0E);
  static const Color _goldPrimary = Color(0xFFD4AF37);
  static const Color _goldLight = Color(0xFFF6E299);
  static const Color _textPrimary = Color(0xFFF7F4EC);
  static const Color _textSecondary = Color(0xFFA7A093);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textCapitalization: textCapitalization,
      minLines: minLines,
      maxLines: maxLines,
      style: const TextStyle(
        color: _textPrimary,
        fontSize: 14.5,
        fontWeight: FontWeight.w500,
      ),
      cursorColor: _goldPrimary,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        labelStyle: const TextStyle(color: _textSecondary, fontSize: 13.5),
        floatingLabelStyle: const TextStyle(
          color: _goldLight,
          fontSize: 13.5,
          fontWeight: FontWeight.w600,
        ),
        hintStyle: const TextStyle(color: Color(0x66A7A093), fontSize: 13.5),
        prefixIcon: icon != null
            ? Icon(icon, color: _goldPrimary, size: 20)
            : null,
        filled: true,
        fillColor: _bgDeep,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0x2ED4AF37), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: _goldPrimary, width: 1.4),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.redAccent, width: 1.4),
        ),
      ),
    );
  }
}
