// ignore: web_libraries_in_flutter
import 'dart:html' as html;
import 'dart:convert';
import 'package:crypto/crypto.dart';

class WebUtils {
  static String getBrowserId() {
    final storage = html.window.localStorage;
    const key = 'flutter_device_inspector_id';

    // 1. Try to get from storage first (most stable)
    if (storage.containsKey(key)) {
      return storage[key]!;
    }

    // 2. If not in storage, generate a "Fingerprint" ID
    // This combines browser properties to create a semi-permanent ID
    final fingerprint = _generateFingerprint();

    // 3. Store it so it remains constant for this browser
    storage[key] = fingerprint;
    return fingerprint;
  }

  static String _generateFingerprint() {
    final nav = html.window.navigator;
    final screen = html.window.screen;

    // Combine multiple properties that are unique to the device/browser config
    final data = {
      'ua': nav.userAgent,
      'lang': nav.language,
      'plat': nav.platform,
      'mem': (nav as dynamic).deviceMemory,
      'cores': nav.hardwareConcurrency,
      'scr': '${screen?.width}x${screen?.height}x${screen?.pixelDepth}',
      'tz': DateTime.now().timeZoneName,
    }.toString();

    // Create a SHA-256 hash of the properties
    final bytes = utf8.encode(data);
    final digest = sha256.convert(bytes);

    return digest.toString();
  }

  static String getBrowserName() {
    final userAgent = html.window.navigator.userAgent;
    if (userAgent.contains('Chrome')) return 'Chrome';
    if (userAgent.contains('Firefox')) return 'Firefox';
    if (userAgent.contains('Safari')) return 'Safari';
    if (userAgent.contains('Edge')) return 'Edge';
    return 'Unknown Browser';
  }

  static String getPlatform() {
    return html.window.navigator.platform ?? 'Unknown';
  }

  static String getRam() {
    try {
      final ram = (html.window.navigator as dynamic).deviceMemory;
      return ram != null ? '$ram GB' : 'Unknown';
    } catch (e) {
      return 'Unknown';
    }
  }

  static String getCpu() {
    try {
      final cores = html.window.navigator.hardwareConcurrency;
      return cores != null ? '$cores Cores' : 'Unknown';
    } catch (e) {
      return 'Unknown';
    }
  }
}
