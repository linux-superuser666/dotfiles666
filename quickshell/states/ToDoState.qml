import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool toDoActive: false

    function toggleToDo() {
        toDoActive = !toDoActive;
    }

    function closeToDo() {
        toDoActive = false;
    }

}
