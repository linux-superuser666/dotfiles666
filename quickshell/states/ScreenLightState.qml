import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool screenLightActive: false

    function toggleScreenLight() {
        ScreenLightState.screenLightActive = !ScreenLightState.screenLightActive;
    }

    function closeScreenLight() {
        screenLightActive = false;
    }

}
