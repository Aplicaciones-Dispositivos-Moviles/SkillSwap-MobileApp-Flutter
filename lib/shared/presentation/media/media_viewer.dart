import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../l10n/l10n.dart';
import '../../domain/utils/media_kind.dart';
import 'image_viewer_view.dart';
import 'pdf_viewer_view.dart';
import 'video_player_view.dart';

// Opens a file inside the app with its own viewer (image, PDF or video). A link to another site opens in a
// browser tab over the app, so the verifier never leaves SkillSwap.
Future<void> openMedia(BuildContext context, String url, {String? contentType, String? title}) async {
  final kind = mediaKindOf(url, contentType: contentType);
  final Widget? viewer = switch (kind) {
    MediaKind.image => ImageViewerView(url: url, title: title),
    MediaKind.pdf => PdfViewerView(url: url, title: title),
    MediaKind.video => VideoPlayerView(url: url, title: title),
    MediaKind.webPage => null,
  };
  if (viewer == null) return openWebPage(context, url);
  await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => viewer));
}

// The final demonstration is always a video, whatever its link looks like.
Future<void> openVideo(BuildContext context, String url, {String? title}) =>
    Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => VideoPlayerView(url: url, title: title)));

// A page of another site in an in-app browser tab (Custom Tabs). Without one, the default browser.
Future<void> openWebPage(BuildContext context, String url) async {
  final uri = Uri.tryParse(url);
  final messenger = ScaffoldMessenger.maybeOf(context);
  var opened = false;
  if (uri != null) {
    opened = await launchUrl(uri, mode: LaunchMode.inAppBrowserView).catchError((Object _) => false);
    if (!opened) opened = await launchUrl(uri, mode: LaunchMode.externalApplication).catchError((Object _) => false);
  }
  if (!opened) messenger?.showSnackBar(SnackBar(content: Text(L10n.current.linkOpenError)));
}
