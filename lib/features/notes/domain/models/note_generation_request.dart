import 'dart:io';

class NoteGenerationRequest {
  const NoteGenerationRequest({required this.imageFiles});

  final List<File> imageFiles;
}
