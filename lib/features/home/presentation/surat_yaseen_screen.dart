import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import '../../../core/constants/colors.dart';

/// A screen to display Surat Yaseen PDF with zoom capabilities and loading states.
class SuratYaseenScreen extends StatefulWidget {
  const SuratYaseenScreen({super.key});

  @override
  State<SuratYaseenScreen> createState() => _SuratYaseenScreenState();
}

class _SuratYaseenScreenState extends State<SuratYaseenScreen> {
  final GlobalKey<SfPdfViewerState> _pdfViewerKey = GlobalKey();
  bool _isLoading = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundAliceBlue,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: AppColors.textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Surat Yaseen',
          style: GoogleFonts.poppins(
            fontSize: 22.sp,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
      ),
      body: Stack(
        children: [
          SfPdfViewer.asset(
            'assets/surat_yaseen.pdf',
            key: _pdfViewerKey,
            enableTextSelection: false, // Prevents slow text parsing
            enableDocumentLinkAnnotation: false, // Disables background link analysis
            pageLayoutMode: PdfPageLayoutMode.continuous, // Vertical continuous scrolling
            scrollDirection: PdfScrollDirection.vertical, // Ensure top-to-bottom movement
            canShowPaginationDialog: false, // Simpler UI overhead
            canShowScrollHead: false, // Removes unnecessary UI elements
            enableDoubleTapZooming: true,
            onDocumentLoaded: (PdfDocumentLoadedDetails details) {
              setState(() {
                _isLoading = false;
              });
            },

            onDocumentLoadFailed: (PdfDocumentLoadFailedDetails details) {
              setState(() {
                _isLoading = false;
              });
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Failed to load PDF: ${details.description}'),
                  backgroundColor: AppColors.error,
                  duration: const Duration(seconds: 5),
                ),
              );
            },
          ),
          if (_isLoading)
            const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(color: AppColors.primaryAction),
                  SizedBox(height: 16),
                  Text(
                    "Sabr Karein, Surat Khul Rahi Hai...",
                    style: TextStyle(
                      color: AppColors.textPrimary,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
