import 'dart:developer';

import 'package:claradonaldson_app/constants/text_font_style.dart';
import 'package:claradonaldson_app/gen/assets.gen.dart';
import 'package:claradonaldson_app/helpers/helpers_method.dart';
import 'package:claradonaldson_app/helpers/navigation_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:claradonaldson_app/networks/endpoints.dart';

class DocumentViewerScreen extends StatelessWidget {
  final String fileUrl;
  final String title;

  const DocumentViewerScreen({
    Key? key,
    required this.fileUrl,
    required this.title,
  }) : super(key: key);

  bool get isPdf {
    return fileUrl.toLowerCase().contains('.pdf');
  }

  bool get isImage {
    final lowerUrl = fileUrl.toLowerCase();
    return lowerUrl.contains('.jpg') ||
        lowerUrl.contains('.jpeg') ||
        lowerUrl.contains('.png') ||
        lowerUrl.contains('.gif') ||
        lowerUrl.contains('.webp');
  }

  String get fullUrl {
    if (fileUrl.startsWith('http')) {
      return fileUrl;
    }
    // Convert 'https://domain.com/api/v1/' to 'https://domain.com'
    const String apiPath = '/api/v1/';
    String baseUrl = url;
    if (baseUrl.endsWith(apiPath)) {
      baseUrl = baseUrl.substring(0, baseUrl.length - apiPath.length);
    }
    if (fileUrl.startsWith('/')) {
      return "$baseUrl$fileUrl";
    }
    return "$baseUrl/$fileUrl";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          spacing: 12.w,
          children: [
            GestureDetector(
              onTap: () {
                Navigator.pop(context);
              },
              // DESIGN DOC FIX — Issue #1: Spacing updated to match 8pt grid
              child: SvgPicture.asset(Assets.icons.arrowLeft, width: 16.w),
            ),
            Expanded(
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: TextFontStyle.headline20w600c1A1A1AsfPro.copyWith(
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
            SizedBox(width: 16.w), // To balance the left icon and center the text
          ],
        ),
      ),
      backgroundColor: Colors.white,
      body: SafeArea(child: _buildBody()),
    );
  }

  Widget _buildBody() {
    if (fileUrl.isEmpty) {
      return const Center(child: Text("Invalid document URL"));
    }

    if (isPdf) {
      return SfPdfViewer.network(fullUrl);
    } else if (isImage) {
      return Center(
        child: InteractiveViewer(
          minScale: 0.5,
          maxScale: 4.0,
          child: CachedNetworkImage(
            imageUrl: fullUrl,
            placeholder:
                (context, url) =>
                    const Center(child: CircularProgressIndicator()),
            errorWidget:
                (context, url, error) => const Center(
                  child: Icon(Icons.error, color: Colors.red, size: 50),
                ),
            fit: BoxFit.contain,
          ),
        ),
      );
    } else {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.insert_drive_file, size: 80, color: Colors.grey),
            const SizedBox(height: 16),
            const Text(
              "Preview not supported for this file type.",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              "URL: $fileUrl",
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 12, color: Colors.blue),
            ),
          ],
        ),
      );
    }
  }
}
