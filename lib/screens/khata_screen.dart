import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

// Components imports
import '../widgets/khata_page_components/khata_customer_component.dart';
import '../widgets/gst_billing_page_components/capture_bill_component.dart';
import '../widgets/gst_billing_page_components/manual_entry_component.dart';

// import 'customer_detail_screen.dart';

class KhataScreen extends StatefulWidget {
  const KhataScreen({super.key});

  @override
  State<KhataScreen> createState() => _KhataScreenState();
}

class _KhataScreenState extends State<KhataScreen> {
  static const Color _bgDeep = Color(0xFF0A0A0E);
  static const Color _surfaceElevated = Color(0xFF15141B);
  static const Color _goldPrimary = Color(0xFFD4AF37);
  static const Color _goldLight = Color(0xFFF6E299);
  static const Color _textPrimary = Color(0xFFF7F4EC);
  static const Color _textSecondary = Color(0xFFA7A093);

  final ImagePicker _imagePicker = ImagePicker();
  final TextEditingController _searchController = TextEditingController();

  File? _capturedBillImage;

  // Customer data will come from the database/API.
  final List<KhataCustomer> _customers = const [];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _pickImage(ImageSource source) async {
    final XFile? pickedFile = await _imagePicker.pickImage(
      source: source,
      imageQuality: 90,
    );

    if (pickedFile == null || !mounted) {
      return;
    }

    setState(() {
      _capturedBillImage = File(pickedFile.path);
    });

    // TODO: OCR extraction will go here
  }

  void _showCaptureOptionsSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: _surfaceElevated,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
        side: BorderSide(color: Color(0x40D4AF37), width: 1),
      ),
      builder: (BuildContext sheetContext) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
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
                _buildSheetOption(
                  icon: Icons.camera_alt_outlined,
                  title: 'Take Photo',
                  subtitle: 'Capture bill using device camera',
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    _pickImage(ImageSource.camera);
                  },
                ),
                const SizedBox(height: 10),
                _buildSheetOption(
                  icon: Icons.photo_library_outlined,
                  title: 'Upload from Gallery',
                  subtitle: 'Choose an existing bill image',
                  onTap: () {
                    Navigator.of(sheetContext).pop();
                    _pickImage(ImageSource.gallery);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openManualEntry() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const _ManualKhataEntryScreen()),
    );
  }

  void _openCustomerDetail(KhataCustomer customer) {
    // TODO: Navigate to CustomerDetailScreen once created
    // Navigator.of(context).push(
    //   MaterialPageRoute<void>(
    //     builder: (_) => CustomerDetailScreen(customerName: customer.name),
    //   ),
    // );
  }

  void _generateGstForCustomer() {}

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
          'Khata',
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
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: CaptureBillComponent(
                      onTap: _showCaptureOptionsSheet,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ManualEntryComponent(onTap: _openManualEntry),
                  ),
                ],
              ),

              if (_capturedBillImage != null) ...[
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'CAPTURED BILL PREVIEW',
                      style: TextStyle(
                        color: _textSecondary,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.6,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _capturedBillImage = null;
                        });
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: _goldPrimary,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        minimumSize: Size.zero,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      child: const Text(
                        'Clear',
                        style: TextStyle(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Container(
                  decoration: BoxDecoration(
                    color: _surfaceElevated,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: const Color(0x4DD4AF37),
                      width: 1,
                    ),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Image.file(
                    _capturedBillImage!,
                    fit: BoxFit.contain,
                    width: double.infinity,
                  ),
                ),
              ],

              const SizedBox(height: 20),

              KhataCustomersComponent(
                searchController: _searchController,
                customers: _customers,
                onSearchChanged: (String value) {
                  // TODO: Filter customers from database/API
                },
                onCustomerTap: _openCustomerDetail,
                onGenerateGst: _generateGstForCustomer,
              ),
            ],
          ),
        ),
      ),
    );
  }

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

class _ManualKhataEntryScreen extends StatefulWidget {
  const _ManualKhataEntryScreen();

  @override
  State<_ManualKhataEntryScreen> createState() =>
      _ManualKhataEntryScreenState();
}

class _ManualKhataEntryScreenState extends State<_ManualKhataEntryScreen> {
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

  String _formatDate(DateTime date) {
    final String day = date.day.toString().padLeft(2, '0');
    final String month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }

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

  void _saveEntry() {}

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
          'Manual Khata Entry',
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
                      _buildField(
                        controller: _customerNameController,
                        label: 'Customer Name',
                        hint: 'Enter customer full name',
                        icon: Icons.person_outline_rounded,
                      ),
                      const SizedBox(height: 14),
                      _buildField(
                        controller: _phoneController,
                        label: 'Phone Number',
                        hint: 'e.g. +91 98765 43210',
                        icon: Icons.phone_outlined,
                        keyboardType: TextInputType.phone,
                      ),
                      const SizedBox(height: 14),
                      _buildField(
                        controller: _itemController,
                        label: 'Item / Description',
                        hint: 'e.g. 22K Gold Bangles',
                        icon: Icons.diamond_outlined,
                        maxLines: 2,
                      ),
                      const SizedBox(height: 14),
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
    );
  }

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
