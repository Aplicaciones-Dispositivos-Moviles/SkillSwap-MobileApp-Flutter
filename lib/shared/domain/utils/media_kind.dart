// What a link points to, so the app can show it with its own viewer instead of leaving the app.
enum MediaKind { image, pdf, video, webPage }

const _imageFormats = {'png', 'jpg', 'jpeg', 'webp', 'gif'};
const _videoFormats = {'mp4', 'mov', 'webm', 'm4v', '3gp'};

// Decides by the content type when the backend sends it, then by the `format` query parameter of the signed
// Cloudinary download links, then by the file extension. Anything else (a GitHub repository, a Drive folder,
// the issuer's verification page) is a web page.
MediaKind mediaKindOf(String url, {String? contentType}) {
  final type = contentType?.toLowerCase() ?? '';
  if (type.startsWith('video/')) return MediaKind.video;
  if (type.startsWith('image/')) return MediaKind.image;
  if (type == 'application/pdf') return MediaKind.pdf;

  final uri = Uri.tryParse(url);
  if (uri == null) return MediaKind.webPage;
  final format = (uri.queryParameters['format'] ?? _extension(uri.path)).toLowerCase();
  if (_imageFormats.contains(format)) return MediaKind.image;
  if (_videoFormats.contains(format)) return MediaKind.video;
  if (format == 'pdf') return MediaKind.pdf;
  return MediaKind.webPage;
}

String _extension(String path) {
  final name = path.split('/').last;
  final dot = name.lastIndexOf('.');
  return dot < 0 ? '' : name.substring(dot + 1);
}
