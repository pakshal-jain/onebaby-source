import 'dart:typed_data';

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

Future<Uint8List> compressImageBytes(
  Uint8List bytes, {
  int maxDimension = 1280,
  int quality = 85,
}) async {
  try {
    final result = await compute(_compress, _CompressJob(bytes, maxDimension, quality));
    return result ?? bytes;
  } catch (_) {
    return bytes;
  }
}

class _CompressJob {
  final Uint8List bytes;
  final int maxDimension;
  final int quality;
  const _CompressJob(this.bytes, this.maxDimension, this.quality);
}

Uint8List? _compress(_CompressJob job) {
  final decoded = img.decodeImage(job.bytes);
  if (decoded == null) return null;

  img.Image frame = decoded;
  final longest = frame.width > frame.height ? frame.width : frame.height;
  if (longest > job.maxDimension) {
    frame = img.copyResize(
      frame,
      width: frame.width >= frame.height ? job.maxDimension : null,
      height: frame.height > frame.width ? job.maxDimension : null,
      interpolation: img.Interpolation.linear,
    );
  }

  final jpeg = Uint8List.fromList(img.encodeJpg(frame, quality: job.quality));
  if (jpeg.length >= job.bytes.length) return null;
  return jpeg;
}
