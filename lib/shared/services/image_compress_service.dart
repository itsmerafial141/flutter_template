import "dart:convert";
import "dart:ui" as ui;

import "package:flutter/foundation.dart";
import "package:get/get.dart";
import "package:image/image.dart" as img;

/// ImageCompressService provides image compression utilities for storing
/// compact thumbnails/previews in Hive.
class ImageCompressService extends GetxService {
  static ImageCompressService get instance {
    if (Get.isRegistered<ImageCompressService>()) return Get.find<ImageCompressService>();
    return Get.put(ImageCompressService());
  }

  /// Compress raw image bytes to a target size and format.
  /// - Resizes to fit within `maxWidth` x `maxHeight` (keeps aspect ratio).
  /// - Encodes to JPEG/WebP/PNG with `quality` (where applicable).
  /// - If `maxBytes` is set, iteratively reduces quality down to `minQuality`.
  Future<Uint8List> compressBytes(
    Uint8List input, {
    int maxWidth = 800,
    int maxHeight = 800,
    int quality = 72,
    int? maxBytes,
    int minQuality = 50,
    CompressedImageFormat format = CompressedImageFormat.jpeg,
  }) async {
    final img.Image? decoded = await _decodeWithFallback(input);
    if (decoded == null) {
      // Return original if decode fails
      return input;
    }

    // Resize preserving aspect ratio
    final img.Image resized = img.copyResize(
      decoded,
      width: maxWidth,
      height: maxHeight,
      maintainAspect: true,
      interpolation: img.Interpolation.linear,
    );

    // Encode using selected format
    Uint8List encoded = _encode(resized, quality: quality, format: format);

    // If we have a byte budget, reduce quality until under budget or minQuality reached
    if (maxBytes != null) {
      var q = quality;
      while (encoded.lengthInBytes > maxBytes && q > minQuality) {
        q = (q - 6).clamp(minQuality, 100);
        encoded = _encode(resized, quality: q, format: format);
      }
    }

    return encoded;
  }

  /// Convenience: Compress for small previews suited to Hive fields.
  /// Defaults target roughly <100KB depending on content.
  Future<Uint8List> compressForHivePreview(
    Uint8List input, {
    int maxWidth = 600,
    int maxHeight = 600,
    int quality = 70,
    int maxBytes = 100 * 1024, // ~100KB
    CompressedImageFormat format = CompressedImageFormat.jpeg,
  }) async {
    return compressBytes(
      input,
      maxWidth: maxWidth,
      maxHeight: maxHeight,
      quality: quality,
      maxBytes: maxBytes,
      format: format,
    );
  }

  /// Optional helpers if you prefer storing strings in Hive.
  String toBase64(Uint8List bytes) => base64Encode(bytes);
  Uint8List fromBase64(String b64) => Uint8List.fromList(base64Decode(b64));

  Uint8List _encode(
    img.Image image, {
    required int quality,
    required CompressedImageFormat format,
  }) {
    switch (format) {
      case CompressedImageFormat.jpeg:
        return Uint8List.fromList(img.encodeJpg(image, quality: quality));
      case CompressedImageFormat.png:
        // PNG ignores quality; kept for API compatibility.
        return Uint8List.fromList(img.encodePng(image));
    }
  }

  /// Attempts to decode using `package:image`, then falls back to
  /// platform codec (`dart:ui`) for formats like HEIC on iOS.
  Future<img.Image?> _decodeWithFallback(Uint8List input) async {
    try {
      final decoded = img.decodeImage(input);
      if (decoded != null) return decoded;
    } catch (_) {
      // continue to fallback
    }
    try {
      final codec = await ui.instantiateImageCodec(input);
      final frame = await codec.getNextFrame();
      final ui.Image uiImage = frame.image;
      final byteData = await uiImage.toByteData();
      if (byteData == null) return null;
      final bytes = byteData.buffer.asUint8List();
      return img.Image.fromBytes(
        width: uiImage.width,
        height: uiImage.height,
        bytes: bytes.buffer,
        numChannels: 4,
        order: img.ChannelOrder.rgba,
      );
    } catch (_) {
      return null;
    }
  }

  /// Runs [compressBytes] in a background isolate using [compute] to avoid UI jank.
  Future<Uint8List> compressBytesInIsolate(
    Uint8List input, {
    int maxWidth = 1600,
    int maxHeight = 1600,
    int quality = 85,
    int? maxBytes,
    int minQuality = 50,
    CompressedImageFormat format = CompressedImageFormat.jpeg,
  }) async {
    final args = _CompressArgs(
      input: input,
      maxWidth: maxWidth,
      maxHeight: maxHeight,
      quality: quality,
      maxBytes: maxBytes,
      minQuality: minQuality,
      format: format,
    );
    return compute<_CompressArgs, Uint8List>(_compressEntry, args);
  }
}

class _CompressArgs {
  final Uint8List input;
  final int maxWidth;
  final int maxHeight;
  final int quality;
  final int? maxBytes;
  final int minQuality;
  final CompressedImageFormat format;
  const _CompressArgs({
    required this.input,
    required this.maxWidth,
    required this.maxHeight,
    required this.quality,
    required this.maxBytes,
    required this.minQuality,
    required this.format,
  });
}

Uint8List _compressEntry(_CompressArgs args) {
  final service = ImageCompressService();
  // Note: constructing a new service here only for access to methods; no GetX lifecycle.
  return uiIsolateCompress(
    service,
    args.input,
    args.maxWidth,
    args.maxHeight,
    args.quality,
    args.maxBytes,
    args.minQuality,
    args.format,
  );
}

Uint8List uiIsolateCompress(
  ImageCompressService service,
  Uint8List input,
  int maxWidth,
  int maxHeight,
  int quality,
  int? maxBytes,
  int minQuality,
  CompressedImageFormat format,
) {
  // Re-implement compressBytes synchronously for isolate execution
  final img.Image? decoded = img.decodeImage(input);
  if (decoded == null) return input;
  final img.Image resized = img.copyResize(
    decoded,
    width: maxWidth,
    height: maxHeight,
    maintainAspect: true,
    interpolation: img.Interpolation.linear,
  );
  Uint8List encoded = service._encode(resized, quality: quality, format: format);
  if (maxBytes != null) {
    var q = quality;
    while (encoded.lengthInBytes > maxBytes && q > minQuality) {
      q = (q - 6).clamp(minQuality, 100);
      encoded = service._encode(resized, quality: q, format: format);
    }
  }
  return encoded;
}

/// Output formats supported by the encoder.
enum CompressedImageFormat { jpeg, png }
