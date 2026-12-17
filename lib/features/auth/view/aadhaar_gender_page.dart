import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:my_new_app/app/routes/app_routes.dart';
import 'package:my_new_app/core/theme/naari_colors.dart';
import 'package:my_new_app/core/theme/naari_typography.dart';
import 'package:my_new_app/core/widgets/elements/naari_button.dart';
import 'package:my_new_app/core/widgets/elements/naari_checkbox_row.dart';
import 'package:my_new_app/core/widgets/elements/naari_eyebrow.dart';
import 'package:my_new_app/core/widgets/shell/naari_page_scaffold.dart';
import 'package:my_new_app/features/auth/services/aadhaar_gender_ocr.dart';

class AadhaarGenderPage extends StatefulWidget {
  const new({super.key});

  @override
  State<AadhaarGenderPage> createState() => _AadhaarGenderPageState();
}

class _AadhaarGenderPageState extends State<AadhaarGenderPage>
    with SingleTickerProviderStateMixin {
  final ImagePicker _imagePicker = ImagePicker();
  final AadhaarGenderOcr _genderOcr = AadhaarGenderOcr();

  late final AnimationController _scanController;
  bool _consented = false;
  bool _isReading = false;
  String? _scanningImagePath;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _scanController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );
  }

  @override
  void dispose() {
    _scanController.dispose();
    super.dispose();
  }

  Future<void> _selectAadhaarFront(ImageSource source) async {
    if (!_consented || _isReading) return;

    setState(() {
      _isReading = true;
      _scanningImagePath = null;
      _errorMessage = null;
    });

    XFile? selectedImage;
    AadhaarGender? detectedGender;
    String? errorMessage;
    try {
      selectedImage = await _imagePicker.pickImage(
        source: source,
        maxWidth: 1800,
        imageQuality: 90,
        requestFullMetadata: false,
      );
      if (selectedImage != null) {
        if (mounted) {
          setState(() => _scanningImagePath = selectedImage!.path);
          _scanController.repeat(reverse: true);
        }
        final minimumScanTime = Future<void>.delayed(
          const Duration(seconds: 2),
        );
        detectedGender = await _genderOcr.readGender(selectedImage.path);
        await minimumScanTime;
      }
    } on PlatformException {
      errorMessage = 'Could not open or read that image. Please try again.';
    } on FileSystemException {
      errorMessage = 'Could not access the selected image. Please try again.';
    } finally {
      if (selectedImage != null) {
        try {
          final temporaryImage = File(selectedImage.path);
          if (temporaryImage.existsSync()) await temporaryImage.delete();
        } on FileSystemException {
          errorMessage = 'The temporary image could not be removed. Try again.';
          detectedGender = null;
        }
      }

      if (mounted) {
        _scanController
          ..stop()
          ..value = 0;
        setState(() {
          _isReading = false;
          _scanningImagePath = null;
          _errorMessage = errorMessage;
        });
      }
    }

    if (mounted && detectedGender != null) {
      await _showResultDialog(detectedGender);
    }
  }

  Future<void> _showResultDialog(AadhaarGender gender) {
    final isFemale = gender == AadhaarGender.female;
    final isUnknown = gender == AadhaarGender.unknown;
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(
          isFemale
              ? 'Female — approved'
              : isUnknown
              ? 'Could not read the field'
              : 'Not approved',
        ),
        content: Text(
          isFemale
              ? 'The printed gender field was read as female. This is only '
                    'an OCR check; it does not verify identity.'
              : isUnknown
              ? 'We could not read the gender field. Try a clear photo of the '
                    'Aadhaar front with English text visible.'
              : 'The printed gender field did not match the requirement. '
                    'If you think this is wrong, contact support.',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              if (isFemale) {
                unawaited(Get.offAllNamed<void>(AppRoutes.home));
              }
            },
            child: Text(isFemale ? 'Continue' : 'Okay'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return NaariPageScaffold(
      padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const NaariEyebrow('Before you begin'),
          const SizedBox(height: 16),
          Text('Check your document', style: NaariTypography.display()),
          const SizedBox(height: 12),
          Text(
            'Choose the front of your Aadhaar. We only read the printed '
            'gender field; the back is not needed.',
            style: NaariTypography.body(),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: NaariColors.paper,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              'This is an on-device text check only—not identity verification. '
              'No face is analyzed, and the image is not uploaded or saved '
              'by the app.',
              style: NaariTypography.body(size: 14),
            ),
          ),
          const SizedBox(height: 16),
          NaariCheckboxRow(
            checked: _consented,
            alignTop: true,
            onToggle: () => setState(() => _consented = !_consented),
            labelSpan: const TextSpan(
              text:
                  'I consent to reading the gender field on my Aadhaar front.',
            ),
          ),
          if (_isReading) ...[
            const SizedBox(height: 16),
            Text('Scanning Aadhaar…', style: NaariTypography.uiLabel(size: 14)),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: SizedBox(
                height: 180,
                width: double.infinity,
                child: _scanningImagePath == null
                    ? const Center(child: CircularProgressIndicator())
                    : Stack(
                        fit: StackFit.expand,
                        children: [
                          Image.file(
                            File(_scanningImagePath!),
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) =>
                                const ColoredBox(
                                  color: NaariColors.creamFieldMuted,
                                  child: Center(
                                    child: Text('Scanning document…'),
                                  ),
                                ),
                          ),
                          AnimatedBuilder(
                            animation: _scanController,
                            builder: (context, child) => Align(
                              alignment: Alignment(
                                0,
                                _scanController.value * 2 - 1,
                              ),
                              child: child,
                            ),
                            child: Container(
                              height: 3,
                              decoration: const BoxDecoration(
                                color: NaariColors.crimson,
                                boxShadow: [
                                  BoxShadow(
                                    color: NaariColors.crimson,
                                    blurRadius: 12,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ],
          if (_errorMessage != null) ...[
            const SizedBox(height: 12),
            Text(
              _errorMessage!,
              style: NaariTypography.body(size: 14, color: NaariColors.crimson),
            ),
          ],
          const Spacer(),
          NaariButton(
            label: 'Upload Aadhaar',
            fullWidth: true,
            disabled: !_consented || _isReading,
            onPressed: () => _selectAadhaarFront(ImageSource.gallery),
          ),
          const SizedBox(height: 10),
          NaariButton(
            label: 'Take photo',
            variant: NaariButtonVariant.outline,
            fullWidth: true,
            disabled: !_consented || _isReading,
            onPressed: () => _selectAadhaarFront(ImageSource.camera),
          ),
        ],
      ),
    );
  }
}
