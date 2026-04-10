import 'package:wifi_iot/wifi_iot.dart';
class WifiSensor {
  static Future<bool> isWifiEnabled() async {
    return await WiFiForIoTPlugin.isEnabled();
  }
  static Future<String?> getConnectedSSID() async {
    if (!await WiFiForIoTPlugin.isEnabled()) return null;
    return await WiFiForIoTPlugin.getSSID();
  }
  static Future<String?> getConnectedBSSID() async {
    if (!await WiFiForIoTPlugin.isEnabled()) return null;
    return await WiFiForIoTPlugin.getBSSID();
  }
  static Future<List<WifiNetwork>> scanNetworks() async {
    final results = await WiFiForIoTPlugin.loadWifiList();
    return results;
  }
}