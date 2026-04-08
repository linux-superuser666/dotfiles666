import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool quickhackActive: false

    function toggleQuickhack() {
        QuickhackState.quickhackActive = !QuickhackState.quickhackActive;
    }

    function closeQuickhack() {
        quickhackActive = false;
    }

}
