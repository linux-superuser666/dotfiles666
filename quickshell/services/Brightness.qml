import QtQuick
import Quickshell.Io

Item {
    // kamu mau default 1 → kita pertahankan 👍

    id: root

    // 0–100 (persen)
    property int brightness: 100
    // nilai max dari device
    property int maxValue: 1

    function updateBrightness(percent) {
        if (maxValue <= 0)
            return ;

        percent = Math.max(0, Math.min(100, percent));
        root.brightness = percent;
        const val = Math.round((percent / 100) * maxValue);
        setBrightness.command = ["brightnessctl", "s", val.toString()];
        setBrightness.running = true;
    }

    Component.onCompleted: {
        brightMax.running = true;
    }

    // 🔥 ambil max brightness
    Process {
        id: brightMax

        command: ["brightnessctl", "m"]

        stdout: SplitParser {
            onRead: (data) => {
                const v = parseInt(data.trim());
                if (v > 0) {
                    root.maxValue = v;
                    // 🔥 default tetap terang (sesuai keinginan kamu)
                    root.updateBrightness(100);
                    brightProc.running = true;
                }
            }
        }

    }

    // 🔥 ambil current brightness
    Process {
        id: brightProc

        command: ["brightnessctl", "g"]

        stdout: SplitParser {
            onRead: (data) => {
                const cur = parseInt(data.trim());
                if (cur >= 0 && root.maxValue > 0)
                    root.brightness = Math.round((cur / root.maxValue) * 100);

            }
        }

    }

    // 🔥 set brightness
    Process {
        id: setBrightness
    }

    // 🔥 polling ringan (biar tetap sync kalau diubah dari luar)
    Timer {
        interval: 3000
        repeat: true
        running: true
        onTriggered: brightProc.running = true
    }

}
