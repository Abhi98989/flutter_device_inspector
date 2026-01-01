import 'dart:async';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

import 'src/web_stub.dart' if (dart.library.html) 'src/web_utils.dart';
import 'deviceinfo_model.dart';
export 'deviceinfo_model.dart';

class FlutterDeviceInspector {
  static const MethodChannel _channel = MethodChannel(
    'flutter_device_inspector',
  );

  static Future<String?> getDeviceId() async {
    if (kIsWeb) return WebUtils.getBrowserId();
    final String? deviceId = await _channel.invokeMethod('getDeviceId');
    return deviceId;
  }

  static Future<String?> getDeviceModel() async {
    if (kIsWeb) return WebUtils.getBrowserName();
    final String? model = await _channel.invokeMethod('getDeviceModel');
    return model;
  }

  static Future<String?> getTotalRam() async {
    if (kIsWeb) return WebUtils.getRam();
    final String? ram = await _channel.invokeMethod('getTotalRam');
    return ram;
  }

  static Future<String?> getCpuInfo() async {
    if (kIsWeb) return WebUtils.getCpu();
    final String? cpu = await _channel.invokeMethod('getCpuInfo');
    return cpu;
  }

  static Future<String?> getOsVersion() async {
    if (kIsWeb) return WebUtils.getPlatform();
    return await _channel.invokeMethod('getOsVersion');
  }

  static Future<String?> getManufacturer() async {
    if (kIsWeb) return 'Browser Vendor';
    return await _channel.invokeMethod('getManufacturer');
  }

  static Future<String?> getBrand() async {
    if (kIsWeb) return 'Web';
    return await _channel.invokeMethod('getBrand');
  }

  static Future<String?> getTotalStorage() async {
    if (kIsWeb) return 'Not Accessible on Web';
    return await _channel.invokeMethod('getTotalStorage');
  }

  static Future<DeviceInfo> getFullInfo() async {
    if (kIsWeb) {
      return DeviceInfo(
        deviceId: WebUtils.getBrowserId(),
        model: WebUtils.getBrowserName(),
        ram: WebUtils.getRam(),
        cpu: WebUtils.getCpu(),
        osVersion: WebUtils.getPlatform(),
        manufacturer: 'Browser Vendor',
        brand: 'Web',
        totalStorage: 'Not Accessible on Web',
      );
    }

    final deviceId = await getDeviceId();
    final model = await getDeviceModel();
    final ram = await getTotalRam();
    final cpu = await getCpuInfo();
    final osVersion = await getOsVersion();
    final manufacturer = await getManufacturer();
    final brand = await getBrand();
    final totalStorage = await getTotalStorage();

    return DeviceInfo(
      deviceId: deviceId ?? 'Unknown',
      model: model ?? 'Unknown',
      ram: ram ?? 'Unknown',
      cpu: cpu ?? 'Unknown',
      osVersion: osVersion ?? 'Unknown',
      manufacturer: manufacturer ?? 'Unknown',
      brand: brand ?? 'Unknown',
      totalStorage: totalStorage ?? 'Unknown',
    );
  }
}
