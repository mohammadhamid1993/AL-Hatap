import 'dart:typed_data';

import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart';

/// One A4 page for each picture. Loaded only when somebody asks for a PDF.
Future<Uint8List> pagesPdf(List<Uint8List> pages) {
  final document = Document();
  for (final page in pages) {
    document.addPage(
      Page(
        pageFormat: PdfPageFormat.a4,
        margin: EdgeInsets.zero,
        build: (_) => Image(MemoryImage(page), fit: BoxFit.fill),
      ),
    );
  }
  return document.save();
}
