import 'package:flutter/material.dart';

import '../../../l10n/l10n.dart';
import '../components/message_view.dart';

// Full-screen image with pinch to zoom, to read the data of a certificate.
class ImageViewerView extends StatelessWidget {
  final String url;
  final String? title;

  const ImageViewerView({super.key, required this.url, this.title});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(title ?? l10n.certificateFileTitle)),
      body: InteractiveViewer(
        minScale: 1,
        maxScale: 5,
        child: Center(
          child: Image.network(
            url,
            semanticLabel: title ?? l10n.certificateFileTitle,
            loadingBuilder: (context, child, progress) =>
                progress == null ? child : const Center(child: CircularProgressIndicator()),
            errorBuilder: (context, error, stack) =>
                MessageView(icon: Icons.broken_image_outlined, title: l10n.fileOpenError, message: l10n.fileLinkExpired),
          ),
        ),
      ),
    );
  }
}
