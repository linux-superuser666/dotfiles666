import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool networkActive: false
    property bool netPopupVisible: false

    function toggleNetwork() {
        networkActive = !networkActive;
    }

    function closeNetwork() {
        networkActive = false;
    }

    function toggleNetPopUp() {
        netPopupVisible = !netPopupVisible;
    }

    function showNetPopup() {
        netPopupVisible = true;
    }

    function hideNetPopup() {
        netPopupVisible = false;
    }

}
