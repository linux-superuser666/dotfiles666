import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool calendarPopupVisible: false

    function showCalendarPopup() {
        calendarPopupVisible = true;
    }

    function hideCalendarPopup() {
        calendarPopupVisible = false;
    }

}
