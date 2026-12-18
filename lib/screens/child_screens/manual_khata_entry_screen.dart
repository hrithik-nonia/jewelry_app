import 'package:flutter/material.dart';

import '../../widgets/common_components/common_app_bar.dart';
import '../../widgets/common_components/common_page_background.dart';

// Entry Modes
enum ManualEntryMode { gst, khata }

class ManualEntryScreen extends StatefulWidget {
  const ManualEntryScreen({
    super.key,
    required this.mode,
    this.itemOptions = const [],
  });

  final ManualEntryMode mode;

  // Items received from Settings
  final List<String> itemOptions;

  @override
  State<ManualEntryScreen> createState() => _ManualEntryScreenState();
}

class _ManualEntryScreenState extends State<ManualEntryScreen> {
  static const Color _bgDeep = Color(0xFF0A0A0E);
  static const Color _surfaceElevated = Color(0xFF15141B);
  static const Color _goldPrimary = Color(0xFFD4AF37);
  static const Color _goldLight = Color(0xFFF6E299);
  static const Color _goldDeep = Color(0xFF9F7A1A);
  static const Color _textPrimary = Color(0xFFF7F4EC);
  static const Color _textSecondary = Color(0xFFA7A093);

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Form Controllers

  late final TextEditingController _invoiceNumberController;
  late final TextEditingController _dateController;

  late final TextEditingController _customerNameController;
  late final TextEditingController _addressController;
  late final TextEditingController _contactController;
  late final TextEditingController _emailController;

  late final TextEditingController _weightController;
  late final TextEditingController _ratePerGramController;
  late final TextEditingController _makingChargesController;
  late final TextEditingController _discountController;
  late final TextEditingController _netAmountController;

  // Khata Payment Controllers

  late final TextEditingController _paymentTotalController;
  late final TextEditingController _amountPaidController;
  late final TextEditingController _dueAmountController;

  DateTime _selectedDate = DateTime.now();

  String? _selectedItem;

  // Check Current Form Mode
  bool get _isGstMode => widget.mode == ManualEntryMode.gst;

  bool get _isKhataMode => widget.mode == ManualEntryMode.khata;

  @override
  void initState() {
    super.initState();

    // Invoice / Estimate Number
    _invoiceNumberController = TextEditingController(
      text: 'EST-${DateTime.now().millisecondsSinceEpoch}',
    );

    // Today's Date
    _dateController = TextEditingController(text: _formatDate(_selectedDate));

    // Customer Details
    _customerNameController = TextEditingController();
    _addressController = TextEditingController();
    _contactController = TextEditingController();
    _emailController = TextEditingController();

    // Item Details
    _weightController = TextEditingController();
    _ratePerGramController = TextEditingController();
    _makingChargesController = TextEditingController();
    _discountController = TextEditingController();
    _netAmountController = TextEditingController();

    // Khata Payment Details
    _paymentTotalController = TextEditingController();
    _amountPaidController = TextEditingController();
    _dueAmountController = TextEditingController();
  }

  @override
  void dispose() {
    _invoiceNumberController.dispose();
    _dateController.dispose();

    _customerNameController.dispose();
    _addressController.dispose();
    _contactController.dispose();
    _emailController.dispose();

    _weightController.dispose();
    _ratePerGramController.dispose();
    _makingChargesController.dispose();
    _discountController.dispose();
    _netAmountController.dispose();

    _paymentTotalController.dispose();
    _amountPaidController.dispose();
    _dueAmountController.dispose();

    super.dispose();
  }

  // Date Formatter
  String _formatDate(DateTime date) {
    final String day = date.day.toString().padLeft(2, '0');
    final String month = date.month.toString().padLeft(2, '0');

    return '$day/$month/${date.year}';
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

  // Format Amount
  String _formatAmount(double amount) {
    return amount % 1 == 0
        ? amount.toInt().toString()
        : amount.toStringAsFixed(2);
  }

  // Automatic Payment Calculation (Khata Only)
  void _updatePaymentAmounts(String value) {
    final String totalText = _netAmountController.text.trim();
    final String paidText = _amountPaidController.text.trim();

    final double total = double.tryParse(totalText) ?? 0;

    final double paid = double.tryParse(paidText) ?? 0;

    if (totalText.isEmpty) {
      _paymentTotalController.clear();
      _dueAmountController.clear();
      return;
    }

    // Total Amount comes from Net Amount
    _paymentTotalController.text = _formatAmount(total);

    // Automatic Due Calculation
    final double due = (total - paid).clamp(0, double.infinity).toDouble();

    _dueAmountController.text = _formatAmount(due);
  }

  // Save Khata Entry
  void _saveEntry() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // TODO: Save Khata Entry to Database
  }

