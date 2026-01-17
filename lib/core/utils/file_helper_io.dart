import 'dart:io';
import 'package:camera/camera.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart';

class FileHelper {
  static Future<String> saveCapturedImage(XFile image) async {
    final directory = await getApplicationDocumentsDirectory();
    final String fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
    final String path = join(directory.path, fileName);
    await File(image.path).copy(path);
    return path;
  }
}