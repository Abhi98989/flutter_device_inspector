import 'dart:async';
import 'package:flutter/services.dart';

import 'deviceinfo_model.dart';
export 'deviceinfo_model.dart';

class FlutterDeviceInspector {
  static const MethodChannel _channel = MethodChannel(
    'flutter_device_inspector',
  );

  static Future<String?> getDeviceId() async {
    return await _channel.invokeMethod('getDeviceId');
  }

  static Future<String?> getDeviceModel() async {
    return await _channel.invokeMethod('getDeviceModel');
  }

  static Future<String?> getTotalRam() async {
    return await _channel.invokeMethod('getTotalRam');
  }

  static Future<String?> getCpuInfo() async {
    return await _channel.invokeMethod('getCpuInfo');
  }

  static Future<String?> getOsVersion() async {
    return await _channel.invokeMethod('getOsVersion');
  }

  static Future<String?> getManufacturer() async {
    return await _channel.invokeMethod('getManufacturer');
  }

  static Future<String?> getBrand() async {
    return await _channel.invokeMethod('getBrand');
  }

  static Future<String?> getTotalStorage() async {
    return await _channel.invokeMethod('getTotalStorage');
  }

  static Future<DeviceInfo> getFullInfo() async {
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
