import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:share_plus/share_plus.dart';

import '../../domain/models/note_item.dart';

class NoteExportService {
  const NoteExportService();

  static final RegExp _heading = RegExp(r'^(#{1,3})\s+(.*)$');
  static final RegExp _bullet = RegExp(r'^\s*[-*•]\s+(.*)$');

  Future<void> shareText(NoteItem note) async {
    await SharePlus.instance.share(
      ShareParams(text: note.content, subject: note.title),
    );
  }

  Future<void> sharePdf(NoteItem note) async {
    final regular = await PdfGoogleFonts.interRegular();
    final bold = await PdfGoogleFonts.interBold();

    final document = pw.Document(
      theme: pw.ThemeData.withFont(base: regular, bold: bold),
    );
    document.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(40),
        build: (context) => _blocks(note.content),
      ),
    );

    await Printing.sharePdf(
      bytes: await document.save(),
      filename: '${_fileName(note.title)}.pdf',
    );
  }

  List<pw.Widget> _blocks(String content) {
    final blocks = <pw.Widget>[];
    for (final line in content.split('\n')) {
      final trimmed = line.trim();
      if (trimmed.isEmpty) {
        blocks.add(pw.SizedBox(height: 6));
        continue;
      }

      final heading = _heading.firstMatch(trimmed);
      if (heading != null) {
        final level = heading.group(1)!.length;
        blocks.add(
          pw.Padding(
            padding: const pw.EdgeInsets.only(top: 8, bottom: 4),
            child: pw.Text(
              _plain(heading.group(2)!),
              style: pw.TextStyle(
                fontSize: level == 1 ? 20 : 15,
                fontWeight: pw.FontWeight.bold,
              ),
            ),
          ),
        );
        continue;
      }

      final bullet = _bullet.firstMatch(trimmed);
      if (bullet != null) {
        blocks.add(pw.Bullet(text: _plain(bullet.group(1)!), bulletSize: 3));
        continue;
      }

      blocks.add(pw.Paragraph(text: _plain(trimmed)));
    }
    return blocks;
  }

  String _plain(String text) => text.replaceAll('**', '');

  String _fileName(String title) {
    final cleaned = title.replaceAll(
      RegExp(r'[^\p{L}\p{N}]+', unicode: true),
      '_',
    );
    return cleaned.isEmpty ? 'not' : cleaned;
  }
}
