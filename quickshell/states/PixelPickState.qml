import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool pixelPickActive: false

    function togglePixelPick() {
        PixelPickState.pixelPickActive = !PixelPickState.pixelPickActive;
    }

    function closePixelPick() {
        pixelPickActive = false;
    }

}
