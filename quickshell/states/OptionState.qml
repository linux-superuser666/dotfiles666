import QtQuick
import Quickshell
import Quickshell.Hyprland
import Quickshell.Io
import Quickshell.Wayland
pragma Singleton

QtObject {
    property bool optionsActive: false
    property bool showHyprNode: true
    property bool showAccsNode: true
    property bool showChrNode: true
    property bool showSysNode: true
    property bool showScanner: false
    property string wallpaperMode: "static"
    property bool videoWall: wallpaperMode === "video"
    property bool dynamicWall: wallpaperMode === "dynamic"
    property bool staticWall: wallpaperMode === "static"

    function setWallpaper(mode) {
        wallpaperMode = mode;
    }

    function hideHyprNode() {
        showHyprNode = false;
    }

    function hideAccsNode() {
        showAccsNode = false;
    }

    function hideChrNode() {
        showChrNode = false;
    }

    function hideSysNode() {
        showSysNode = false;
    }

    function hideScanner() {
        showScanner = false;
    }

    function toggleOptions() {
        optionsActive = true;
    }

    function closeOptions() {
        optionsActive = false;
    }

}
