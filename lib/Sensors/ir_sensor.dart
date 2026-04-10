import 'package:flutter/services.dart';

class IrSensor {
  static const MethodChannel _channel = MethodChannel('ir_sensor');

  static Future<bool> isSupported() async {
    try {
      final result = await _channel.invokeMethod<bool>('isSupported');
      return result ?? false;
    } catch (_) {
      return false;
    }
  }

  static Future<bool> hasIrEmitter() async {
    try {
      final result = await _channel.invokeMethod<bool>('hasIrEmitter');
      return result ?? false;
    } catch (_) {
      return false;
    }
  }
}