import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool diskPopupVisible: false

    function showDiskPopup() {
        diskPopupVisible = true;
    }

    function hideDiskPopup() {
        diskPopupVisible = false;
    }

}
