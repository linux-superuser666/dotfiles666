import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool launcherActive: false

    function toggleLauncher() {
        LauncherState.launcherActive = !LauncherState.launcherActive;
    }

    function closeLauncher() {
        launcherActive = false;
    }

}
