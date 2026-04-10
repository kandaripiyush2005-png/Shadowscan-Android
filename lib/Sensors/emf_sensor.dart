import 'package:flutter/services.dart';
class EmfSensor {
  static const MethodChannel _channel = MethodChannel('emf_sensor');
  static Future<bool> isAvailable() async {
    try {
      final result = await _channel.invokeMethod<bool>('isAvailable');
      return result ?? false;
    } catch (_) {
      return false;
    }
  }
  static Future<double?> getReading() async {
    try {
      final result = await _channel.invokeMethod<double>('getReading');
      return result;
    } catch (_) {
      return null;
    }
  }
}