// import 'package:flutter_device_inspector/flutter_device_inspector.dart';
// import 'package:flutter_test/flutter_test.dart';
// import 'package:plugin_platform_interface/plugin_platform_interface.dart';

// class MockFlutterDeviceInspectorPlatform
//     with MockPlatformInterfaceMixin
//     implements FlutterDeviceInspectorPlatform {

//   @override
//   Future<String?> getPlatformVersion() => Future.value('42');
// }

// void main() {
//   final FlutterDeviceInspectorPlatform initialPlatform = FlutterDeviceInspectorPlatform.instance;

//   test('$MethodChannelFlutterDeviceInspector is the default instance', () {
//     expect(initialPlatform, isInstanceOf<MethodChannelFlutterDeviceInspector>());
//   });

//   test('getPlatformVersion', () async {
//     FlutterDeviceInspector flutterDeviceInspectorPlugin = FlutterDeviceInspector();
//     MockFlutterDeviceInspectorPlatform fakePlatform = MockFlutterDeviceInspectorPlatform();
//     FlutterDeviceInspectorPlatform.instance = fakePlatform;

//     expect(await flutterDeviceInspectorPlugin.getPlatformVersion(), '42');
//   });
// }
