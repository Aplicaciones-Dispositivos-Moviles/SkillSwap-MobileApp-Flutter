import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skillswap_verifier/l10n/l10n.dart';
import 'package:skillswap_verifier/shared/domain/utils/media_kind.dart';
import 'package:skillswap_verifier/shared/presentation/media/image_viewer_view.dart';
import 'package:skillswap_verifier/shared/presentation/media/media_viewer.dart';
import 'package:skillswap_verifier/shared/presentation/media/pdf_viewer_view.dart';
import 'package:skillswap_verifier/shared/presentation/media/video_player_view.dart';

const _cloudinary = 'https://api.cloudinary.com/v1_1/demo/image/download?expires_at=1&public_id=certificates%2F3%2Fabc';

void main() {
  group('mediaKindOf', () {
    test('the content type sent by the backend wins', () {
      expect(mediaKindOf('https://api.cloudinary.com/v1_1/demo/video/download?x=1', contentType: 'video/mp4'),
          MediaKind.video);
      expect(mediaKindOf('https://files.test/a', contentType: 'image/jpeg'), MediaKind.image);
      expect(mediaKindOf('https://files.test/a', contentType: 'application/pdf'), MediaKind.pdf);
    });

    test('the format of a signed Cloudinary link tells images from PDFs', () {
      expect(mediaKindOf('$_cloudinary&format=png'), MediaKind.image);
      expect(mediaKindOf('$_cloudinary&format=JPG'), MediaKind.image);
      expect(mediaKindOf('$_cloudinary&format=pdf'), MediaKind.pdf);
    });

    test('the file extension is used for plain links', () {
      expect(mediaKindOf('https://files.test/certificate.pdf'), MediaKind.pdf);
      expect(mediaKindOf('https://files.test/demo.mp4'), MediaKind.video);
      expect(mediaKindOf('https://files.test/photo.webp'), MediaKind.image);
    });

    test('a repository, a Drive folder or a verification page is a web page', () {
      expect(mediaKindOf('https://github.com/student/mini-project'), MediaKind.webPage);
      expect(mediaKindOf('https://drive.google.com/drive/folders/abc'), MediaKind.webPage);
      expect(mediaKindOf('https://coursera.org/verify/ABC123'), MediaKind.webPage);
      expect(mediaKindOf('not a url ::'), MediaKind.webPage);
    });
  });

  group('openMedia opens files inside the app', () {
    Future<void> openFrom(WidgetTester tester, String url, {String? contentType}) async {
      await tester.pumpWidget(MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: L10n.supportedLocales,
        home: Builder(
          builder: (context) => TextButton(
            onPressed: () => openMedia(context, url, contentType: contentType, title: 'Certificate'),
            child: const Text('open'),
          ),
        ),
      ));
      await tester.tap(find.text('open'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 400));
    }

    testWidgets('an image opens in the zoomable image viewer', (tester) async {
      await openFrom(tester, '$_cloudinary&format=png');
      expect(find.byType(ImageViewerView), findsOneWidget);
      expect(find.byType(InteractiveViewer), findsOneWidget);
    });

    testWidgets('a PDF opens in the PDF viewer', (tester) async {
      await openFrom(tester, '$_cloudinary&format=pdf');
      expect(find.byType(PdfViewerView), findsOneWidget);
    });

    testWidgets('a video opens in the video player', (tester) async {
      await openFrom(tester, 'https://videos.test/demo', contentType: 'video/mp4');
      expect(find.byType(VideoPlayerView), findsOneWidget);
    });
  });

  testWidgets('a PDF that cannot be downloaded shows a message instead of a blank screen', (tester) async {
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: L10n.supportedLocales,
      home: PdfViewerView(url: 'https://files.test/c.pdf', download: (_) => Future.error(Exception('expired'))),
    ));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('Could not open the file'), findsOneWidget);
  });

  testWidgets('a PDF download that never answers ends with a message instead of loading forever', (tester) async {
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: L10n.supportedLocales,
      home: PdfViewerView(url: 'https://files.test/c.pdf', download: (_) => Completer<Uint8List>().future),
    ));
    await tester.pump(pdfDownloadTimeout + const Duration(seconds: 1));
    await tester.pump();
    expect(find.text('Could not open the file'), findsOneWidget);
  });

  testWidgets('a malformed video link shows a message instead of crashing', (tester) async {
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: L10n.supportedLocales,
      home: const VideoPlayerView(url: 'http://[broken'),
    ));
    await tester.pump();
    expect(tester.takeException(), isNull);
    expect(find.text('Could not open the video'), findsOneWidget);
  });

  testWidgets('openVideo always uses the in-app player, even without a content type or extension', (tester) async {
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: L10n.supportedLocales,
      home: Builder(
        builder: (context) => TextButton(
          onPressed: () => openVideo(context, 'https://api.cloudinary.com/v1_1/demo/video/download?public_id=x'),
          child: const Text('open'),
        ),
      ),
    ));
    await tester.tap(find.text('open'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(VideoPlayerView), findsOneWidget);
  });
}
