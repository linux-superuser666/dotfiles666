import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool radioStationActive: false
    property bool radioPopupVisible: false

    function toggleRadioStation() {
        RadioStationState.radioStationActive = !RadioStationState.radioStationActive;
    }

    function closeRadioStation() {
        radioStationActive = false;
    }

    function showRadioPopup() {
        radioPopupVisible = true;
    }

    function hideRadioPopup() {
        radioPopupVisible = false;
    }

}
