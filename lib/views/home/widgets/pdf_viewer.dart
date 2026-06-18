import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';

import '../../../models/surah_model.dart';

class PdfViewer extends StatelessWidget {
  final String fileName;
  final PdfViewerController pdfViewerController;
  final Surah surah;

  const PdfViewer({
    super.key,
    required this.fileName,
    required this.pdfViewerController,
    required this.surah,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        SfPdfViewer.asset(
          fileName,
          controller: pdfViewerController,
          canShowScrollHead: false, // Page number in scroll position
          canShowScrollStatus: true, // Page number while scrolling
          canShowPageLoadingIndicator: true,
          enableTextSelection: true,
          enableDoubleTapZooming: true,
          pageLayoutMode: PdfPageLayoutMode.continuous,
          maxZoomLevel: 1.5,
        ),
        Positioned(
          bottom: 10,
          left: 20,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: Colors.amber[300]),
            child: Text(
              '${surah.number}:${surah.verseCount}',
              style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ],
    );
  }
}
