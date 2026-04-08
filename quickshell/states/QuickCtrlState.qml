import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool quickCtrlActive: false

    function toggleQuickCtrl() {
        QuickCtrlState.quickCtrlActive = !QuickCtrlState.quickCtrlActive;
    }

    function closeQuickCtrl() {
        quickCtrlActive = false;
    }

}
