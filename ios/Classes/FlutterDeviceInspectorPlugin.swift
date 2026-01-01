import Flutter
import UIKit

public class FlutterDeviceInspectorPlugin: NSObject, FlutterPlugin {

  public static func register(
    with registrar: FlutterPluginRegistrar
  ) {
    let channel = FlutterMethodChannel(
      name: "flutter_device_inspector",
      binaryMessenger: registrar.messenger()
    )
    let instance = FlutterDeviceInspectorPlugin()
    registrar.addMethodCallDelegate(instance, channel: channel)
  }

  public func handle(
    _ call: FlutterMethodCall,
    result: @escaping FlutterResult
  ) {
    switch call.method {
    case "getDeviceId":
      result(UIDevice.current.identifierForVendor?.uuidString)
    case "getDeviceModel":
      result(UIDevice.current.model)
    case "getTotalRam":
      let ram = ProcessInfo.processInfo.physicalMemory
      let ramGB = Double(ram) / (1024.0 * 1024.0 * 1024.0)
      result(String(format: "%.2f GB", ramGB))
    case "getCpuInfo":
      result(getCPUInfo())
    case "getOsVersion":
      result(UIDevice.current.systemVersion)
    case "getManufacturer":
      result("Apple")
    case "getBrand":
      result("Apple")
    case "getTotalStorage":
      result(getTotalStorage())
    default:
      result(FlutterMethodNotImplemented)
    }
  }

  private func getTotalStorage() -> String {
    let fileManager = FileManager.default
    if let attributes = try? fileManager.attributesOfFileSystem(forPath: NSHomeDirectory()),
       let size = attributes[.systemSize] as? Int64 {
      let megabytes = size / (1024 * 1024)
      return "\(megabytes) MB"
    }
    return "Unknown"
  }

  private func getCPUInfo() -> String {
    var size = 0
    sysctlbyname("machdep.cpu.brand_string", nil, &size, nil, 0)
    var machine = [CChar](repeating: 0, count: size)
    sysctlbyname("machdep.cpu.brand_string", &machine, &size, nil, 0)
    return String(cString: machine)
  }
}
