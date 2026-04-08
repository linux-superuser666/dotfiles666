import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool screenrecordActive: false

    function toggleScreenrecord() {
        ScreenrecordState.screenrecordActive = !ScreenrecordState.screenrecordActive;
    }

    function closeScreenrecord() {
        screenrecordActive = false;
    }

}
