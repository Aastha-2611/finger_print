import 'dart:isolate';
import '../../domain/entities/processing_request.dart';
import 'image_analysis_service.dart';

class ImageProcessorIsolate {
  static Future<void> spawn(SendPort sendPort) async {
    final ReceivePort receivePort = ReceivePort();
    sendPort.send(receivePort.sendPort);

    await for (final message in receivePort) {
      if (message is ProcessingRequest) {
        try {
          final result = ImageAnalysisService.analyze(
            bytes: message.bytes,
            width: message.width,
            height: message.height,
          );
          message.sendPort?.send(result);
        } catch (e) {
          // ignore error
        }
      }
    }
  }
}