  // Generate GST Paper
  void _generateGstPaper() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // TODO: Generate GST Invoice PDF
  }

  // Primary Action
  void _handlePrimaryAction() {
    if (_isGstMode) {
      _generateGstPaper();
    } else {
      _saveEntry();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDeep,

      // Common Header
      appBar: CommonAppBar(
        title: _isGstMode ? 'Manual GST Entry' : 'Manual Khata Entry',
      ),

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
                  // =====================================
                  // CUSTOMER & ITEM DETAILS
                  // =====================================

                  _buildFormCard(
                    children: [
                      // 1. Invoice / Estimate Number
                      _buildField(
                        controller: _invoiceNumberController,
                        label: 'Invoice / Estimate No.',
                        hint: 'Auto generated number',
                        icon: Icons.receipt_long_outlined,
                        textCapitalization: TextCapitalization.characters,
                      ),

                      const SizedBox(height: 14),

                      // 2. Date
                      _buildField(
                        controller: _dateController,
                        label: 'Date',
                        hint: 'DD/MM/YYYY',
                        icon: Icons.calendar_today_outlined,
                        readOnly: true,
                        onTap: _pickDate,
                      ),

                      const SizedBox(height: 14),

                      // 3. Customer Name
                      _buildField(
                        controller: _customerNameController,
                        label: 'Customer Name',
                        hint: 'Enter customer full name',
                        icon: Icons.person_outline_rounded,
                      ),

                      const SizedBox(height: 14),

                      // 4. Address
                      _buildField(
                        controller: _addressController,
                        label: 'Address',
                        hint: 'Enter customer address',
                        icon: Icons.location_on_outlined,
                        maxLines: 2,
                      ),

                      const SizedBox(height: 14),

                      // 5. Contact
                      _buildField(
                        controller: _contactController,
                        label: 'Contact',
                        hint: 'Enter phone number',
                        icon: Icons.phone_outlined,
                        keyboardType: TextInputType.phone,
                      ),

                      const SizedBox(height: 14),

                      // 6. Email
                      _buildField(
                        controller: _emailController,
                        label: 'Email',
                        hint: 'Enter email address',
                        icon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                      ),

                      const SizedBox(height: 14),

                      // 7. Item Dropdown
                      _buildItemDropdown(),

                      const SizedBox(height: 14),

                      // 8. Weight
                      _buildField(
                        controller: _weightController,
                        label: 'Weight (gm)',
                        hint: 'Enter weight in grams',
                        icon: Icons.scale_outlined,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),

                      const SizedBox(height: 14),

                      // 9. Rate Per Gram
                      _buildField(
                        controller: _ratePerGramController,
                        label: 'Rate per gram',
                        hint: '0.00',
                        icon: Icons.currency_rupee_rounded,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),

                      const SizedBox(height: 14),

                      // 10. Making Charges
                      _buildField(
                        controller: _makingChargesController,
                        label: 'Making Charges',
                        hint: '0.00',
                        icon: Icons.build_outlined,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),

                      const SizedBox(height: 14),

                      // 11. Discount / Deduction
                      _buildField(
                        controller: _discountController,
                        label: 'Discount / Deduction',
                        hint: '0.00',
                        icon: Icons.discount_outlined,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                      ),

                      const SizedBox(height: 14),

                      // 12. Total / Net Amount
                      _buildField(
                        controller: _netAmountController,
                        label: 'Total / Net Amount',
                        hint: 'Enter final amount',
                        icon: Icons.account_balance_wallet_outlined,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        onChanged: _isKhataMode ? _updatePaymentAmounts : null,
                      ),
                    ],
                  ),

                  // =====================================
                  // KHATA PAYMENT DETAILS
                  // =====================================
                  if (_isKhataMode) ...[
                    const SizedBox(height: 20),

                    _buildFormCard(
                      children: [
                        // Payment Section Heading
                        const Text(
                          'PAYMENT DETAILS',
                          style: TextStyle(
                            color: _goldLight,
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.4,
                          ),
                        ),

                        const SizedBox(height: 18),

                        // Total Amount
                        _buildField(
                          controller: _paymentTotalController,
                          label: 'Total Amount',
                          hint: 'Automatically from Net Amount',
                          icon: Icons.receipt_outlined,
                          readOnly: true,
                        ),

                        const SizedBox(height: 14),

                        // Amount Paid
                        _buildField(
                          controller: _amountPaidController,
                          label: 'Amount Paid',
                          hint: 'Enter paid amount',
                          icon: Icons.payments_outlined,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          onChanged: _updatePaymentAmounts,
                        ),

                        const SizedBox(height: 14),

                        // Due Amount
                        _buildField(
                          controller: _dueAmountController,
                          label: 'Due Amount',
                          hint: 'Automatically calculated',
                          icon: Icons.account_balance_wallet_outlined,
                          readOnly: true,
                        ),
                      ],
                    ),
                  ],

                  const SizedBox(height: 26),

                  // =====================================
                  // ACTION BUTTON
                  // =====================================
                  _buildActionButton(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Reusable Form Card
  Widget _buildFormCard({required List<Widget> children}) {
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

  // Item Dropdown
  Widget _buildItemDropdown() {
    final List<String> items = widget.itemOptions.toSet().toList();

    return DropdownButtonFormField<String>(
      value: items.contains(_selectedItem) ? _selectedItem : null,
      isExpanded: true,
      dropdownColor: _surfaceElevated,

      icon: const Icon(Icons.keyboard_arrow_down_rounded, color: _goldPrimary),

      style: const TextStyle(
        color: _textPrimary,
        fontSize: 14.5,
        fontWeight: FontWeight.w500,
      ),

      decoration: _inputDecoration(
        label: 'Item',
        hint: 'Select item from Settings',
        icon: Icons.inventory_2_outlined,
      ),

      hint: Text(
        items.isEmpty ? 'No items available in Settings' : 'Select an item',
        style: const TextStyle(color: Color(0x66A7A093), fontSize: 13.5),
      ),

      items: items.map((String item) {
        return DropdownMenuItem<String>(
          value: item,
          child: Text(
            item,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: _textPrimary, fontSize: 14.5),
          ),
        );
      }).toList(),

      onChanged: items.isEmpty
          ? null
          : (String? value) {
              setState(() {
                _selectedItem = value;
              });
            },
    );
  }

  // Reusable Text Field
  Widget _buildField({
    required TextEditingController controller,
    required String label,
    required String hint,
    IconData? icon,
    TextInputType keyboardType = TextInputType.text,
    TextCapitalization textCapitalization = TextCapitalization.none,
    int maxLines = 1,
    bool readOnly = false,
    VoidCallback? onTap,
    ValueChanged<String>? onChanged,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textCapitalization: textCapitalization,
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

      decoration: _inputDecoration(label: label, hint: hint, icon: icon),
    );
  }

  // Common Input Decoration
  InputDecoration _inputDecoration({
    required String label,
    required String hint,
    IconData? icon,
  }) {
    return InputDecoration(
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

      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0x2ED4AF37), width: 1),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _goldPrimary, width: 1.4),
      ),

      disabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: Color(0x2ED4AF37), width: 1),
      ),
    );
  }

  // Conditional Action Button
  Widget _buildActionButton() {
    final String buttonText = _isGstMode ? 'Generate GST Paper' : 'Save Entry';

    return Container(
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
          onTap: _handlePrimaryAction,
          borderRadius: BorderRadius.circular(16),
          splashColor: const Color(0x260A0A0E),

          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
            child: Center(
              child: Text(
                buttonText,
                textAlign: TextAlign.center,
                style: const TextStyle(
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
    );
  }
}
