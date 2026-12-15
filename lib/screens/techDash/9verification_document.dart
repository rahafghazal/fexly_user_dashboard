import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class VerificationDocumentScreen extends StatefulWidget {
  final String initialStatus;

  const VerificationDocumentScreen({
    super.key,
    this.initialStatus = 'Verified',
  });

  @override
  State<VerificationDocumentScreen> createState() =>
      _VerificationDocumentScreenState();
}

class _VerificationDocumentScreenState
    extends State<VerificationDocumentScreen> {
  final ImagePicker picker = ImagePicker();
  String fileName = '';
  String status = '';

  @override
  void initState() {
    super.initState();
    status = widget.initialStatus;
  }

  Future<void> pickPhoto() async {
    final XFile? file = await picker.pickImage(source: ImageSource.gallery);

    if (file != null) {
      setState(() {
        fileName = file.name;
      });
    }
  }

  void submitForm() {
    if (fileName == '') {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please choose a photo first.')),
      );
      return;
    }

    setState(() {
      status = 'Submitted';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Document submitted.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF18354F)),
          onPressed: () {
            Navigator.pop(context, status);
          },
        ),
        title: const Text(
          'Verification Document',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Color(0xFF18354F),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                'Your documents will be reviewed by a Fixly administrator. You\'ll be notified of the result',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: Color(0xFF4A5568)),
              ),
            ),
            const SizedBox(height: 22),
            const Text(
              'Upload ID or License Photo',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF18354F),
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Please upload a clear photo of your ID or license.',
              style: TextStyle(fontSize: 12, color: Color(0xFF8A8F98)),
            ),
            const SizedBox(height: 12),
            InkWell(
              onTap: pickPhoto,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.add_photo_alternate_outlined,
                      color: Color(0xFF1F4FD8),
                      size: 32,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      fileName == '' ? 'Tap to upload photo' : fileName,
                      style: const TextStyle(
                        fontSize: 13,
                        color: Color(0xFF18354F),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: ElevatedButton(
                onPressed: submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1F4FD8),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                  ),
                ),
                child: const Text('Submit'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}