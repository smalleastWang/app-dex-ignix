import 'dart:async';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';

class WidgetUtils {
  WidgetUtils._();

  static Future<String> widgetToImageGetFilePath(
      GlobalKey boundaryKey, {
        String fileName = 'widget_image.png',
        Color backgroundColor = Colors.black,
      }) async {
    // 确保widget已经构建完成
    await _ensureWidgetBuilt();

    final boundary = boundaryKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) {
      throw Exception('RenderRepaintBoundary not found.');
    }

    if (!boundary.attached || boundary.size.isEmpty) {
      throw Exception('RenderRepaintBoundary is not ready for capture.');
    }

    ui.Image? image;
    int retryCount = 0;
    const maxRetries = 10;

    while (image == null && retryCount < maxRetries) {
      try {
        image = await boundary.toImage(pixelRatio: 3.0);
      } catch (e) {
        retryCount++;
        if (retryCount >= maxRetries) {
          throw Exception('Failed to capture widget after $maxRetries attempts: $e');
        }
        // 等待下一帧
        await WidgetsBinding.instance.endOfFrame;
      }
    }

    if (image == null) {
      throw Exception('Failed to capture widget image');
    }

    final ByteData? rawBytes = await image.toByteData(format: ui.ImageByteFormat.rawRgba);
    if (rawBytes == null) throw Exception('Failed to get raw image data.');

    final Uint8List rgbaBytes = rawBytes.buffer.asUint8List();
    final int width = image.width;
    final int height = image.height;

    final recorder = ui.PictureRecorder();
    final canvas = Canvas(recorder);

    final paint = Paint()..color = backgroundColor;
    canvas.drawRect(Rect.fromLTWH(0, 0, width.toDouble(), height.toDouble()), paint);

    final ui.ImmutableBuffer buffer = await ui.ImmutableBuffer.fromUint8List(rgbaBytes);
    final ui.ImageDescriptor descriptor = ui.ImageDescriptor.raw(
      buffer,
      height: height,
      width: width,
      pixelFormat: ui.PixelFormat.rgba8888,
    );
    final ui.Codec codec = await descriptor.instantiateCodec();
    final ui.FrameInfo frame = await codec.getNextFrame();
    canvas.drawImage(frame.image, Offset.zero, Paint());

    final ui.Image finalImage = await recorder.endRecording().toImage(width, height);
    final ByteData? pngBytes = await finalImage.toByteData(format: ui.ImageByteFormat.png);
    if (pngBytes == null) throw Exception('Failed to encode image as PNG.');

    final Uint8List pngData = pngBytes.buffer.asUint8List();
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$fileName');
    await file.writeAsBytes(pngData);

    return file.path;
  }

  static Future<void> _ensureWidgetBuilt() async {
    await WidgetsBinding.instance.endOfFrame;

    final completer = Completer<void>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      completer.complete();
    });

    await completer.future;
  }
}
