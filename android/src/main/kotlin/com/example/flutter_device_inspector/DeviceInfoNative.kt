package com.example.flutter_device_inspector

object DeviceInfoNative {
    init {
        System.loadLibrary("deviceinfo")
    }

    external fun getTotalRam(): Long
}
