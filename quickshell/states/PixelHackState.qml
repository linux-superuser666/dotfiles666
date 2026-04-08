import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool pixelHackActive: false

    function togglePixelHack() {
        PixelHackState.pixelHackActive = !PixelHackState.pixelHackActive;
    }

    function closePixelHack() {
        pixelHackActive = false;
    }

}
