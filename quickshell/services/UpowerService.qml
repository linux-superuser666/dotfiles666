pragma Singleton

import QtQuick
import Quickshell
import Quickshell.Services.UPower

Singleton {
    id: root

    // apakah device punya battery
    property bool available: UPower.displayDevice.isLaptopBattery

    // state charging
    property var chargeState: UPower.displayDevice.state
    property bool isCharging: chargeState === UPowerDeviceState.Charging

    // persen battery (0 - 1)
    property real percentage: UPower.displayDevice?.percentage ?? 1

    // threshold
    property real lowLevel: 0.20
    property real criticalLevel: 0.10

    // status
    property bool isLow: available && percentage <= lowLevel
    property bool isCritical: available && percentage <= criticalLevel

    property bool isLowAndNotCharging: isLow && !isCharging
    property bool isCriticalAndNotCharging: isCritical && !isCharging


    // LOW BATTERY
    onIsLowAndNotChargingChanged: {
        if (!isLowAndNotCharging) return

        Quickshell.execDetached([
            "/usr/bin/notify-send",
            "Low Battery",
            "Battery level is low (" + Math.round(percentage*100) + "%)",
            "-u", "normal"
        ])
    }


    // CRITICAL BATTERY
    onIsCriticalAndNotChargingChanged: {
        if (!isCriticalAndNotCharging) return

        Quickshell.execDetached([
            "/usr/bin/notify-send",
            "Critical Battery",
            "Battery almost empty (" + Math.round(percentage*100) + "%)",
            "-u", "critical"
        ])
    }
}
