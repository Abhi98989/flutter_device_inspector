class DeviceInfo {
  final String deviceId;
  final String model;
  final String ram;
  final String cpu;
  final String osVersion;
  final String manufacturer;
  final String brand;
  final String totalStorage;

  DeviceInfo({
    required this.deviceId,
    required this.model,
    required this.ram,
    required this.cpu,
    required this.osVersion,
    required this.manufacturer,
    required this.brand,
    required this.totalStorage,
  });

  Map<String, dynamic> toMap() {
    return {
      'deviceId': deviceId,
      'model': model,
      'ram': ram,
      'cpu': cpu,
      'osVersion': osVersion,
      'manufacturer': manufacturer,
      'brand': brand,
      'totalStorage': totalStorage,
    };
  }
}
