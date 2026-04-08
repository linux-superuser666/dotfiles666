import QtQuick
import Quickshell.Io

QtObject {
    id: action

    required property string command
    required property string text
    property var keybind: null
    readonly property var
    process: Process {
        command: ["sh", "-c", action.command]
    }

    function exec() {
        process.startDetached();
        Qt.quit();
    }

}
