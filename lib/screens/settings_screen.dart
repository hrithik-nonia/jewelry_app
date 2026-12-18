import 'package:flutter/material.dart';

import '../widgets/setting_page_components/backup_data_component.dart';
import '../widgets/setting_page_components/gst_detail_component.dart';
import '../widgets/setting_page_components/invoice_settings_component.dart';
import '../widgets/setting_page_components/user_data_component.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  static const Color _bgDeep = Color(0xFF0A0A0E);
  static const Color _goldLight = Color(0xFFF6E299);
  static const Color _goldPrimary = Color(0xFFD4AF37);
  static const Color _goldDeep = Color(0xFF9F7A1A);

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late final TextEditingController _shopNameController;
  late final TextEditingController _addressController;
  late final TextEditingController _contactController;
  late final TextEditingController _emailController;
  late final TextEditingController _gstinController;
  late final TextEditingController _cgstController;
  late final TextEditingController _sgstController;
  late final TextEditingController _igstController;
  late final TextEditingController _invoicePrefixController;
  late final TextEditingController _termsController;

  @override
  void initState() {
    super.initState();
    _shopNameController = TextEditingController(text: 'Anuja Barman Jewellers');
    _addressController = TextEditingController();
    _contactController = TextEditingController();
    _emailController = TextEditingController();
    _gstinController = TextEditingController();
    _cgstController = TextEditingController(text: '1.5');
    _sgstController = TextEditingController(text: '1.5');
    _igstController = TextEditingController(text: '3.0');
    _invoicePrefixController = TextEditingController(text: 'ABJ-2026-');
    _termsController = TextEditingController();
  }

  @override
  void dispose() {
    _shopNameController.dispose();
    _addressController.dispose();
    _contactController.dispose();
    _emailController.dispose();
    _gstinController.dispose();
    _cgstController.dispose();
    _sgstController.dispose();
    _igstController.dispose();
    _invoicePrefixController.dispose();
    _termsController.dispose();
    super.dispose();
  }

  void _backupNow() {}

  void _saveSettings() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDeep,
      appBar: AppBar(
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
        title: const Text(
          'Settings',
          style: TextStyle(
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
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                UserDataComponent(
                  shopNameController: _shopNameController,
                  addressController: _addressController,
                  contactController: _contactController,
                  emailController: _emailController,
                ),
                const SizedBox(height: 24),
                GstDetailsComponent(
                  gstinController: _gstinController,
                  cgstController: _cgstController,
                  sgstController: _sgstController,
                  igstController: _igstController,
                ),
                const SizedBox(height: 24),
                InvoiceSettingsComponent(
                  invoicePrefixController: _invoicePrefixController,
                  termsController: _termsController,
                ),
                const SizedBox(height: 24),
                BackupDataComponent(onBackup: _backupNow),
                const SizedBox(height: 28),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [_goldLight, _goldPrimary, _goldDeep],
                    ),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x40D4AF37),
                        blurRadius: 20,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: _saveSettings,
                      borderRadius: BorderRadius.circular(16),
                      splashColor: const Color(0x260A0A0E),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 16),
                        child: Center(
                          child: Text(
                            'Save',
                            style: TextStyle(
                              color: _bgDeep,
                              fontSize: 16,
                              fontFamily: 'serif',
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                      ),
                    ),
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
