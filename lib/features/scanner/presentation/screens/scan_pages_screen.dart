import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';

import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../app/theme/app_text_styles.dart';
import '../../../../app/theme/app_theme_extension.dart';
import '../../../notes/domain/models/note_generation_request.dart';
import '../../../notes/presentation/screens/generated_note_screen.dart';
import '../widgets/scan_page_thumbnail.dart';

class ScanPagesScreen extends StatefulWidget {
  const ScanPagesScreen({super.key, required this.initialPages, this.courseId});

  final List<File> initialPages;
  final String? courseId;

  @override
  State<ScanPagesScreen> createState() => _ScanPagesScreenState();
}

class _ScanPagesScreenState extends State<ScanPagesScreen> {
  late final List<File> _pages = [...widget.initialPages];

  Future<void> _addFromCamera() async {
    final photo = await _pickSafely(
      () => ImagePicker().pickImage(source: ImageSource.camera, maxWidth: 1920),
    );
    if (photo != null) setState(() => _pages.add(File(photo.path)));
  }

  Future<void> _addFromGallery() async {
    final photos = await _pickSafely(
      () => ImagePicker().pickMultiImage(maxWidth: 1920),
    );
    if (photos != null) {
      setState(() => _pages.addAll(photos.map((file) => File(file.path))));
    }
  }

  Future<T?> _pickSafely<T>(Future<T> Function() pick) async {
    try {
      return await pick();
    } catch (_) {
      if (!mounted) return null;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Fotoğrafa erişilemedi.')));
      return null;
    }
  }

  void _remove(int index) => setState(() => _pages.removeAt(index));

  void _createNote() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => GeneratedNoteScreen(
          courseId: widget.courseId,
          request: NoteGenerationRequest(imageFiles: List.of(_pages)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final appColors = context.appColors;

    return Scaffold(
      appBar: AppBar(title: Text('Sayfalar (${_pages.length})')),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: _pages.isEmpty
                  ? Center(
                      child: Text(
                        'Henüz sayfa eklemedin.',
                        style: AppTextStyles.body(appColors.textSecondary),
                      ),
                    )
                  : GridView.builder(
                      padding: EdgeInsets.all(AppSpacing.screenPadding),
                      itemCount: _pages.length,
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisSpacing: AppSpacing.sm,
                        crossAxisSpacing: AppSpacing.sm,
                        childAspectRatio: 0.78,
                      ),
                      itemBuilder: (context, index) => ScanPageThumbnail(
                        file: _pages[index],
                        pageNumber: index + 1,
                        onRemove: () => _remove(index),
                      ),
                    ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenPadding,
                AppSpacing.sm,
                AppSpacing.screenPadding,
                AppSpacing.md,
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _addFromCamera,
                          icon: const Icon(Icons.camera_alt_outlined),
                          label: const Text('Kamera'),
                        ),
                      ),
                      SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _addFromGallery,
                          icon: const Icon(Icons.photo_library_outlined),
                          label: const Text('Galeri'),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: AppSpacing.sm),
                  SizedBox(
                    width: double.infinity,
                    height: 52.h,
                    child: ElevatedButton(
                      onPressed: _pages.isEmpty ? null : _createNote,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.primary,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                      ),
                      child: Text(
                        'Not Oluştur',
                        style: AppTextStyles.buttonLabel(Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
