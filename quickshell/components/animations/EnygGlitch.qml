import QtQuick
import QtQuick.Layouts
import QtQuick.Shapes
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
import qs.components.styles

Item {
    id: enygGlitch

    property string inputText: "" // ✅ FIX
    property var enygCode: ["2", "9", "6", "1", "A", "H", "9", "H", "K", "W", "G", "N", "M", "D", "0", "W", "T", "Z", "L", "Y", "U", "7"]
    property int enygIndex: 0
    property bool enygRun: inputText.length > 0

    width: parent.width
    height: 36

    Timer {
        interval: 100
        repeat: true
        running: enygRun
        onTriggered: {
            enygIndex = (enygIndex + 1) % enygCode.length;
        }
    }

    TextGlitcher {
        anchors.centerIn: parent
        displayText: {
            if (inputText.length === 0)
                return "";

            var result = "";
            for (var i = 0; i < inputText.length; i++) {
                result += enygCode[(enygIndex + i) % enygCode.length];
            }
            return result;
        }
        runGlitch: enygRun
        displaySize: Texts.base
        glitchWight: "medium"
        flicker: 1
    }

}
