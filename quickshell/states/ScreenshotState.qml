import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool screenshotActive: false

    function toggleScreenshot() {
        ScreenshotState.screenshotActive = !ScreenshotState.screenshotActive;
    }

    function closeScreenshot() {
        screenshotActive = false;
    }

}
