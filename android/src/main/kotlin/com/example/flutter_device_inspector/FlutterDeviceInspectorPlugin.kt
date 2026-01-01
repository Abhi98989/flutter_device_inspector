package com.example.flutter_device_inspector

import android.app.ActivityManager
import android.content.Context
import android.os.Build
import androidx.annotation.NonNull
import io.flutter.embedding.engine.plugins.FlutterPlugin
import io.flutter.plugin.common.MethodCall
import io.flutter.plugin.common.MethodChannel
import io.flutter.plugin.common.MethodChannel.MethodCallHandler
import io.flutter.plugin.common.MethodChannel.Result
import java.io.RandomAccessFile

class FlutterDeviceInspectorPlugin : FlutterPlugin, MethodCallHandler {

  private lateinit var channel: MethodChannel
  private lateinit var context: Context

  override fun onAttachedToEngine(
    @NonNull flutterPluginBinding: FlutterPlugin.FlutterPluginBinding
  ) {
    context = flutterPluginBinding.applicationContext
    channel = MethodChannel(
      flutterPluginBinding.binaryMessenger,
      "flutter_device_inspector"
    )
    channel.setMethodCallHandler(this)
  }

  override fun onMethodCall(call: MethodCall, result: Result) {
    when (call.method) {
      "getDeviceId" -> {
        val androidId = android.provider.Settings.Secure.getString(
          context.contentResolver,
          android.provider.Settings.Secure.ANDROID_ID
        )
        result.success(androidId)
      }
      "getDeviceModel" -> {
        result.success(Build.MODEL)
      }
      "getTotalRam" -> {
        result.success(getTotalRam())
      }
      "getCpuInfo" -> {
        result.success(getCpuInfo())
      }
      "getOsVersion" -> {
        result.success(Build.VERSION.RELEASE)
      }
      "getManufacturer" -> {
        result.success(Build.MANUFACTURER)
      }
      "getBrand" -> {
        result.success(Build.BRAND)
      }
      "getTotalStorage" -> {
        result.success(getTotalStorage())
      }
      else -> result.notImplemented()
    }
  }

  private fun getTotalRam(): String {
    val activityManager = context.getSystemService(Context.ACTIVITY_SERVICE) as ActivityManager
    val memoryInfo = ActivityManager.MemoryInfo()
    activityManager.getMemoryInfo(memoryInfo)
    val totalMemory = memoryInfo.totalMem // in bytes
    val totalGB = totalMemory.toDouble() / (1024 * 1024 * 1024)
    return String.format("%.2f GB", totalGB)
  }

  private fun getTotalStorage(): String {
    val stat = android.os.StatFs(android.os.Environment.getDataDirectory().path)
    val bytes = stat.totalBytes
    val megabytes = bytes / (1024 * 1024)
    return "$megabytes MB"
  }

  private fun getCpuInfo(): String {
    return try {
        val reader = RandomAccessFile("/proc/cpuinfo", "r")
        var line: String?
        var cpuName = ""
        while (reader.readLine().also { line = it } != null) {
            if (line!!.contains("Hardware") || line!!.contains("model name")) {
                val parts = line!!.split(":")
                if (parts.size > 1) {
                    cpuName = parts[1].trim()
                    break
                }
            }
        }
        reader.close()
        if (cpuName.isEmpty()) Build.HARDWARE else cpuName
    } catch (e: Exception) {
        Build.HARDWARE
    }
  }

  override fun onDetachedFromEngine(
    @NonNull binding: FlutterPlugin.FlutterPluginBinding
  ) {
    channel.setMethodCallHandler(null)
  }
}
