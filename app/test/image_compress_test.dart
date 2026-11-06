import 'dart:math';
import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:image/image.dart' as img;
import 'package:onebaby/core/services/image_compress.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('compressImageBytes', () {
    test('downscales an oversized photo and shrinks the payload', () async {
      final source = img.Image(width: 2000, height: 1500);
      final rng = Random(42);
      for (var y = 0; y < source.height; y++) {
        for (var x = 0; x < source.width; x++) {
          source.setPixelRgb(
              x, y, rng.nextInt(256), rng.nextInt(256), rng.nextInt(256));
        }
      }
      final original = Uint8List.fromList(img.encodePng(source));

      final compressed = await compressImageBytes(original);

      expect(compressed.length, lessThan(original.length));
      final decoded = img.decodeImage(compressed);
      expect(decoded, isNotNull);
      expect(decoded!.width, 1280);
      expect(decoded.height, 960, reason: 'aspect ratio preserved');
    });

    test('non-image returns original', () async {
      final junk = Uint8List.fromList(List.generate(512, (i) => i % 256));
      final out = await compressImageBytes(junk);
      expect(identical(out, junk), isTrue);
    });

    test('keeps original if not smaller', () async {
      final tiny = img.Image(width: 8, height: 8);
      final original = Uint8List.fromList(img.encodeJpg(tiny, quality: 40));
      final out = await compressImageBytes(original);
      expect(identical(out, original), isTrue);
    });
  });
}
