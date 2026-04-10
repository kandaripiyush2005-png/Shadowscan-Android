import 'package:camera/camera.dart';
import 'package:permission_handler/permission_handler.dart';
class CameraSensor {
  static Future<bool> requestPermission() async {
    final status = await Permission.camera.request();
    return status.isGranted;
  }
  static Future<bool> hasCamera() async {
    final cameras = await availableCameras();
    return cameras.isNotEmpty;
  }
  static Future<CameraController?> createController() async {
    final granted = await requestPermission();
    if (!granted) return null;
    final cameras = await availableCameras();
    if (cameras.isEmpty) return null;
    final controller = CameraController(
      cameras.first,
      ResolutionPreset.medium,
      enableAudio: true,
    );
    await controller.initialize();
    return controller;
  }
}