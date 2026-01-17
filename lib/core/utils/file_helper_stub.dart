import 'package:camera/camera.dart';

class FileHelper {
  static Future<String> saveCapturedImage(XFile image) async {
    return image.path;
  }
}