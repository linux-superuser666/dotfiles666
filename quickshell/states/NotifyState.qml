import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool notificationActive: false
    property bool notifyPopupVisible: false

    function showNotification() {
        notificationActive = true;
    }

    function hideNotification() {
        notificationActive = false;
    }

    function showNotifyPopup() {
        notifyPopupVisible = true;
    }

    function hideNotifyPopup() {
        notifyPopupVisible = false;
    }

}
