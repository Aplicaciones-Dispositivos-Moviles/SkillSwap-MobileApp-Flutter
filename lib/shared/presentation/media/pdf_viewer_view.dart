import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:pdfx/pdfx.dart';

import '../../../l10n/l10n.dart';
import '../components/message_view.dart';

// Downloads a PDF without the session token (the signed link already authorizes it; the token must never reach
// another host) and shows it inside the app with pinch to zoom.
Future<Uint8List> downloadBytes(String url) async {
  final dio = Dio(BaseOptions(connectTimeout: const Duration(seconds: 15), receiveTimeout: const Duration(seconds: 30)));
  final response = await dio.get<List<int>>(url, options: Options(responseType: ResponseType.bytes));
  return Uint8List.fromList(response.data ?? const []);
}

// A download that never answers ends with the error message instead of an endless spinner.
const pdfDownloadTimeout = Duration(seconds: 45);

class PdfViewerView extends StatefulWidget {
  final String url;
  final String? title;
  final Future<Uint8List> Function(String url) download;

  const PdfViewerView({super.key, required this.url, this.title, this.download = downloadBytes});

  @override
  State<PdfViewerView> createState() => _PdfViewerViewState();
}

class _PdfViewerViewState extends State<PdfViewerView> {
  late final PdfControllerPinch _controller;
  int _pages = 0;
  int _page = 1;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _controller = PdfControllerPinch(
      document: widget.download(widget.url).timeout(pdfDownloadTimeout).then(PdfDocument.openData),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title ?? l10n.certificateFileTitle),
        actions: [
          if (_pages > 1)
            Center(
              child: Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Text(l10n.pageOf(_page, _pages)),
              ),
            ),
        ],
      ),
      body: _failed
          ? MessageView(icon: Icons.picture_as_pdf_outlined, title: l10n.fileOpenError, message: l10n.fileLinkExpired)
          : PdfViewPinch(
              controller: _controller,
              onDocumentLoaded: (document) => setState(() => _pages = document.pagesCount),
              onPageChanged: (page) => setState(() => _page = page),
              onDocumentError: (_) => setState(() => _failed = true),
            ),
    );
  }
}
