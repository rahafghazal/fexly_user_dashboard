import 'dart:io' show File;

import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show PlatformException;
import 'package:fixly_app/theme/theme.dart';
import 'package:image_picker/image_picker.dart';
import 'step_widgets.dart';

const int _maxFileBytes = 20 * 1024 * 1024; // 20 MB لكل ملف
const int _maxFiles = 10;

/// صورة أو فيديو اختاره اليوزر.
class PickedMedia {
  final XFile file;
  final bool isVideo;
  const PickedMedia(this.file, {required this.isVideo});
}

/// الخطوة 2: رفع صور / فيديوهات للمشكلة (اختياري، في Skip من الصفحة الأم).
class Step2UploadPhotos extends StatefulWidget {
  /// بيتنادى كل ما تتغير القائمة.
  final ValueChanged<List<PickedMedia>>? onChanged;

  const Step2UploadPhotos({super.key, this.onChanged});

  @override
  State<Step2UploadPhotos> createState() => _Step2UploadPhotosState();
}

class _Step2UploadPhotosState extends State<Step2UploadPhotos> {
  final ImagePicker _picker = ImagePicker();
  final List<PickedMedia> _media = [];

  void _toast(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(msg)));
  }

  Future<void> _add(List<XFile> files, {required bool isVideo}) async {
    var tooBig = 0;
    var overLimit = false;
    for (final f in files) {
      if (_media.length >= _maxFiles) {
        overLimit = true;
        break;
      }
      if (await f.length() > _maxFileBytes) {
        tooBig++;
        continue;
      }
      _media.add(PickedMedia(f, isVideo: isVideo));
    }
    if (!mounted) return;
    setState(() {});
    widget.onChanged?.call(List.unmodifiable(_media));
    if (tooBig > 0) {
      _toast('$tooBig file(s) skipped: max 20 MB per file.');
    } else if (overLimit) {
      _toast('You can add up to $_maxFiles files.');
    }
  }

  Future<void> _run(Future<void> Function() action) async {
    try {
      await action();
    } on PlatformException {
      _toast('Could not access the camera or gallery. Check app permissions.');
    }
  }

  Future<void> _pickImages() => _run(() async {
        final files = await _picker.pickMultiImage();
        if (files.isNotEmpty) await _add(files, isVideo: false);
      });

  Future<void> _pickVideo() => _run(() async {
        final file = await _picker.pickVideo(source: ImageSource.gallery);
        if (file != null) await _add([file], isVideo: true);
      });

  Future<void> _takePhoto() => _run(() async {
        final file = await _picker.pickImage(source: ImageSource.camera);
        if (file != null) await _add([file], isVideo: false);
      });

  Future<void> _recordVideo() => _run(() async {
        final file = await _picker.pickVideo(source: ImageSource.camera);
        if (file != null) await _add([file], isVideo: true);
      });

  void _openCameraSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.white,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: const Text('Take a photo'),
              onTap: () {
                Navigator.pop(ctx);
                _takePhoto();
              },
            ),
            ListTile(
              leading: const Icon(Icons.videocam_outlined),
              title: const Text('Record a video'),
              onTap: () {
                Navigator.pop(ctx);
                _recordVideo();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _remove(PickedMedia m) {
    setState(() => _media.remove(m));
    widget.onChanged?.call(List.unmodifiable(_media));
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            stepHeading(
              'Upload Problem Photos',
              'Help the technician understand your problem better.',
            ),
            const SizedBox(height: 28),
            Row(
              children: [
                Expanded(
                  child: _button(Icons.add_photo_alternate_outlined,
                      'Upload Image', _pickImages),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _button(
                      Icons.videocam_outlined, 'Upload Video', _pickVideo),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Center(
              child: TextButton.icon(
                onPressed: _openCameraSheet,
                icon: const Icon(Icons.camera_alt_outlined),
                label: const Text('Camera'),
              ),
            ),
            if (_media.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [for (final m in _media) _thumb(m)],
              ),
            ],
            const SizedBox(height: 16),
            stepInfo(
                'Images or videos, up to 20 MB per file (max $_maxFiles files).'),
            const SizedBox(height: 18),
          ],
        ),
      );

  Widget _thumb(PickedMedia m) {
    final Widget preview;
    if (m.isVideo) {
      preview = Container(
        color: AppColors.lightBlue,
        alignment: Alignment.center,
        padding: const EdgeInsets.all(6),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.play_circle_fill,
                color: AppColors.primary, size: 30),
            const SizedBox(height: 4),
            Text(
              m.file.name,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 9),
            ),
          ],
        ),
      );
    } else {
      preview = kIsWeb
          ? Image.network(m.file.path, fit: BoxFit.cover)
          : Image.file(File(m.file.path), fit: BoxFit.cover, cacheWidth: 300);
    }
    return SizedBox(
      width: 96,
      height: 96,
      child: Stack(
        fit: StackFit.expand,
        children: [
          ClipRRect(borderRadius: BorderRadius.circular(12), child: preview),
          Positioned(
            top: 4,
            right: 4,
            child: GestureDetector(
              onTap: () => _remove(m),
              child: const CircleAvatar(
                radius: 11,
                backgroundColor: Colors.black54,
                child: Icon(Icons.close, size: 14, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _button(IconData icon, String text, VoidCallback onPressed) =>
      OutlinedButton(
        onPressed: onPressed,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Column(
            children: [
              Icon(icon, color: AppColors.primary),
              const SizedBox(height: 8),
              Text(text),
            ],
          ),
        ),
      );
}