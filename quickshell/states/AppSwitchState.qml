import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool appSwitchActive: false

    function toggleAppSwitch() {
        AppSwitchState.appSwitchActive = !AppSwitchState.appSwitchActive;
    }

    function closeAppSwitch() {
        appSwitchActive = false;
    }

}
