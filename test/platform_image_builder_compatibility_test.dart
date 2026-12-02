import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:v_chat_bubbles/src/utils/platform_image_builder.dart' as legacy;
import 'package:v_chat_bubbles/v_chat_bubbles.dart' as bubbles;
import 'package:v_platform/v_platform.dart' as platform;

void main() {
  test('both Bubbles paths export the canonical image API', () {
    expect(legacy.VPlatformImageBuilder, platform.VPlatformImageBuilder);
    expect(bubbles.VPlatformImageBuilder, platform.VPlatformImageBuilder);
    expect(legacy.VImageRenderConfig, platform.VImageRenderConfig);
    expect(bubbles.VImageRenderConfig, platform.VImageRenderConfig);
  });

  testWidgets('the legacy static builder renders with its named options', (
    tester,
  ) async {
    final source = platform.VPlatformFile.fromBytes(
      name: 'pixel.png',
      bytes: base64Decode(
        'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAQAAAC1HAwCAAAAC0lEQVR42mNk+A8AAQUBAScY42YAAAAASUVORK5CYII=',
      ),
    );
    final image = bubbles.VPlatformImageBuilder.build(
      source,
      fit: BoxFit.contain,
      width: 60,
      height: 24,
      config: legacy.VImageRenderConfig.gallery,
      cacheNetworkImages: false,
      errorBuilder: (context, error, stackTrace) => const Text('Image error'),
      loadingBuilder: (context, child, progress) => child,
    );

    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Center(child: image),
      ),
    );

    expect(tester.getSize(find.byType(Image)), const Size(60, 24));
    expect(tester.widget<Image>(find.byType(Image)).fit, BoxFit.contain);
    expect(tester.takeException(), isNull);
  });
}
