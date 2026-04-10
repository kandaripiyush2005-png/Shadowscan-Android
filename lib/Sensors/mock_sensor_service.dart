class MockSensorService {
  static Future<bool> cameraAvailable() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return true;
  }
  static Future<bool> microphoneAvailable() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return true;
  }
  static Future<bool> wifiEnabled() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return true;
  }
  static Future<bool> irSupported() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return false;
  }
  static Future<bool> emfAvailable() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return false;
  }
  static Future<Map<String, bool>> getAllSensorStatus() async {
    final camera = await cameraAvailable();
    final microphone = await microphoneAvailable();
    final wifi = await wifiEnabled();
    final ir = await irSupported();
    final emf = await emfAvailable();
    return {
      'camera': camera,
      'microphone': microphone,
      'wifi': wifi,
      'ir': ir,
      'emf': emf,
    };
  }
  static Future<String> getSensorSummary() async {
    final status = await getAllSensorStatus();
    return '''
Camera: ${status['camera'] == true ? "Detected" : "Not detected"}
Microphone: ${status['microphone'] == true ? "Detected" : "Not detected"}
Wi-Fi: ${status['wifi'] == true ? "Enabled" : "Disabled"}
IR: ${status['ir'] == true ? "Supported" : "Not supported"}
EMF: ${status['emf'] == true ? "Available" : "Not available"}
''';
  }
}