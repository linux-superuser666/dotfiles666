import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool wLogoutActive: false

    function toggleWlogout() {
        WlogoutState.wLogoutActive = !WlogoutState.wLogoutActive;
    }

    function closeWlogout() {
        wLogoutActive = false;
    }

}
