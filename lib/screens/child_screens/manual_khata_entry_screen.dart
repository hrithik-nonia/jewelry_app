import 'package:flutter/material.dart';

import '../../widgets/common_components/common_app_bar.dart';
import '../../widgets/common_components/common_page_background.dart';

class ManualKhataEntryScreen extends StatefulWidget {
  const ManualKhataEntryScreen({super.key});

  @override
  State<ManualKhataEntryScreen> createState() => _ManualKhataEntryScreenState();
}

class _ManualKhataEntryScreenState extends State<ManualKhataEntryScreen> {
  static const Color _bgDeep = Color(0xFF0A0A0E);
  static const Color _surfaceElevated = Color(0xFF15141B);
  static const Color _goldPrimary = Color(0xFFD4AF37);
  static const Color _goldLight = Color(0xFFF6E299);
  static const Color _goldDeep = Color(0xFF9F7A1A);
  static const Color _textPrimary = Color(0xFFF7F4EC);
  static const Color _textSecondary = Color(0xFFA7A093);

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  late final TextEditingController _customerNameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _itemController;
  late final TextEditingController _totalAmountController;
  late final TextEditingController _amountPaidController;
  late final TextEditingController _dueAmountController;
  late final TextEditingController _dateController;

  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();

    _customerNameController = TextEditingController();
    _phoneController = TextEditingController();
    _itemController = TextEditingController();
    _totalAmountController = TextEditingController();
    _amountPaidController = TextEditingController();
    _dueAmountController = TextEditingController();
    _dateController = TextEditingController(text: _formatDate(_selectedDate));
  }

  @override
  void dispose() {
    _customerNameController.dispose();
    _phoneController.dispose();
    _itemController.dispose();
    _totalAmountController.dispose();
    _amountPaidController.dispose();
    _dueAmountController.dispose();
    _dateController.dispose();

    super.dispose();
  }

  // Date Formatter
  String _formatDate(DateTime date) {
    final String day = date.day.toString().padLeft(2, '0');
    final String month = date.month.toString().padLeft(2, '0');

    return '$day/$month/${date.year}';
  }

  // Automatic Due Amount Calculation
  void _updateDueAmount() {
    final double total =
        double.tryParse(_totalAmountController.text.trim()) ?? 0;

    final double paid = double.tryParse(_amountPaidController.text.trim()) ?? 0;

    final double due = (total - paid) < 0 ? 0 : (total - paid);

    if (_totalAmountController.text.trim().isEmpty &&
        _amountPaidController.text.trim().isEmpty) {
      _dueAmountController.clear();
      return;
    }

    _dueAmountController.text = due % 1 == 0
        ? due.toInt().toString()
        : due.toStringAsFixed(2);
  }

  // Date Picker
  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: _goldPrimary,
              onPrimary: _bgDeep,
              surface: _surfaceElevated,
              onSurface: _textPrimary,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked == null || !mounted) {
      return;
    }

    setState(() {
      _selectedDate = picked;
      _dateController.text = _formatDate(picked);
    });
  }

  // Save Entry
  void _saveEntry() {}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDeep,

      // Common Header
      appBar: const CommonAppBar(title: 'Manual Khata Entry'),

      // Common Background
      body: CommonPageBackground(
        child: SafeArea(
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Form Card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: _surfaceElevated,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: const Color(0x33D4AF37),
                        width: 1,
                      ),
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
                      children: [
                        // Customer Name
                        _buildField(
                          controller: _customerNameController,
                          label: 'Customer Name',
                          hint: 'Enter customer full name',
                          icon: Icons.person_outline_rounded,
                        ),

                        const SizedBox(height: 14),

                        // Phone Number
                        _buildField(
                          controller: _phoneController,
                          label: 'Phone Number',
                          hint: 'e.g. +91 98765 43210',
                          icon: Icons.phone_outlined,
                          keyboardType: TextInputType.phone,
                        ),

                        const SizedBox(height: 14),

                        // Item Description
                        _buildField(
                          controller: _itemController,
                          label: 'Item / Description',
                          hint: 'e.g. 22K Gold Bangles',
                          icon: Icons.diamond_outlined,
                          maxLines: 2,
                        ),

                        const SizedBox(height: 14),

                        // Total Amount & Amount Paid
                        Row(
                          children: [
                            Expanded(
                              child: _buildField(
                                controller: _totalAmountController,
                                label: 'Total Amount',
                                hint: '0.00',
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                      decimal: true,
                                    ),
                                onChanged: (_) => _updateDueAmount(),
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: _buildField(
                                controller: _amountPaidController,
                                label: 'Amount Paid',
                                hint: '0.00',
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                      decimal: true,
                                    ),
                                onChanged: (_) => _updateDueAmount(),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 14),

                        // Due Amount
                        _buildField(
                          controller: _dueAmountController,
                          label: 'Due Amount',
                          hint: '0.00',
                          icon: Icons.account_balance_wallet_outlined,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                        ),

                        const SizedBox(height: 14),

                        // Date
                        _buildField(
                          controller: _dateController,
                          label: 'Date',
                          hint: 'DD/MM/YYYY',
                          icon: Icons.calendar_today_outlined,
                          readOnly: true,
                          onTap: _pickDate,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 26),

                  // Save Entry Button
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
                        onTap: _saveEntry,
                        borderRadius: BorderRadius.circular(16),
                        splashColor: const Color(0x260A0A0E),
                        child: const Padding(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          child: Center(
                            child: Text(
                              'Save Entry',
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
      ),
    );
  }

  // Reusable Text Field
  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
    bool readOnly = false,
    VoidCallback? onTap,
    ValueChanged<String>? onChanged,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      readOnly: readOnly,
      onTap: onTap,
      onChanged: onChanged,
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
      ),
    );
  }
}
