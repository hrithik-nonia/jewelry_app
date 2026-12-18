import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

// Child Screen Imports
import './child_screens/capture_options_sheet.dart';
import './child_screens/manual_khata_entry_screen.dart';

// Component Imports
import '../widgets/gst_billing_page_components/capture_bill_component.dart';
import '../widgets/gst_billing_page_components/manual_entry_component.dart';
import '../widgets/common_components/common_app_bar.dart';
import '../widgets/common_components/common_page_background.dart';

class GstBillingScreen extends StatefulWidget {
  const GstBillingScreen({super.key});

  @override
  State<GstBillingScreen> createState() => _GstBillingScreenState();
}

class _GstBillingScreenState extends State<GstBillingScreen> {
  static const Color _bgDeep = Color(0xFF0A0A0E);
  static const Color _surfaceElevated = Color(0xFF15141B);
  static const Color _goldPrimary = Color(0xFFD4AF37);
  static const Color _textSecondary = Color(0xFFA7A093);

  final ImagePicker _imagePicker = ImagePicker();

  File? _capturedBillImage;

  // Pick Image from Camera or Gallery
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

  // Show Capture Options Bottom Sheet
  void _showCaptureOptionsSheet() {
    CaptureOptionsSheet.show(
      context,
      onCameraTap: () => _pickImage(ImageSource.camera),
      onGalleryTap: () => _pickImage(ImageSource.gallery),
    );
  }

  // Open Manual GST Entry Screen
  void _openManualEntry() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const ManualEntryScreen(mode: ManualEntryMode.gst),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgDeep,

      // Common Header
      appBar: const CommonAppBar(title: 'GST Maker'),

      // Common Background
      body: CommonPageBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Capture Bill Card
                CaptureBillComponent(onTap: _showCaptureOptionsSheet),

                const SizedBox(height: 18),

                // Manual Entry Card
                ManualEntryComponent(onTap: _openManualEntry),

                // Captured Bill Preview
                if (_capturedBillImage != null) ...[
                  const SizedBox(height: 26),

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
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x26000000),
                          blurRadius: 16,
                          offset: Offset(0, 6),
                        ),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Image.file(
                      _capturedBillImage!,
                      fit: BoxFit.contain,
                      width: double.infinity,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
