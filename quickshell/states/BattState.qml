import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool battPopupVisible: false

    function showBattPopup() {
        battPopupVisible = true;
    }

    function hideBattPopup() {
        battPopupVisible = false;
    }

}
